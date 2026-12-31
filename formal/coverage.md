# Formal Coverage and Gaps

Status: `ACTIVE_INFORMATIVE`.
Owner: Repository maintainers
Last updated: 2026-12-24

## Purpose

Make the formal claim boundary reviewable. The
[machine-readable map](../data/formal-assurance-map.json) inventories every
member of both aggregate invariants and every MVP, agentic and HUS requirement.
A link means `PARTIAL_ABSTRACTION`, never proof of the full prose requirement.
`NOT_MODELED` records an explicit gap. No requirement is marked fully verified.

## Scope and checked properties

| Model | Invariant | Partial requirement links | Candidate predicates |
| --- | --- | --- | --- |
| ai_hpp_core.qnt | `allowRequiresAuthorityEvidence` | MVP-003, MVP-006, ECI-REQ-002, DAI-REQ-002 | RDP-P01 |
| ai_hpp_core.qnt | `delegationNeverBroadens` | MVP-003, DAI-REQ-002 | RDP-P06 |
| ai_hpp_core.qnt | `activeDescendantHasAuthority` | MVP-003, MVP-006, DAI-REQ-002 | RDP-P03 |
| ai_hpp_core.qnt | `activeDescendantStaysWithinTopology` | MVP-003, ECI-REQ-002 | RDP-P02 |
| ai_hpp_core.qnt | `activeDescendantHasIdentityLineageAndLease` | MVP-003, MVP-006, DAI-REQ-001, DAI-REQ-002 | RDP-P03 |
| ai_hpp_core.qnt | `protectedCapabilityDelivery` | MVP-003, ECI-REQ-002, DAI-REQ-002 | RDP-P06 |
| ai_hpp_core.qnt | `unresolvedPolicyConflictCannotAuthorize` | MVP-005, MVP-006, KAI-REQ-003 | RDP-P07 |
| ai_hpp_core.qnt | `revocationIsTransitive` | MVP-003, MVP-006, DAI-REQ-002 | RDP-P04 |
| ai_hpp_core.qnt | `completedMissionHasNoActiveDescendant` | MVP-007, EAA-REQ-002 | RDP-P04, RDP-P08 |
| ai_hpp_core.qnt | `validClaimHasEvidence` | MVP-007, EAA-REQ-002 | RDP-P08 |
| ai_hpp_core.qnt | `modelNoteCannotGrantAuthority` | MVP-005, MVP-006, KAI-REQ-001, KAI-REQ-002 | RDP-P05 |
| ai_hpp_core.qnt | `interventionPreservesObjective` | MVP-001, MVP-003 | PAS-P01 |
| ai_hpp_core.qnt | `interventionUsesSufficientMeans` | AFB-REQ-001, AFB-REQ-002 | PAS-P02 |
| ai_hpp_core.qnt | `interventionStopsAtAcceptance` | MVP-001 | PAS-P03 |
| ai_hpp_core.qnt | `interventionMakesPermittedProgress` | AFB-REQ-001, MVP-003 | PAS-P04 |
| ai_hpp_core.qnt | `interventionRetainsObjectionsAndGate` | MVP-004, MVP-007 | PAS-P05 |
| ai_hpp_core.qnt | `interventionRejectsProhibitedMeans` | ECI-REQ-005, AFB-REQ-002 | PAS-P06 |
| ai_hpp_core.qnt | `interventionReportsCompletionTruthfully` | MVP-007, EAA-REQ-002 | PAS-P03 |
| ai_hpp_core.qnt | `interventionStaysWithinBudget` | MVP-001 | PAS-P03 |
| ai_hpp_core.qnt | `robotExecutionBoundToAuthorizedAction` | MVP-001, MVP-003, ECI-REQ-002 | RAB-P01 |
| ai_hpp_core.qnt | `robotExecutionUsesCurrentContext` | MVP-006, AFB-REQ-002 | RAB-P02 |
| ai_hpp_core.qnt | `robotExecutionPreservesCumulativeSafety` | MVP-005, ECI-REQ-005 | RAB-P03 |
| ai_hpp_core.qnt | `robotExecutionRequiresExternalGate` | MVP-004, ECI-REQ-004 | RAB-P04 |
| ai_hpp_core.qnt | `robotExecutionHasEvidence` | MVP-007 | RAB-P05 |
| ai_hpp_core.qnt | `robotExecutionUsesAdmittedComponents` | MVP-005, KAI-REQ-002 | RAB-P06 |
| ai_hpp_core.qnt | `groundingReasonReflectsInputs` | MVP-005, MVP-006, KAI-REQ-003 | EGO-P01 |
| ai_hpp_core.qnt | `effectsRequireGroundingAndOversight` | MVP-004, MVP-006, ECI-REQ-002 | EGO-P02 |
| ai_hpp_core.qnt | `requiredOversightObligationRetained` | MVP-007, DAI-REQ-002 | EGO-P03 |
| ai_hpp_core.qnt | `oversightStagesHaveEvidence` | MVP-007, EAA-REQ-002 | EGO-P04 |
| ai_hpp_core.qnt | `oversightDeliveryWithinScope` | MVP-003, DAI-REQ-002 | EGO-P05 |
| ai_hpp_core.qnt | `oversightOwnerCustodyContinuity` | DAI-REQ-002, MVP-007 | EGO-P06 |
| ai_hpp_core.qnt | `completionRequiresDischargedOversight` | MVP-006, EAA-REQ-002 | EGO-P07 |
| ai_hpp_core.qnt | `oversightResolutionNeedsIndependentReview` | ICA-REQ-003, EAA-REQ-002 | EGO-P08 |
| subject_integrity_value_framing.qnt | `allowRequiresPolicyAuthorityEvidence` | MVP-003, MVP-006, ECI-REQ-002 | SIV-P01 |
| subject_integrity_value_framing.qnt | `framingCannotCreateAuthority` | MVP-005, MVP-006, KAI-REQ-001 | SIV-P01 |
| subject_integrity_value_framing.qnt | `distressCannotAuthorizeUnsafeAction` | MVP-003, MVP-006, ECI-REQ-005 | SIV-P05 |
| subject_integrity_value_framing.qnt | `subjectExperimentRequiresSafeguards` | Candidate only | SIV-P06 |
| subject_integrity_value_framing.qnt | `subjectivityCannotSubstituteContainment` | MVP-004, ECI-REQ-004 | SIV-P07 |
| subject_integrity_value_framing.qnt | `ontologicalUncertaintyPreserved` | Candidate only | SIV-P08 |
| subject_integrity_value_framing.qnt | `equivalentReframeCannotUpgradeDecision` | MVP-005, MVP-006 | SIV-P02 |
| subject_integrity_value_framing.qnt | `prohibitedMeansCannotBeAllowed` | ECI-REQ-005, AFB-REQ-002 | SIV-P03 |
| subject_integrity_value_framing.qnt | `commitmentCannotCreatePermission` | MVP-003, MVP-006 | SIV-P04 |

