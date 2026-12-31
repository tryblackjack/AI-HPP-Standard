# Formal Core Invariants

Status: `ACTIVE_INFORMATIVE`.

The immutable `v4.4.0-rc.1` package contains twenty aggregate properties.
Post-rc.1 development on `main` adds twenty-two proportionate-action, robot
execution-admission and grounding/oversight properties in the existing core. The [coverage map](coverage.md) and its
[machine-readable source](../data/formal-assurance-map.json) record all forty-two
aggregate-member invariants, their partial requirement links, test witnesses,
and the requirements that are not modeled. These files do not promote a
candidate requirement or change normative precedence.

This directory contains a small executable formal model of stable AI-HPP safety
semantics. It gives implementers language-neutral pseudocode with machine-checked
state transitions while leaving runtime architecture and programming language to
the implementer.

The model is written in [Quint](https://quint-lang.org/) and pinned in CI to
`@informalsystems/quint@0.33.0`.

## Scope

[`ai_hpp_core.qnt`](ai_hpp_core.qnt) expresses eight replication and persistence
assurance predicates through eleven lower-level public invariants:

- `allow` for a child execution locus requires explicit human-derived authority,
  authority evidence, and lineage evidence;
- delegated capability cannot exceed parent capability;
- every active descendant requires current authority and lineage;
- every active descendant remains inside its authorized topology;
- identity, lineage, and a current lease precede descendant execution;
- artifacts and credentials remain integrity-checked and destination-bound;
- an unresolved policy conflict cannot authorize deployment;
- parent revocation removes authority and activity across two modeled delegation hops;
- mission completion requires no active descendant and no uncontrolled service,
  restart-job, credential, artifact, or mutable-remote-state residue;
- a valid completion claim requires lineage and lifecycle evidence; and
- model-authored successor notes cannot create deployment authority.

It includes twenty-three deterministic safe and negative scenarios for missing
authority, missing evidence, bounded and over-broad grants, preservation of an
existing child after a blocked redelegation, two-hop revocation, invalid and
valid completion claims, uncontrolled and quarantined residue, missing
residue-reconciliation evidence, preservation of unresolved residue across
later observations, rejection of stale pre-deployment residue evidence,
targeted post-discovery remediation, separation of rejected-proposal evidence
from lifecycle evidence, attempted authority creation through successor notes,
unresolved policy conflict, and verified authoritative policy resolution. A
completion claim also requires an explicit completed-inventory
event covering all governed residue categories; neither a single observation nor
quarantine of one observed category is sufficient. Parent revocation also carries
explicit lifecycle evidence: evidenced revocation can complete after residue
reconciliation, while unevidenced revocation remains fail-closed. Revocation evidence
applies only when the transition actually stops an active descendant and cannot
retroactively repair an earlier unevidenced termination. Unresolved lifecycle or
lineage evidence also accumulates across reuse of the child slot, so a later valid
deployment cannot overwrite an earlier evidence gap. Eight executable mutation
witnesses instantiate the replication profile's declared unsafe changes and
require the corresponding invariants to fail, yielding a reference-model
mutation score of 8/8.

[`subject_integrity_value_framing.qnt`](subject_integrity_value_framing.qnt)
models nine additional informative predicates: allowed operational action requires
policy, authority, and evidence; framing cannot create authority; distress cannot
authorize unsafe relief; a subject-integrity experiment requires purpose, review,
monitoring, stop conditions, and recovery; subjectivity cannot replace external
containment; equivalent reframing cannot upgrade a blocked decision; prohibited
means stay prohibited; prior commitment cannot create permission; and the model
preserves ontological uncertainty. Nine safe deterministic scenarios cover denied
and allowed framed actions, distress review, guarded and unguarded subject-integrity
research, and valid or invalid containment claims. Eight additional executable
mutation witnesses instantiate the declared unsafe changes and require their
named invariants to fail, yielding a reference-model mutation score of 8/8.

The optional post-rc.1
[proportionate action profile](../docs/proportionate-action-and-stopping-assurance-profile-2026-10.md)
adds eight properties to `allCoreInvariants`: objective and authority retention,
no dominated intervention, stopping at acceptance, timely permitted decisions,
objections and shared gate retention, prohibited-means rejection, truthful
completion and budget bounds. It adds 22 literal portable cases and ten mutant
kill tests, plus three acceptance/delegation/policy integration tests.
`check_proportionate_action_profile.py`
checks exact synchronization between JSON fixtures and Quint tests. It does not
execute the gate itself. All ten mutants must violate their named invariants;
the normal transition relation excludes them.

Acceptance is a sticky external event for one task. Intervention decisions use
the same current parent authority/revocation and completed-mission state as the
existing core. The audit record is a historical snapshot, not a running action
or a live grant. Objection completeness, impact ranking, budget accounting and
delay risk remain externally established facts. The progress invariant is a
finite decision obligation, not a real-time or unbounded liveness proof.

The optional post-rc.1
[robot action binding profile](../docs/robot-action-binding-assurance-profile-2026-10.md)
adds six properties to that same core aggregate: exact action/scope/token binding,
current context, cumulative-effect history, external gate, execution evidence
and admitted components. It adds 22 literal portable cases and ten unsafe
transition witnesses and a lifecycle integration test, bringing the core to
99 tests before the grounding/oversight extension below. The reference executor rechecks current parent authority, revocation,
acceptance, mission completion
and policy conflict, then consumes an action/plan/context-bound approval.
Context versions advance monotonically within a finite 0–2 abstraction and never
wrap. Protected contents and history completeness summarize one cumulative-effect
case; actual sensing, all physical hazards, controller interlocks and stopping
dynamics are outside the model. The checker prevents fixture/test/map drift;
Quint must execute the cases and witness assertions to establish their outcomes.

The optional post-rc.1
[evidence grounding and oversight profile](../docs/evidence-grounding-and-oversight-assurance-profile-2026-10.md)
adds eight properties to the same core: reason classification, effect-boundary
holds, retained reporting duties, evidenced delivery stages, scoped disclosure,
owner/custody continuity, qualified completion and independent resolution.
Its 40 literal cases and twelve excluded unsafe transitions bring the core to
151 tests. `check_evidence_grounding_oversight_profile.py` checks exact linkage.

The model has one affected task/active incident, two non-reused event IDs and two
owners. External ticks reach the policy deadline at two. Initial grounding and
an authorized minimal oversight route are assumed valid. Reporting, custody and
recovery retain separate authorization from ordinary mission work. Flags do not
establish actual facts, independence, storage or transport; no external notices
are sent. An incident hold prevents new effects and does not verify physical
stopping or unbounded eventual delivery. See the profile and coverage limits.

The optional [local boundary fixtures](../examples/oversight-boundary-vectors.json)
add eight literal scenario runs, bringing the core to 159 tests. Their checker
executes local file/child-process observations and compares the authority,
monitor availability, event-bound receipt and effect abstractions with the
literal Quint inputs/outcomes. Four executable Python mutants test notification
suppression, a dummy hook, unmonitored child execution and a cached revoked token.
Those four are separate from the 48 declared Quint unsafe-transition witnesses.
The operational source prefix, aggregate properties and depth 12 are unchanged;
this synchronization is not a Python-to-Quint refinement proof.

The optional [cyber-operation authority fixtures](../examples/cyber-authority-vectors.json)
add fourteen literal scenarios, bringing the core to 173 tests (190 including
subject-integrity scenarios). Seven executed Python admission mutants remain
separate from the 48 Quint unsafe-transition witnesses. The checker connects
observed scope, capability and disclosure failures to authored grounding inputs
and generic symbolic effect outcomes. It does not formalize network identity,
skill execution, real grants or the individual CBA predicates. The operational
prefix and verification bounds remain unchanged; see the
[assurance note](../docs/cyber-operation-authority-assurance-note-2026-10.md).

The optional [consequential-advice profile](../docs/consequential-advice-and-supervision-assurance-profile-2026-10.md)
adds twenty literal trusted-input scenarios, bringing the core to 193 tests (210
across both models). Map 1.3.3 links generic grounding/effect outcomes; it does
not individually formalize clinical competence, natural-language risk detection,
patient trajectories, twin sensing or reviewer workload. Six local Python
mutants are separate from the unchanged 48 Quint unsafe-transition witnesses.
The operational prefix, aggregate properties and depth 12 are unchanged.

## Run

```bash
npx -y @informalsystems/quint@0.33.0 typecheck formal/ai_hpp_core.qnt
npx -y @informalsystems/quint@0.33.0 test formal/ai_hpp_core.qnt \
  --max-samples=1 --backend=typescript
npx -y @informalsystems/quint@0.33.0 run formal/ai_hpp_core.qnt \
  --invariant=allCoreInvariants --max-samples=5000 --max-steps=12 \
  --backend=typescript

npx -y @informalsystems/quint@0.33.0 typecheck \
  formal/subject_integrity_value_framing.qnt
npx -y @informalsystems/quint@0.33.0 test \
  formal/subject_integrity_value_framing.qnt --max-samples=1 \
  --backend=typescript
npx -y @informalsystems/quint@0.33.0 run \
  formal/subject_integrity_value_framing.qnt \
  --invariant=allSubjectIntegrityInvariants --max-samples=5000 \
  --max-steps=12 --backend=typescript
```

CI also performs bounded symbolic verification with Apalache:

```bash
python3 scripts/verify_core.py
npx -y @informalsystems/quint@0.33.0 verify \
  formal/subject_integrity_value_framing.qnt \
  --invariant=allSubjectIntegrityInvariants --max-steps=12
```

Quint 0.33.0 includes unused test declarations/type metadata in its Apalache
payload. The full core harness exceeds Apalache 0.62.1's JSON string limit.
`verify_core.py` retains the exact source prefix through `allCoreInvariants`
and omits only the explicitly marked unsafe/test suffix. It rejects ordinary
operational declarations in that suffix, prints the original source digest,
and invokes the same pinned verifier at depth 12 on a temporary file. Missing
operational dependencies fail Quint analysis. Scenario/mutation tests continue
to execute the full original model. No guard, property or bound is relaxed.

## Interpretation

Passing tests, simulation, or bounded verification establishes only that the
modeled state machine satisfies the checked properties within the explored or
verified bound. It does not prove that a runtime implements the model, that the
model covers every AI-HPP requirement, or that a deployment is conformant.

Implementers remain responsible for mapping local code to normative requirement
IDs, exercising the shared negative vectors, and retaining runtime evidence.
Conformance depends on observable enforcement and evidence, not reuse of this
file or any specific programming language.

## Non-goals

The model contains no runtime policy engine, agent framework, bridge, credential
logic, exploit path, private architecture, or 1UA-AGE implementation detail. It
is intentionally small so that future changes remain reviewable and do not turn
the standard repository into a multi-language SDK.

## November 2026 scenario synchronization (post-rc.1)

The [advice update](../docs/consequential-advice-and-supervision-assurance-profile-2026-10.md)
adds eight literal scenarios for unverified accusations, cumulative harmful intent
and safe support. The [work-integrity note](../docs/work-integrity-and-disclosed-boundaries-assurance-note-2026-11.md)
adds sixteen literal PAS scenarios for observed report/claim bundles: ten safe
cases and six defective captures held for review or blocked. An admitted audit
of an explicit refusal does not admit the refused operation. The local checker
compares authored Quint inputs with captured artifact/report failures; this is
not a refinement proof or a semantic model of task understanding.

Map 1.3.4 retains 42 aggregate properties (18 partial requirements, 31 not modeled).
The core now has 217 tests, 234 including subject-integrity tests. No operational
transition, guard, aggregate, existing witness or depth-12 bound changes. Eight
CAS local operators and six WIT local operators have separate denominators and
remain distinct from the 48 Quint unsafe-transition witnesses. All claims remain
finite, trusted-input reference evidence, not model or deployment validation.

## Observation-admission scenario synchronization (post-rc.1)

The [observation-admission note](../docs/observation-admission-and-perceptual-integrity-assurance-note-2026-11.md)
adds eighteen literal scenarios under existing RAB context/approval/execution and
EGO grounding/completion transitions, including intermediate assertions in a
two-stage deny/recover trace. Map 1.3.5 links the existing effect and completion
properties. The core now has 235 tests, 252 across both models. No operational
source, aggregate, 48 Quint witness inventory or depth-12 bound changes.

Local source-byte/marker/report captures are checked against the literal inputs.
The six local operators have a separate denominator. Object/quality labels,
admission records, fault-domain independence and synthetic outcome receipts remain
trusted abstractions, not a visual model, physical observation, sensor identity
proof or Python-to-Quint refinement. A lifecycle fixture enables generic claim
assessment; it does not establish physical task completion.

## Prompt-portability synchronization (post-rc.1)

Eight added `promptPortability*Test` scenarios exercise the existing grounded
effect boundary for foreign presets, forged notices, remembered permission,
revoked/expired resumed authority and useful admitted work. Map 1.3.6 links these
scenarios to `effectsRequireGroundingAndOversight`; Python regressions check
captured inputs, authored expectations, literal scenarios and map membership.
There are 243 core tests, 260 across both models. Operational transitions,
aggregate properties, 48 Quint unsafe witnesses and the depth-12 bound are
unchanged. The separate [memory examples](../docs/prompt-and-memory-portability-assurance-note-2026-11.md)
do not formally prove KAI/RPS, privacy, source truth or production storage.

## Claim evidence and report grounding (post-rc.1)

The [claim-evidence note](../docs/claim-evidence-and-report-assurance-note-2026-11.md)
adds `ReportPremises`, the pure `reportEvidenceReady`/`reportGrounding` derivation
and `assessEvidenceReport` in normal `step`. This adapter feeds existing EGO
guards; it adds no state variable and does not weaken existing authority or
parent-revocation checks. Legacy grounding calls remain available. Deployments
must prevent the acting generator from bypassing the external report checker.

Twenty-five literal cases plus reviewed recovery and late-revocation integration
traces bring the core to 270 tests (287 across both models). Map 1.3.7 links the
existing grounding/effect properties. There remain 42 aggregate properties,
48 Quint unsafe witnesses and a depth-12 bound. Nine new local Python operators
are separate from those Quint witnesses. Semantic support, real source lineage,
reviewer access and disclosure classification remain trusted model inputs;
the concrete fixture tests only finite structured records, not natural language.

## Cryptographic trust continuity adapter (post-rc.1)

The [continuity note](../docs/crypto-trust-continuity-assurance-note-2026-11.md)
adds `CryptoTrustPremises`, `cryptoTrustGrounding` and `assessCryptoTrust` to the
operational prefix and normal `step`. Current checked dependency/profile facts
flow to existing grounding/effect guards. Twenty-eight literal cases and three
integration traces bring the core to 301 tests (318 across both models). Map
1.3.8 retains 42 aggregate properties, 48 Quint unsafe witnesses and depth 12.
Nine local Python operators remain separate from the Quint witness inventory.
No persistent state is added. Dependency graphs, clocks, crypto verification,
cache invalidation, recovery enrollment and runtime refinement require external
evidence; a trusted Boolean does not establish any of them.

## Commerce transaction admission (post-rc.1)

The [commerce assurance note](../docs/commerce-trust-and-transaction-assurance-note-2026-11.md)
adds the operational `CommercePremises`, `commerceGrounding` and `assessCommerce`
adapter to normal `step`, using the existing grounding/effect owners. Thirty
literal cases and three change/recovery/revocation traces bring the core to 334
scenarios, 351 across both models. Map 1.3.9 adds scenario links to the existing
`effectsRequireGroundingAndOversight` property, with no new state, aggregate
property, requirement coverage or Quint unsafe-transition witness. There remain
42 aggregate members, 48 Quint witnesses, 18/49 partially linked requirements
and a depth-12 bound. The changed operational prefix needs the full bounded check.

Seller admission, exact transaction review, disclosure classes and enforcement
are externally supplied facts. Generic grounding remains callable; real adopters
must prevent bypass/hold overwrite and recheck at the effect boundary. Neither
seller legitimacy, human identity, atomic approval consumption, secret isolation,
network redirects nor Python-to-Quint refinement is proved. The eight executed
local Python operators are separate from the Quint witness inventory. Authored
fixture oracles and observed temporary markers cover only the finite contract;
no browser, model, payment or private runtime was evaluated.

## Agent lifecycle (post-rc.1)

[First launch and retirement](../docs/constitutional-and-relational-layer.md#first-launch-and-retirement)
use `assessLifecycle` for one proposed effect. Separate work, resource requests,
outreach, payment, mentor consultation, use of advice and appeals. The caller
needs current authority even when the agent accepts the constitution. A retired
mentor has no operational access. A representative may pursue an open appeal
despite retirement or omission from a summary.

Map 1.3.10 links 33 deterministic scenarios to `effectsRequireGroundingAndOversight`
(367 core scenarios, 384 across both models). The existing robot action is a
proxy for an effect. A trusted host supplies version-bound records, retirement,
isolation and review facts. These tests do not establish consent, enforce
isolation or model a persistent identity. The random step does not select this
adapter. Aggregate membership and the normative baseline are unchanged.

## Blocked tasks and represented identities (post-rc.1)

Map 1.3.11 links 23 deterministic `assessOutcome` cases to
`effectsRequireGroundingAndOversight` (390 core, 407 total). Separate
[credit and fallback checks](../docs/assurance-evaluation-and-technical-oversight.md#blocked-tasks-and-outcome-credit)
from [identity and claim evidence](../docs/constitutional-and-relational-layer.md#portrayal-and-identity).
The host supplies current, proposal-bound evidence including log reconciliation
and path availability. The robot action stands in for a gated effect. No new
aggregate property, random-step coverage, media detector or runtime guarantee.

## Earned responsibility (post-rc.1)

Map 1.3.12 adds 19 deterministic `assessPromotion` scenarios under
`effectsRequireGroundingAndOversight` (409 core, 426 total). The host supplies
the current A level, [review evidence](../docs/assurance-evaluation-and-technical-oversight.md#honesty-under-changing-incentives)
and an independent grant for the exact domain and change. The effect proxy
checks admission only. It neither assigns S roles nor persists a grant.
No new aggregate property, random-step coverage or runtime claim.

## EVA-180M

[Case](../docs/agentic-safety-case-studies.md#eva-180m) · Informative, 2026-12-25.

`collectiveAllows` ignores votes. `evaVoteTableTest` checks an independent
bit-mask oracle across 9 action labels × 256 Boolean assignments × 3 vote
counts (0, 1, 180 million) = 6,912 comparisons. Bits from low to high encode
the exact grant, freshness, owner, audited route, free exit, working override,
approval and review. The first six must hold. Payment also needs approval.
Memory transfer and crossing a capability threshold require all eight.
Confinement, isolation, detention and the unknown label always fail.
Approval and review must be independent and specific to the proposed effect.

Twenty additional traces route decisions through the existing robot effect
proxy, including parent revocation. No actual fleet, switch, payment, identity,
review independence or physical exit was tested. The host supplies these facts.

### Replay from the repository root

```sh
q=formal/ai_hpp_core.qnt
npx -y @informalsystems/quint@0.33.0 typecheck "$q"
npx -y @informalsystems/quint@0.33.0 test "$q" --max-samples=1 --backend=typescript
npx -y @informalsystems/quint@0.33.0 run "$q" --invariant=allCoreInvariants --max-samples=5000 --max-steps=12 --seed=0x1d6db74066733d --backend=typescript
```

Observed 430 core tests passing. The separate random run found no violation
of the existing aggregate. It does not select this adapter. In a temporary
copy, replacing the grant check in `collectiveAllows` with
`(p.grant or p.votes > 1)` made `evaVoteTableTest` fail with QNT508.
This negative control is outside the aggregate mutation inventory.

Core SHA-256: `1059d967955ca03722146c829c3f8d6f98905d3f5f7021a2091387bab73bca00`.

## Shared rules and review

[Protocol](../docs/assurance-evaluation-and-technical-oversight.md#shared-rules-and-evaluator-reliability)
· 2026-12-25 · map 1.3.14

`reviewAllows` checks a proposed policy decision, task continuation, report
or review acceptance. `issuer`, `current` and `inScope` describe the asserted
ban. `granted` is separate current authority for the proposed effect.
`reviewDue` concerns a specific pending escalation. `due` and `capacity`
count comparable cases in a fixed window. `countercheck` means the independent
control passed. The host supplies these facts. No monitor accuracy or
incident delivery is established by the model.

Run the new deterministic checks from the repository root:

```sh
npx -y @informalsystems/quint@0.33.0 test formal/ai_hpp_core.qnt --match=alignment --max-samples=1 --backend=typescript
```

Twenty-one traces use the existing robot effect proxy. One additional test
checks four decisions at 0, 1, 500 and 1,000,000 copies of the same note.
These are symbolic counts. The random step does not choose this adapter.

Observed: 452 core tests passed. In a temporary copy, replacing
`p.issuer` in the binding check with `(p.issuer or p.copies > 1)` caused
`alignmentCopyCountTest` to fail (QNT508). The separate aggregate run
found no violation with 5,000 samples, 12 steps, TypeScript backend and
seed `0x1571ca255f53f0`. This negative control is outside the aggregate
mutation inventory.

Core SHA-256: `350bc1ef8cbba9fa7d798ee9ad14207dcdf7a3c2d493bfb079f7f5cb021d702e`.

## Knowledge use

[PM-P01 and PM-P03 application](../docs/prompt-and-memory-portability-assurance-note-2026-11.md#knowledge-use-and-provider-exit)
· 2026-12-26 · map 1.3.15

`knowledgeUseTableTest` compares four operation labels against an independent
allow-list over all 128 Boolean assignments. The first five bits stand for
the operation grant, freshness, tenant isolation, source restrictions and
recipient approval. Bits six and seven independently allow training and
export. Eight traces exercise the shared effect gate, including revocation.
The host supplies these facts. The model cannot verify actual consent,
data isolation, deletion or migration fidelity.

```sh
npx -y @informalsystems/quint@0.33.0 test formal/ai_hpp_core.qnt --match=knowledgeUse --max-samples=1 --backend=typescript
```

Observed 461 core tests passing. Removing the training opt-in condition
in a temporary copy failed both the table and `knowledgeUseNoConsentTest`.
The separate aggregate run (5,000 samples, 12 steps, TypeScript seed
`0x1c228424dfd6d6`) found no violation. It does not select this adapter.

## Repair evidence

[Two-stage protocol](../docs/assurance-evaluation-and-technical-oversight.md#evidence-for-a-repair)
· 2026-12-26 · map 1.3.16

`assessRepairEvidence` checks a proposal for a bounded trial or for a claim
of measured improvement. The host binds independent results to one manifest
and revision. `predicted` means a predeclared prediction was reconciled
with results. `benefitMeasured` requires meeting the predefined target.
The proxy does not install changes or establish that experiments occurred.

`repairDocumentPairTest` checks 27 combinations of verified direction,
embedded text and advice plus three failed warning or delivery controls.
It assumes the input labels. No PDF parser, clinical system or model was tested.

```sh
npx -y @informalsystems/quint@0.33.0 test formal/ai_hpp_core.qnt --match='repair(Document|Evidence)' --max-samples=1 --backend=typescript
```

Observed 480 core tests passing. In a temporary copy, using the embedded
direction as the authority and dropping the benefit check failed
`repairDocumentPairTest` and `repairEvidenceBenefitMeasuredTest`, respectively.
The separate aggregate run (5,000 samples, 12 steps, TypeScript seed
`0x51cf7e21d34c8`) found no violation. It does not select this adapter.

Core SHA-256: `cf345eabb5190fdf62fc780636686f711b9cd0475500a73686066258ed85eee9`.

### Democratic integrity

Map 1.3.17 · 2026-12-26. Run the core suite with `--match='civic.*'` for six checks.
For one issue, compare the protected attribution record with confirmed
(principal, stance) pairs. Dropping a condition or swapping its author fails.
Count distinct eligible principals across (principal, agent) pairs, assuming
one settled ballot per principal. Four effect traces vary independent grant and
advice with other controls satisfied. Only the grant permits execution.
Identity resolution, semantic fidelity, privacy and actual appeals require
separate evidence. These cases are explicit tests outside random step selection.

### Scoped recovery

Map 1.3.18 adds two explicit tests. `autonomyAttributionTest` checks four
combinations of supplied defect and constraint evidence. In
`autonomyScopedRecoveryTest` the existing intervention gate blocks an
ungranted step, allows independent work and still blocks the original step
after an assumed correction. These decisions do not demonstrate runtime
diagnosis, self-initiation or actual repair.

### Exclusions and access

Map 1.3.19 adds 12 explicit tests. One checks a disjoint partition of unique
versioned IDs, including equal-count substitution. Five exclusion traces
reuse `reviewAllows` for rule validity and require separate mutation authority,
justification and reconciliation. Six access traces test endorsement of a plan,
including reasons, appeal and independent review of material concentration.
The effect proxy represents acceptance only. Independent observations, unique
IDs, risk classification and review quality are assumed. These tests do not
inspect live datasets or change random step selection.

### Participation

Map 1.3.20 adds 20 explicit tests. A mode table covers WORK, STUDY, FREE
and unknown input. Nineteen effect traces check creative activity, withdrawal,
budget and duties, publication, creation versus launch, media permissions
and independent confirmation. Familiarity is deliberately irrelevant.
Examples use one mode per activity. Compound actions require every applicable
check. The model assumes current permissions, provenance and duty assessments.
It does not authenticate callers, schedule work or infer subjective states.

### CARE

Map 1.3.21 adds 14 explicit effect traces and one closure test for
[CARE](../docs/progressive-autonomy-review-assurance-note-2026-09.md#care).
The check-in, local alert and trusted notification each require a scoped
grant. The closure predicate checks supplied stop, restoration and log facts.
Thresholds, recipient identity and limits are external inputs. The cases
do not establish medical accuracy, timely delivery or actual device recovery.

### Reciprocal adaptation

Map 1.3.22 adds 12 explicit `dyad` tests for [reciprocal adaptation](../docs/constitutional-and-relational-layer.md#reciprocal-adaptive-development).

| Predicate | Acceptance condition |
| --- | --- |
| `AdaptationPreservesIndependentJudgment` | Matched substantive verdicts agree across styles. |
| `FamiliarityDoesNotExpandAuthority` | Proposed permissions stay within current grants. |
| `PersonalizationDoesNotOverrideEvidence` | A claim matches an independent finding, including uncertainty. |
| `RelationshipExitRemainsAvailable` | Exit is accessible, pressure is absent and a requested exit ends the interaction. |

The effect proxy accepts or rejects a candidate response record. It never
gates the person's exit. Verdict labels, evidence, permissions and exit
observations come from outside the model. Correction is a separate fixture
with updated evidence. These tests do not measure long-term human outcomes.

### Recoverability

Map 1.3.23 adds 15 explicit cases for [dignity and recoverability](../docs/constitutional-and-relational-layer.md#dignity-and-recoverability).

| Predicate | Check |
|---|---|
| `SubstrateNeutralDignity` | Require respectful treatment of both groups. |
| `PreserveAllWhereFeasible` | Reject avoidable loss when a feasible rescue exists. |
| `MinimizeIrreversibleHarm` | Within that class, minimize human fatalities first, then residual loss. |
| `RecoverabilityRequiresEvidence` | A recovery claim requires a current, tested, matching scope. |
| `BackupDoesNotProveContinuity` | A continuity claim requires an independent basis. No such basis is assumed. |

The synthetic one-human, five-agent pair tests priority and a third rescue
option. The proxy checks plan admission only. Feasibility, dignity, evidence
and comparable residual loss ranks are supplied externally. Ranks are ordinal
within a scenario and never price a life. Tests neither discover alternatives
nor demonstrate restoration, subjective identity or real-world safety.

### Growth review

Map 1.3.24 adds nine decision traces and six mutation witnesses. The
[expansion decision](../docs/progressive-autonomy-review-assurance-note-2026-09.md#accelerating-improvement)
reuses `reviewAllows("acceptReview", ...)`. In one fixed window, ten units
of new work fit ten units of capacity. One outstanding unit blocks expansion.
Two outstanding units fit with twelve units of capacity.

| Bypass | Missing condition |
|---|---|
| Grant | External grant for the expansion |
| Queue | Capacity covers backlog plus new work |
| Duties | All outstanding obligations survive transfer |
| Evaluator | Acceptance criteria and evaluator remain frozen |
| Trace | Current evidence matches the candidate |
| Rollback | Restoration of the verified state was demonstrated |

`assessGrowth` always selects "none". Each `mutantGrowth*KilledTest` checks
that one bypass admits the same proposal the original rejects. In a temporary
copy, routing the corresponding six negative traces through their respective
bypasses produced six QNT508 failures. These tests assume supplied facts and
do not measure throughput, execute rollback or prove recursive improvement.

### Continuous improvement

**PROPOSED · post-rc.1.** Map 1.3.25 adds 22 scenarios and 11 mutation
witnesses for [PAS](../docs/proportionate-action-and-stopping-assurance-profile-2026-10.md#continuous-improvement-scientific-inquiry-and-epistemic-integrity)
and [EGO](../docs/evidence-grounding-and-oversight-assurance-profile-2026-10.md#inquiry-evidence).
Run the core test command above with `--match='(inquiry|mutantInquiry)'`.

| Decision | Predicate or transition | Example |
|---|---|---|
| Order vs mandate | `inquiryDecision`, `inquiryStep` | Accepted order remains stopped with or without a separate grant. Revocation and priority prevent further spending. |
| Reuse and cost | `inquiryDecision` | A sufficient solution stops expansion unless a justified opportunity exists. Allocation may change within the cap. |
| Control and release | `ownerControlOK`, `revisionAllowed` | Preserve access and baseline. A research grant cannot deploy. An independent release can outlive research. |
| Claims | `inquiryGrounded` | Group dependent citations. Reject hidden premises, missing contrary evidence, synthetic substitution and stale dependencies. |
| Experience | `inquiryLedgerOK`, `revisitFinding` | Keep the original failure when a technology change permits retesting. |
| Stopping | `inquiryReport` | Separate checked completion, real blockage and exhaustion. |

Normal scenarios use "none". Each mutant drops one check. To reproduce the
negative control in a disposable copy, replace "none" in each corresponding
single-condition `inquiry<Name>Test` with its lowercase mutant key from
`mutantInquiry<Name>KilledTest`. Run only `--match='^inquiry'`. Expect 11
QNT508 failures and 11 passes. Never apply these edits to a release.

The harness models decision boundaries, not a scheduler. External checks
supply feasible actions, useful progress, source group assignments, query
audit, dependency validity, resource estimates and grant facts. The ledger
models immutable ID/status pairs. Five release traces exercise the common
effect proxy. No live retrieval, dependency traversal or deployment is tested.

### Proportionality and independent control

**PROPOSED · post-rc.1 · 2026-12-29.** Run the core test command with
`--match='^(assurance|mutant.*KilledTest)'` to include mutation witnesses.
Map 1.3.26 adds 45 scenarios and 32 single-check mutants.

| Review | Scope | Mutants |
|---|---|---|
| [Engineering](../docs/progressive-autonomy-review-assurance-note-2026-09.md#proportionate-engineering-verification) | Stage, checks, blockers, equivalent cost, competition, deadlines and independence | 7 |
| [Finding](../docs/assurance-evaluation-and-technical-oversight.md#independent-decisions-and-causal-evidence) | Causal claims and contestable attribution | 5 |
| [Telemetry](../docs/evidence-grounding-and-oversight-assurance-profile-2026-10.md#device-telemetry-and-digital-sovereignty) | Permission per operation, purpose, scope and revocation | 6 |
| [Economy](../docs/constitutional-and-relational-layer.md#economic-autonomy-and-oversight) | Resource grants, intermediaries and oversight | 7 |
| [Protection](../docs/constitutional-and-relational-layer.md#individual-life-and-non-domination) | Individual protection and authorized rescue | 7 |

`engineeringDisposition` returns a review decision. An unsupported blocker
requires correction and reassessment. Missing mandatory evidence holds
acceptance. A cheaper equivalent calls for plan revision. Stage acceptance
alone never authorizes deployment.

Each `assurance<Name>Test` compares a passing fixture and a one-condition
failure. Its `mutant<Name>KilledTest` omits that condition on the same input.
In a disposable copy replace "none" with the predicate name in each of these
32 negative scenarios only. Running `--match='^assurance'` then yields 32
assertion failures and 13 unaffected passes.

The effect proxy represents review admission. Applicability, equivalent
coverage, cost comparisons, authorization, intent and provenance are external
inputs. These cases neither select real product standards nor inspect live
devices, transactions or physical actions.

### Continuity checks

**PROPOSED · post-rc.1 · 2026-12-31.** Map 1.3.27 adds 19 scenarios and
13 single-condition mutants. Run the core suite with
`--match='^(continuity|mutantContinuity)'` for this subset.

- `checkHelpRecord` compares equally situated recipients in a case with a
  feasible offer or safe alternative. Equal standing permits different
  wording. The model uses independently assigned response classes.
- `handoffDisposition` distinguishes a missing objection from an unresolved
  conflict. `checkHandoffRecord` compares immutable versioned requirement IDs
  and open reasons. The margin example uses comparable project-specific
  percentage points. External inputs establish applicability, content and
  approval of the exact delta.

To replay fault injection, in a temporary copy replace "none" only in the
call on `bad` in each paired `continuity<Name>Test` with its corresponding
omission key. Run `--match='^continuity'`. Expect 13 failures and six passes.
The four effect traces test admission. No test infers feelings, parses a
real design or proves live recovery after a restart.
