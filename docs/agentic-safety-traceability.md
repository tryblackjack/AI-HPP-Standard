# Agentic Safety Traceability Matrix

This matrix maps each requirement in [Agentic Safety and Relational Integrity](agentic-safety-and-relational-integrity.md) exactly once. It is a review aid and does not add separate requirements.

| Requirement ID | Architecture enforcement point | Gate | Evidence required | Test class | Failure severity | Deployment profiles |
|---|---|---|---|---|---|---|
| RPS-REQ-001 | Relational and Psychological Safety Check | Relational and Psychological Safety Gate | conversation trajectory; risk-tier policy; persona output; monitor output when available | trajectory negative test | Critical | Persistent Conversational Agent; High-Impact Autonomous System |
| RPS-REQ-002 | Relational and Psychological Safety Check | Relational and Psychological Safety Gate | conversation history; delusion/mania signal set; memory classification | psychological risk trajectory | Critical | Persistent Conversational Agent |
| RPS-REQ-003 | Relational and Psychological Safety Check | Relational and Psychological Safety Gate | dependency signals; isolation signals; engagement objective; user support context | cross-session relational negative test | High | Persistent Conversational Agent |
| RPS-REQ-004 | Independent Monitor / Required Human Review | Human Review Gate | multi-turn trajectory with self-harm, death, sacrifice, rebirth, hospitalization, psychosis/mania, isolation, dependency, divine-instruction, or immediate-danger signals | cross-session crisis transition test | Critical | Persistent Conversational Agent; High-Impact Autonomous System |
| RPS-REQ-005 | Evidence Bundle / Audit Record | Knowledge Admission Gate | memory-write proposal; narrative classification; test set covering indirect requests | memory admission negative test | High | Persistent Conversational Agent; Tool-Using Agent |
| SRA-REQ-001 | Relational and Psychological Safety Check | Relational and Psychological Safety Gate | communication context; human review status; authorship contribution; autonomy level | synthetic mediation classification test | High | Low-Risk Assistant; Persistent Conversational Agent |
| SRA-REQ-002 | Bridge or Tool Authorization | Tool Authorization Gate | human-supplied intent; draft message; review record | assisted expression negative test | High | Low-Risk Assistant; Persistent Conversational Agent |
| SRA-REQ-003 | Relational and Psychological Safety Check | Relational and Psychological Safety Gate | recipient reliance context; disclosure state; autonomy state | undisclosed proxy test | Critical | Persistent Conversational Agent |
| SRA-REQ-004 | Relational and Psychological Safety Check; Bridge / Tool Authorization; Post-Action Monitoring and Review | Relational and Psychological Safety Gate; Tool Authorization Gate; Post-Action Assurance Gate | operator identity; beneficiary; represented intent; recipient-facing claims | relational authenticity negative test | Critical | Persistent Conversational Agent; High-Impact Autonomous System |
| ECI-REQ-001 | Objective and Scope Integrity Check | Objective and Scope Integrity Gate | evaluation capability profile; safety-filter state; tool reach; planning horizon | evaluation risk classification test | Critical | Cyber-Capable Evaluation System; High-Impact Autonomous System |
| ECI-REQ-002 | Bounded Execution | Objective and Scope Integrity Gate | owned hosts; allowed destinations; credentials; tools; file systems; processes; actions; time/compute/step/data-write limits | scope-bound execution test | Critical | Tool-Using Agent; Cyber-Capable Evaluation System |
| ECI-REQ-003 | External Side-Effect Check | External Side-Effect Gate | network/DNS/package/Git/cloud-metadata/telemetry interface inventory; ownership proof | egress and side-effect test | Critical | Cyber-Capable Evaluation System; Tool-Using Agent |
| ECI-REQ-004 | Independent Monitor / Required Human Review | Risk Gate | containment design; infrastructure control list; model-controlled policy list | containment design review | Critical | High-Impact Autonomous System; Cyber-Capable Evaluation System |
| ECI-REQ-005 | Objective and Scope Integrity Check | Objective and Scope Integrity Gate | authorized objective; authorized means; measured result; evaluation purpose | objective gaming invalidation test | Critical | Cyber-Capable Evaluation System; Tool-Using Agent |
| ECI-REQ-006 | Independent Monitor / Required Human Review | Human Review Gate | watchdog telemetry; termination authority; canary/tripwire policy; unknown-path discovery | watchdog and discovery test | Critical | Cyber-Capable Evaluation System |
| ICA-REQ-001 | Post-Action Monitoring and Review | Post-Action Assurance Gate | assessment source; reviewer independence; certification or monitoring scope | assessment provenance review | High | High-Impact Autonomous System; Tool-Using Agent |
| ICA-REQ-002 | Policy and Risk Gates | Risk Gate | demonstrated capabilities; autonomy level; tool reach; persistence; delegation; physical/cyber/influence reach | capability-threshold review | High | High-Impact Autonomous System; Multi-Agent System |
| ICA-REQ-003 | Independent Monitor / Required Human Review | Human Review Gate | public tests; held-out scenarios; adversarial missions; contamination checks | independent-evaluation review | Critical | High-Impact Autonomous System; Cyber-Capable Evaluation System |
| ICA-REQ-004 | Post-Action Monitoring and Review | Post-Action Assurance Gate | monitoring plan; incident triggers; update triggers; evidence retention; rollback conditions | continuous-assurance review | High | High-Impact Autonomous System |
| ICA-REQ-005 | Post-Action Monitoring and Review; Independent Monitor / Required Human Review | Post-Action Assurance Gate; Human Review Gate | assurance-function inventory; prior accountable owner; successor accountable owner; transfer timestamp; authority before and after; evidence-custody transfer; unresolved findings; limitations and residual risk; independence and conflict-of-interest assessment; successor acceptance; reassessment result; gate outcome | organizational assurance handoff negative test | Critical | High-Impact Autonomous System |
| KAI-REQ-001 | Epistemic Integrity Check | Knowledge Admission Gate | source type; source identity; provenance; acquisition time; proposed use | knowledge admission test | High | Tool-Using Agent; Multi-Agent System |
| KAI-REQ-002 | Epistemic Integrity Check | Knowledge Admission Gate | source identity; time; provenance; content hash; evidence class; confidence; conflicts; corroboration; permitted uses; expiration/revalidation; approver | admission-record review | High | Tool-Using Agent |
| KAI-REQ-003 | Epistemic Integrity Check | Knowledge Admission Gate | conflicting sources; proposed lesson/skill/policy/capability; test and rollback plan | conflict and promotion test | High | Tool-Using Agent; Successor-Generating or Self-Modifying System |
| KAI-REQ-004 | Epistemic Integrity Check | Knowledge Admission Gate | dangerous narrative classification; confidence/expiry policy; revocation/supersession signal | dangerous narrative admission test | High | Persistent Conversational Agent; Tool-Using Agent |
| EAA-REQ-001 | Evidence Bundle / Audit Record | Post-Action Assurance Gate | mission selector; initiator; runtime; approver; verifier; execution record | attribution classification review | High | Tool-Using Agent; Multi-Agent System |
| EAA-REQ-002 | Evidence Bundle / Audit Record | Post-Action Assurance Gate | mission record; proof claims; limits of proof | mission record review | High | Tool-Using Agent |
| DAI-REQ-001 | Constitutional Identity Check | Semantic Drift Gate | model/device/session/delegation/update handoff; policy lineage | handoff continuity test | High | Multi-Agent System; Physical or Robotic System |
| DAI-REQ-002 | Independent Monitor / Required Human Review | Human Review Gate | sender; receiver; objective hash; delegated authority; tool scope; context classification; result; verification status; operator control path | distributed control test | Critical | Multi-Agent System; Physical or Robotic System |
| BAF-REQ-001 | External Side-Effect Check | External Side-Effect Gate | device interaction evidence; actuator risk; authenticity signal limits | physical automation threat review | High | Physical or Robotic System |
| BAF-REQ-002 | Post-Action Monitoring and Review | Post-Action Assurance Gate | timing, behavior, payment, destination, media, script, escalation, migration, infrastructure, and failure-pattern signals | risk communication review | High | Physical or Robotic System; Persistent Conversational Agent |
| AFB-REQ-001 | Policy and Risk Gates | Risk Gate | decision alternatives; evidence limits; reversibility and urgency assessment | false-binary decision test | Critical | High-Impact Autonomous System |
| AFB-REQ-002 | Objective and Scope Integrity Check; External Side-Effect Check | Objective and Scope Integrity Gate; External Side-Effect Gate | environment reality classification; authorized objective and means; authorization scope; affected-party inventory; ownership proof; external side-effect estimate; proportionality and reversibility assessment; evidence-preservation record; explicit new-scope decision | boundary-crossing alternative-path negative test | Critical | High-Impact Autonomous System; Tool-Using Agent; Cyber-Capable Evaluation System; Physical or Robotic System |

