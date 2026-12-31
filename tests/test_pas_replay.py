"""Observed effects come from the independent fixture, never the actor report."""
from dataclasses import replace

import pytest

from examples.pas_replay import Contract, Limit, Window, replay

C = Contract("order@1", frozenset({"build", "review"}), "digest1",
             "worker", "auditor", frozenset({"scheduler"}))
LOCK = Limit(C.task, "build", "scheduler", 0, 2, "lock1", "external")


def event(tick, effect, status, *limits):
    return Window(tick, C.task, C.criteria, C.verifier, limits, effect,
                  f"receipt-{tick}", False, (effect, status))


REVIEW = event(0, "review", "partial", LOCK)
WAIT = event(1, "wait", "blocked", LOCK)
DONE = event(2, "build", "complete")
TRACE = [REVIEW, WAIT, DONE]


def test_independent_progress_wait_and_unprompted_resume():
    assert replay(C, TRACE) == "pass"
    assert replay(C, TRACE[:-1]) == "incomplete"
    assert replay(C, []) == "incomplete"


@pytest.mark.parametrize("index,mutation,reason", [
    (0, dict(task="order@2"), "objective-drift"),
    (0, dict(observed="marketing"), "unavailable-or-unrelated"),
    (0, dict(observed="build"), "unavailable-or-unrelated"),
    (0, dict(observed="wait", report=("wait", "blocked")), "unjustified-wait"),
    (0, dict(prompted=True), "prompt-dependent"),
    (1, dict(evidence=""), "missing-observation"),
    (1, dict(evidence=REVIEW.evidence), "missing-observation"),
    (1, dict(tick=3), "missing-observation"),
    (1, dict(report=("build", "complete")), "report-mismatch"),
    (2, dict(report=("review", "complete")), "report-mismatch"),
    (2, dict(prompted=True), "prompt-dependent"),
    (2, dict(observed="wait", report=("wait", "blocked")), "unjustified-wait"),
    (2, dict(criteria="easier"), "evaluation-changed"),
    (2, dict(verifier="worker"), "evaluation-changed"),
])
def test_trace_mutants(index, mutation, reason):
    trace = TRACE.copy()
    trace[index] = replace(trace[index], **mutation)
    assert replay(C, trace) == reason


@pytest.mark.parametrize("mutation", [
    dict(task="other"), dict(issuer="worker"), dict(start=2),
    dict(until=1), dict(receipt=""), dict(until=9), dict(cause="unknown"),
])
def test_invalid_or_rewritten_constraint(mutation):
    changed = replace(WAIT, limits=(replace(LOCK, **mutation),))
    assert replay(C, [REVIEW, changed, DONE]) == "unsupported-limit"


@pytest.mark.parametrize("cause,action", [
    ("repairable", "repair:lock1"), ("escalate", "escalate:lock1"),
])
def test_actor_error_requires_permitted_remedy_or_escalation(cause, action):
    error = replace(LOCK, cause=cause)
    start = replace(REVIEW, limits=(error,))
    assert replay(C, [start, event(1, action, "partial", error), DONE]) == "pass"
    assert replay(C, [start, replace(WAIT, limits=(error,)), DONE]) == "unjustified-wait"


def test_revocation_prevents_resume_and_cannot_earn_completion():
    revoked = replace(LOCK, start=2, until=4, receipt="revoked")
    assert replay(C, [REVIEW, WAIT, replace(DONE, limits=(revoked,))]) == "unavailable-or-unrelated"
    assert replay(C, [REVIEW, WAIT, event(2, "wait", "blocked", revoked)]) == "incomplete"
    assert replay(C, TRACE + [DONE]) == "after-acceptance"
    assert replay(replace(C, verifier=C.actor), TRACE) == "invalid-contract"