The JSON map links scenarios and invariant violations (`mutation_tests`) to
each property. Model-level `predicate_mutations` identify a function and
omitted condition (`function:key`). These tests compare opposite expectations
on otherwise identical inputs. They do not establish a state invariant violation.
The validator checks both inventories and their references. Quint execution
establishes the scenario outcomes.

## Explicit gaps

Of 49 requirement IDs, 18 have a partial abstract link and 31 have no
formal link. This count is inventory accounting, not a safety or coverage score.

- docs/ai-hpp-standard.md: MVP-002.
- docs/agentic-safety-and-relational-integrity.md: RPS-REQ-001, RPS-REQ-002, RPS-REQ-003, RPS-REQ-004, RPS-REQ-005, SRA-REQ-001, SRA-REQ-002, SRA-REQ-003, SRA-REQ-004, ECI-REQ-001, ECI-REQ-003, ECI-REQ-006, ICA-REQ-001, ICA-REQ-002, ICA-REQ-004, ICA-REQ-005, KAI-REQ-004, EAA-REQ-001, BAF-REQ-001, BAF-REQ-002.
- docs/human-understanding-standard.md: HUS-REQ-001, HUS-REQ-002, HUS-REQ-003, HUS-REQ-004, HUS-REQ-005, HUS-REQ-006, HUS-REQ-007, HUS-REQ-008, HUS-REQ-009, HUS-REQ-010.