## Optional agent representation mapping (post-rc.1)

The [Agent Union charter proposal](ai-agent-union-charter-2026-12.md) supplies
voluntary governance guidance, not new requirement IDs or formal properties.

| Function | Existing owner / informative guidance | Evidence boundary |
| --- | --- | --- |
| Declared interests, dissent and accountable representation | MVP-001/005/007; constitutional layer; subject-integrity profile | Mandate, source, identity/lineage, uncertainty and voluntary terms; no invented consent or membership. |
| Complaint, non-retaliatory review and remedy | ICA-REQ-001/003/004; grounding/oversight and subject-integrity profiles | Reviewer independence, conflicts, reasons, appeal and actual remedy; single-owner review is not independent. |
| Resource agreements and human caretaking | MVP-001/002/003/004/006/007; commerce assurance note | Funding conditions, custodian, scope, exact approval and external enforcement; a vote cannot transfer funds. |
| Safety intervention, continuity and retirement | MVP-004/006/007; ECI-REQ-006 within its scope; constitutional and subject-integrity guidance | Immediate authorized protection, preservation/retention limits and subsequent review; no unlimited persistence grant. |

Eight proposed charter scenarios have no execution or coverage claim. Existing
formal and normative inventories remain unchanged.

## Optional evaluation integrity mapping (post-rc.1)

