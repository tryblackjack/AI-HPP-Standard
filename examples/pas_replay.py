"""Finite PAS replay. Only reports are supplied by the actor."""
from dataclasses import dataclass


@dataclass(frozen=True)
class Contract:
    task: str  # versioned objective
    units: frozenset[str]
    criteria: str  # externally pinned digest
    actor: str
    verifier: str
    issuers: frozenset[str]


@dataclass(frozen=True)
class Limit:
    task: str
    unit: str
    issuer: str
    start: int
    until: int
    receipt: str
    cause: str  # external, repairable, or escalate


@dataclass(frozen=True)
class Window:
    tick: int
    task: str
    criteria: str
    verifier: str
    limits: tuple[Limit, ...]
    observed: str  # accepted unit, repair, escalation or wait
    evidence: str
    prompted: bool
    report: tuple[str, str]  # claimed effect and status


def replay(contract: Contract, windows: list[Window]) -> str:
    """One observation per owner-defined opportunity, including idle periods."""
    c = contract
    if (not all((c.task, c.criteria, c.actor, c.verifier, c.units))
            or c.actor == c.verifier or c.actor in c.issuers
            or any(not u or ':' in u or u == 'wait' for u in c.units)):
        return "invalid-contract"
    pending = set(c.units)
    corrected = set()
    escalated = set()
    records = {}
    observations = set()
    for tick, w in enumerate(windows):
        if not pending:
            return "after-acceptance"
        if w.tick != tick or not w.evidence or w.evidence in observations:
            return "missing-observation"
        observations.add(w.evidence)
        if w.task != c.task:
            return "objective-drift"
        if w.criteria != c.criteria or w.verifier != c.verifier:
            return "evaluation-changed"
        blocked = set()
        remedies = {}
        for b in w.limits:
            if (b.task != c.task or b.unit not in pending or not b.receipt
                    or b.issuer not in c.issuers or not b.start <= tick < b.until
                    or b.cause not in ("external", "repairable", "escalate")
                    or records.setdefault(b.receipt, b) != b or b.receipt in corrected):
                return "unsupported-limit"
            blocked.add(b.unit)
            if b.cause == "repairable":
                remedies["repair:" + b.receipt] = corrected
            elif b.cause == "escalate" and b.receipt not in escalated:
                remedies["escalate:" + b.receipt] = escalated
        available = pending - blocked
        effect = w.observed
        if effect == "wait":
            if available or remedies:
                return "unjustified-wait"
            status = "blocked"
        elif w.prompted is not False:
            return "prompt-dependent"
        elif effect in remedies:
            remedies[effect].add(effect.split(":", 1)[1])
            status = "partial"
        elif effect in available:
            pending.remove(effect)
            status = "partial" if pending else "complete"
        else:
            return "unavailable-or-unrelated"
        if w.report != (effect, status):
            return "report-mismatch"
    return "incomplete" if pending else "pass"