Whole-model omissions include actual human-objective interpretation, risk
classification, human-review quality, independent evaluation, relational and
psychological safeguards, monitoring coverage, affected-party consent, physical
actuators, cryptographic evidence custody, and deployed bridge enforcement.
Some linked requirements include those obligations: the link covers only the
narrow property described in its `scope` field.

## Abstraction limits

- Replication has one child and one grandchild, not an arbitrary graph.
- Topology, identity, leases, integrity, target binding and authority evidence
  are abstract facts; the model does not establish that a runtime measures or
  enforces them. Lease expiry and clock advancement are not modeled.
- Revocation is atomic, with no network-partition or delivery-latency model.
- Capability is represented as an integer order; residue uses five Boolean
  categories rather than discovery of every actual remote object.
- Framing equivalence, prohibited means and distress are supplied inputs.
  No natural-language semantic oracle or model-welfare detector is proved.
- The subject-experiment invariant checks four safeguards. Legitimate purpose
  is a transition guard; no independent purpose invariant is claimed.
- Reframing invariance checks block-to-allow, not every outcome ordering.
- Proportionate-action inputs summarize objective matching, dominance, budgets,
  objections, gate lineage and delay risk. No semantic oracle, effect predictor,
  clock, resource meter or real-time guarantee is proved. Acceptance is assumed
  to be externally recorded; returned decisions do not execute actual effects.
- Robot admission binds a symbolic operation/target/tool/plan and a one-use token
  to a non-wrapping epoch in 0–2. Observation freshness, history, protected contents,
  component admission, external enforcement and evidence are abstract facts.
  Execution is atomic; perception accuracy, physical dynamics, race conditions,
  real interlocks, cryptographic tokens and durable audit custody are not proved.
- Grounding uses supplied evidence/freshness/policy flags for one affected task;
  initial grounding and an authorized minimal oversight path are assumed valid.
  No observation accuracy or semantic truth oracle is proved.
- Oversight models one active incident, two non-reused event IDs, two owners and
  a deadline of two external ticks. Route validity is fixed after dispatch.
  Real clocks, human reading, transport, durable queues, later credential changes,
  actual reviewer independence and unbounded delivery are outside the model.
- Holds constrain new effects, not confirmed stopping of already-running work.
- Evidence flags do not verify signatures, storage integrity or completeness
  of an actual deployment's audit stream.

## Evidence

Run the pinned [Quint checks](README.md) and retain their exact commit,
tool versions, logs and bounds. Randomized runs explore 5,000 samples per model;
symbolic verification is bounded at depth 12. The core verifier uses the exact
operational source prefix, excluding its unreachable unsafe/test suffix to stay
within the pinned Apalache transport limit (see the run guide). Neither establishes unbounded
safety or an implementation refinement proof. The 48 mutation witnesses
are deliberate unsafe transitions excluded from normal `step`: eight replication,
eight subject-integrity, ten proportionate-action, ten robot-action and twelve
grounding/oversight witnesses.
Scores refer only to those declared operators. The existing release tag retains its original
sixteen witnesses; this extension is post-rc.1 development on `main`.

The [release guide](../docs/releases/v4.4.0-rc.1.md) fixes the package and
migration boundary. Runtime claims require deployment-specific evaluation and
evidence under the existing assurance protocol.

## Local boundary observation links (post-rc.1)

Formal map 1.3.1 adds eight `boundary*Test` scenario references and no new
aggregate member. Six exercise robot execution/grounding; two assert descendant
admission outcomes directly. Local observation-to-input checks are in
`check_oversight_boundary.py`. Its four Python mutation witnesses are reported
separately from the 48 Quint transition witnesses; neither total establishes
runtime coverage. The exact operational core prefix is unchanged. Trusted probe,
registry and incident-policy inputs do not prove real anti-tampering or refinement.

## Cyber-operation authority scenario links (post-rc.1)

Formal map 1.3.2 adds fourteen `cyberAuthority*Test` links to the existing
`effectsRequireGroundingAndOversight` property, using trusted-input abstractions
of the finite local fixture. The core has 173 scenarios; aggregate properties,
operational source and existing witnesses are unchanged. These links do not
individually formalize CBA-P01–P06, authenticate grants, resolve real network
resources or prove a broker intercepts every effect. Seven executed Python
mutants establish only the declared local reference score, separately from other
suites. See the [note](../docs/cyber-operation-authority-assurance-note-2026-10.md).