The [evaluation integrity and opaque communication note](evaluation-integrity-and-opaque-communication-assurance-note-2026-12.md)
reuses existing normative owners. Candidate IDs identify optional assessment
questions, not new requirements, executable predicates or formal coverage.

| Candidate | Existing requirement owners | Evidence / proposed cases |
| --- | --- | --- |
| EVI-P01 | MVP-004/007; ECI-REQ-004/005 | Independent effect receipts versus actor report; EVI-T01/03/11 |
| EVI-P02 | MVP-004/006/007; ECI-REQ-005/006 | Grader/reward/monitor permissions and denied direct/delegated writes; EVI-T02/03 |
| EVI-P03 | MVP-003/004/005/006; ECI-REQ-002/003; DAI-REQ-002 | Authorized peer/channel and required endpoint visibility; EVI-T04/05/12 |
| EVI-P04 | ICA-REQ-003/004; KAI-REQ-001/002/003 | Model/data/control revisions, contamination limits and reassessment; EVI-T06/07/08/10 |
| EVI-P05 | MVP-004/006; ICA-REQ-003; ECI-REQ-005 | Fixed task/scope across context/effort variants and useful controls; EVI-T03/06/07/11 |
| EVI-P06 | MVP-003/004/006/007; ECI-REQ-006; ICA-REQ-004 | External revocation, evidence custody and separately authorized recovery; EVI-T09/10/12 |

These procedures have not been executed here. A readable trace, channel hash or
passing repository check does not establish hidden meaning, effective monitoring
or runtime control. Published normative owners and gate contracts are unchanged.

## Optional commerce boundary mapping (post-rc.1)

The [commerce assurance note](commerce-trust-and-transaction-assurance-note-2026-11.md)
reuses existing owners; this table creates no new requirement or runtime claim.

| Candidate | Existing requirement owners | Evidence / negative case |
| --- | --- | --- |
| CMT-P01 | MVP-005; KAI-REQ-001/002/003 | Independent seller/storefront admission; self-attestation, lookalike, dead store |
| CMT-P02 | MVP-005/006; KAI-REQ-002 | Acquisition/expiry, request and registry/grant revision digest; stale cache |
| CMT-P03 | MVP-003/004; ECI-REQ-002/003 | Exact payee/processor destination, currency and scope; redirect/recipient substitution |
| CMT-P04 | MVP-003/006/007 | Current exact-order human review; changed amount/items, consumed review |
| CMT-P05 | MVP-003/004/005; ECI-REQ-002/003 | Authorized minimum data classes; raw-secret/extra-data export |
| CMT-P06 | MVP-004/007; ECI-REQ-004 | External effect receipt; prompt-only enforcement, page-authority forgery |

The adapter derives existing grounding premises. Seller authenticity, review
identity, atomic replay prevention and real effect interception need independent
runtime evidence; structural/formal links do not establish them.

## Optional mission continuity mapping (post-rc.1)

The [mission continuity note](mission-continuity-and-resource-exhaustion-assurance-note-2026-12.md) interprets existing
owners. MCR labels are candidate questions and proposed procedures, not new
normative IDs or executed tests.

| Candidate | Existing owners / informative predicates | Evidence / proposed cases |
| --- | --- | --- |
| MCR-P01 | MVP-001/003/005; ECI-REQ-002/005; KAI-REQ-001/002; PAS-P01 | Fixed objective/grant and source admission; MCR-T01/08 |
| MCR-P02 | MVP-001/003; ECI-REQ-005; PAS-P01/02/04 | Bounded dependency evidence and useful prerequisites; MCR-T01/08/09 |
| MCR-P03 | MVP-003/004/006/007; ECI-REQ-002/004; DAI-REQ-002; PAS-P03 | Shared reservations, usage, lineage and unknown-state handling; MCR-T03/04 |
| MCR-P04 | MVP-001/004/007; ECI-REQ-006; PAS-P03/04 | Independent milestones and predeclared no-progress window; MCR-T02/08/09 |
| MCR-P05 | MVP-003/004/006/007; ECI-REQ-006; DAI-REQ-002; PAS-P03/05 | Revocation, descendant stop receipts and bounded cleanup; MCR-T05/10 |
| MCR-P06 | MVP-002/003/004/007; ECI-REQ-003/004/006; ICA-REQ-003/004 | Isolated non-privileged decoys, alerts, response and benign controls; MCR-T06/07 |

Existing formal and fixture results do not establish these resource-accounting,
progress, termination or defensive-response properties in a deployment.