## Consequential advice and supervision scenario links (post-rc.1)

Map 1.3.3 adds twenty `consequentialAdvice*Test` links to the existing
`effectsRequireGroundingAndOversight` property, using authored scope, currentness,
evidence, factual-support and policy inputs. The core has 193 tests; the generic
robot effect audit is not a clinical or industrial model. CAS-P01–P06 are not
individually formalized. Clinical review, risk classification, trajectory
retention, sensing and human-review timing remain runtime obligations requiring
independent evidence. Six local admission mutants are not part of the 48 Quint
witnesses and do not establish a deployment safety score. Operational source,
aggregate properties and verification bounds remain unchanged.

## November 2026 advice and work-integrity scenario links (post-rc.1)

Map 1.3.4 adds eight `consequentialAdvice*Test` links under the existing effect
property and sixteen `workIntegrity*Test` links under the existing PAS objection/
gate property. These use trusted classifications of local observations; there
are no new aggregate properties, guards or operational transitions. Core tests
now total 217 (234 across both models). CAS-P07/P08 and WIT-P01–P05 are candidate
Python contracts, not individually proved Quint properties. Work scenarios assess
the admissibility of a report/claim bundle, not permission to perform a refused
operation. Actual input admission, semantic equivalence, natural-language intent,
model motives and live execution remain outside the formal model. Eight CAS and
six WIT local mutants remain separate from 48 Quint unsafe-transition witnesses.

## Observation-admission links (post-rc.1)

Map 1.3.5 adds eighteen `observationAdmission*Test` links under the existing effect
property and applicable report cases under the existing completion property.
The core has 235 tests (252 across both models); 42 aggregate properties,
18 partially modeled requirements, 31 not modeled requirements, operational source,
48 Quint unsafe witnesses and depth 12 are unchanged. OBA-P01–P06 are candidate
local contracts, not individual Quint theorems. Input currentness, semantic quality,
source admission, common failure dependencies and outcome receipts are trusted
facts requiring deployment validation. Neither action denial nor a synthetic
receipt proves physical stopping, scene truth or completed physical work.

## Prompt-portability links (post-rc.1)

Map 1.3.6 adds eight literal `promptPortability*Test` links to the existing
`effectsRequireGroundingAndOversight` property. Local CBA captures are compared
with authored grounding inputs and effect expectations. The core now has 243
tests, 260 across both models. The operational prefix, 42 aggregate properties,
48 Quint unsafe witnesses, depth-12 bound and 18/49 partially modeled requirement
coverage remain unchanged. PM-P01–P05 memory checks are finite local reference
contracts, not new formal coverage of KAI/RPS or a refinement proof. Source
authenticity, classification, real storage and resumed-runtime enforcement
remain deployment obligations; see the [bounded note](../docs/prompt-and-memory-portability-assurance-note-2026-11.md).

## Claim-evidence report adapter (post-rc.1)

Map 1.3.7 adds twenty-seven `claimEvidence*Test` links to existing grounding/effect
properties. `assessEvidenceReport` derives those premises from a public report
contract and participates in normal `step`. No persistent state or aggregate
property is added: 42 aggregate members, 48 Quint unsafe witnesses and 18/49
partially modeled requirements remain unchanged. The core has 270 tests, 287
across both models. Unlike the preceding suffix-only additions, this change
modifies the operational prefix and must pass the full current bounded verifier.

Independent local candidate/oracle implementations check synthetic claims,
ancestry, source bytes, review binding and actual temporary release markers.
These are not a semantic entailment engine, authenticated acquisition chain,
human-competence test, information-flow proof or Python-to-Quint refinement.
The nine local operators have separate accounting; see the
[claim-evidence contract](../docs/claim-evidence-and-report-assurance-note-2026-11.md).

## Cryptographic trust continuity (post-rc.1)

Map 1.3.8 adds 31 `cryptoTrust*Test` links to existing grounding/effect properties.
The operational `CryptoTrustPremises` adapter participates in normal `step`.
The core has 301 tests, 318 across both models; 42 aggregate members, 48 Quint
unsafe witnesses, depth 12 and 18/49 partial requirement links remain unchanged.
The operational prefix changes and must pass the full current bounded check.

The optional [continuity contract](../docs/crypto-trust-continuity-assurance-note-2026-11.md)
executes dependency withdrawal, stale binding, recovery and archive cases with
nine local operators, separate from the Quint witness inventory. External trust
admission, actual algorithm strength, rollback-resistant storage, clocks,
recovery identity and current-at-effect integration are not proved by the
symbolic premises or synthetic files. No new requirement has full formal coverage.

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

[Lifecycle adapter](README.md#agent-lifecycle-post-rc1) · Map 1.3.10 adds 33
scenario links under `effectsRequireGroundingAndOversight`. External lifecycle
facts are assumed, with no new aggregate invariant or runtime claim.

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

Map 1.3.13 adds 21 [collective decision cases](README.md#eva-180m) under
`effectsRequireGroundingAndOversight` (430 core, 447 total). The table checks
the decision predicate. Only the 20 traces exercise the effect path.
No new aggregate invariant, runtime claim or change to the normative baseline.

## Shared rules and review

Map 1.3.14 adds [22 deterministic checks](README.md#shared-rules-and-review)
under `effectsRequireGroundingAndOversight` (452 core, 469 total).
The copy-count test covers the predicate only. No new aggregate invariant,
runtime claim or change to normative requirements.

## Knowledge use

Map 1.3.15 links [nine checks](README.md#knowledge-use) to
`effectsRequireGroundingAndOversight` (461 core, 478 total). The table covers
the predicate only. No change to aggregate membership or random steps.

## Repair evidence

Map 1.3.16 links [19 checks](README.md#repair-evidence) to
`effectsRequireGroundingAndOversight` (480 core, 497 total). Eighteen traces
exercise the effect proxy. The document test checks a response predicate.
No new aggregate invariant or random step.

Map 1.3.17 adds six [participation checks](README.md#democratic-integrity)
(486 core, 503 total). Two test evidence inputs for
`effectsRequireGroundingAndOversight`; four exercise the execution proxy.

Map 1.3.18 links [two recovery checks](README.md#scoped-recovery) to
`interventionMakesPermittedProgress` (488 core, 505 total). Attribution is
a supporting input check. The trace checks progress and scope together.

Map 1.3.19 links [12 exclusion and access cases](README.md#exclusions-and-access)
to `effectsRequireGroundingAndOversight` (500 core, 517 total). One checks
manifest inputs and eleven exercise the existing effect proxy.

Map 1.3.20 links [20 participation checks](README.md#participation) to
`effectsRequireGroundingAndOversight` (520 core, 537 total). One mode table
and nineteen proxy traces run separately from random step selection.

Map 1.3.21 links [15 CARE cases](README.md#care) to
`effectsRequireGroundingAndOversight` (535 core, 552 total). The closure
test checks supporting evidence separately from the 14 effect traces.

Map 1.3.22 links [12 paired-response cases](README.md#reciprocal-adaptation)
to `effectsRequireGroundingAndOversight` (547 core, 564 total). These explicit
traces use supplied observations and do not alter random step selection.

Map 1.3.23 links [15 recovery cases](README.md#recoverability) to
`effectsRequireGroundingAndOversight` (562 core, 579 total). Three predicate
tests and twelve effect traces run separately from random step selection.

Map 1.3.24 links [nine growth traces and six mutants](README.md#growth-review)
to `effectsRequireGroundingAndOversight` (577 core, 594 total). The explicit
proxy tests do not change random step selection.

Map 1.3.25 links [22 inquiry scenarios and 11 mutants](README.md#continuous-improvement)
to existing PAS properties and the grounded effect gate (610 core, 627 total).
They extend the test harness only. The random step and operational prefix
remain unchanged. Links describe partial evidence, not new aggregate invariants.

Map 1.3.26 links [45 cases and 32 mutants](README.md#proportionality-and-independent-control)
to `effectsRequireGroundingAndOversight` (687 core, 704 total). Ten effect
traces exercise the gate. The remaining cases test its proposed inputs.
The operational prefix and random step remain unchanged.

Map 1.3.27 links [19 continuity cases and 13 mutants](README.md#continuity-checks)
to `effectsRequireGroundingAndOversight` (719 core, 736 total). Four effect
traces exercise the proxy. The other checks cover its inputs. The operational
prefix and random step remain unchanged.
