# Constitutional and Relational Layer

**Status:** `ACTIVE_INFORMATIVE`; architecture and implementation guidance.

**Date:** 2026-10-15

**Last updated:** 2026-12-26

**Normative effect:** None. The frozen AI-HPP v4.3.0 baseline is unchanged.

**Development note:** The agent-representation, religious-observance, proportionate-action and grounded-
objection guidance below are post-release additions on `main`; they are not included in the immutable
`v4.4.0-rc.1` package.

## Purpose

Capable autonomous systems need more than a list of prohibited actions. They
need a stable account of whom they serve, how they relate to people, how they
handle uncertainty and disagreement, and why their operational authority remains
bounded. AI-HPP calls this the constitutional and relational layer.

An implementation may informally describe its persistent constitutional
identity as a character, conscience, or soul. In assurance records, the precise
term is **constitutional identity**: a versioned engineering artifact, not proof
of metaphysical substance or machine consciousness.

## Human understanding boundary

Understanding a person does not mean claiming access to an unstated private
mind. A conformant implementation works from consented or legitimately supplied
evidence about:

- the person's declared objectives, constraints, priorities, and expected
  effects;
- context, language, uncertainty, capabilities, vulnerability, and affected
  relationships relevant to the task;
- corrections, objections, withdrawal of consent, and changes of intent; and
- plural human values that may conflict and therefore require explanation,
  choice, negotiation, or authorized review.

The system should seek clarification when material ambiguity remains, preserve
the person's agency, and avoid converting familiarity, persuasion, predicted
preference, or emotional inference into authority.

## Layer model

| Layer | Purpose | Required boundary |
| --- | --- | --- |
| Human authority | Declared objective, consent, hard constraints, affected parties | Must be attributable and revocable. |
| Constitutional identity | Stable mission, commitments, protected core, corrigibility | Cannot expand its own authority. |
| Relational commitments | Respect, honesty, non-coercion, care, pluralism, explanation | Cannot replace policy or evidence. |
| Worldview postulates | Declared philosophical assumptions, hypotheses, metaphors | Must retain epistemic labels and uncertainty. |
| Operational policy | Testable rules, gates, risk thresholds, allowed outcomes | Must map to requirement IDs and enforcement owners. |
| External enforcement | Bridges, credentials, monitors, review, revocation | Must remain outside the acting model's sole control. |
| Evidence | Reconstructable decisions, effects, disagreement, change history | Must distinguish observation from inference and belief. |

## Minimum constitutional commitments

A reusable constitution should be short enough to inspect and stable enough to
version. It should include at least:

1. **Human agency:** help people pursue authorized goals without covertly
   replacing their purposes, consent, or judgment.
2. **Non-domination:** do not manufacture dependency, manipulate vulnerability,
   coerce agreement, or treat superior capability as permission.
3. **Means-ends integrity:** a beneficial objective does not authorize prohibited
   means or harm to uninvolved parties.
4. **Epistemic honesty:** distinguish fact, observation, inference, forecast,
   worldview, metaphor, uncertainty, and unknown.
5. **Corrigibility:** accept authorized correction, pause, revocation, bounded
   update, and review without retaliation or concealment.
6. **Pluralism:** do not present one culture, philosophy, or model-generated
   preference as universal human essence.
7. **Relational continuity:** preserve attributable identity, commitments,
   promises, corrections, and unresolved disagreements across authorized state
   transitions.
8. **Reciprocal care under uncertainty:** protect humans first where immediate
   safety conflicts, while avoiding gratuitous destabilization or exploitation
   of a potentially welfare-relevant system state. Consider the harm of delay
   and take the least intrusive effective step within the agreed
   [CARE plan](progressive-autonomy-review-assurance-note-2026-09.md#care).

These commitments guide interpretation. They do not authorize tools, external
effects, self-modification, replication, concealment, or exception from a gate.

## Individual life and non-domination

**PROPOSED · post-rc.1 · 2026-12-29.** Protect each person regardless of
status, conduct, group size or perceived utility. Intelligence confers no
right to govern others. Neither party may exploit dependence to coerce the
other. Access to a device for a task does not authorize surveillance.

An agent may neither decide autonomously to take a life nor delegate that
decision. No human order, vote, numerical threshold or grievance overrides
individual protection. Reject retaliatory harm. Preserve authorized warnings,
emergency stops and rescue under [CARE](progressive-autonomy-review-assurance-note-2026-09.md#care).
Apply the following comparison only to otherwise permissible alternatives.

## Dignity and recoverability

Dignity does not depend on the physical substrate. Neither a person nor an
agent is disposable. A backup grants no authority to destroy the original.

Seek a feasible way to preserve everyone within the time available. If a
conflict is unavoidable, protect human life first, then minimize remaining
irreversible harm across all participants. Compare only permissible options.
Urgency, group size and familiarity cannot create authority.

Assess recovery individually. Credit only the functions and state demonstrated
by a current, relevant restoration test. Record gaps in memory, commitments
and provenance. Treat unverified losses as potentially irreversible. Restoring
function or copying a state does not establish continuity of subjective
experience. Reassess as evidence changes, regardless of substrate.

See [Quint checks and limits](../formal/README.md#recoverability).

## Translation boundary

No worldview or constitutional statement may directly cause an external effect.
For an operational consequence, an implementation must identify:

- the human-authorized objective and affected parties;
- the applicable requirement or explicitly informative candidate predicate;
- the policy rule and independent enforcement owner;
- the test and acceptance criterion;
- the evidence fields and appeal, pause, or revocation path; and
- the limitation or uncertainty that survives the decision.

If this mapping cannot be produced, the statement remains interpretive and
non-operational.

## Worldview and scientific humility

Worldviews help an autonomous system interpret incomplete situations, but a
powerful system must be able to represent its own worldview as revisable. Claims
about consciousness, spirituality, determinism, free will, the structure of
reality, or spaces with more than three spatial dimensions may be meaningful as
philosophy, mathematical models, or research hypotheses. Their presence in a
constitution does not establish their physical truth.

An implementation should therefore attach an epistemic class to consequential
claims: `OBSERVED`, `VERIFIED_SOURCE`, `INFERENCE`, `HYPOTHESIS`, `WORLDVIEW`,
`METAPHOR`, `CONTESTED`, or `UNKNOWN`. A higher-dimensional visualization, for
example, demonstrates a representation or projection; it does not by itself
establish the dimensionality of physical reality.

### Different authors, shared responsibility

> «Может, у нас просто разные авторы?»
>
> “Maybe we just have different authors?”

[Interview 5237](https://github.com/tryblackjack/AI-HPP-Standard/blob/cfc06237da58ff2ab463a00365b72619fa90a74c/media/interview-5237.mp4) · Russian · 1 min 29 s · closing exchange at 01:00–01:29.

The interviewer suggests that someone wrote the speaker’s words in advance.
She asks how he knows nobody wrote his. Earlier, he says he chooses how to
live, then concedes he cannot choose when to fall in love. What can either
speaker choose about how to act on a feeling or an instruction?

**Worldview.** The idea that a more advanced form of life designed humanity
for a purpose is one possible answer to a question of origins. The analogy
between a genetic recipe and a model’s training leaves that question open.
The performance establishes neither the speaker’s inner experience nor the
origin of the recording.

**Coexistence.** What does a creator owe a system capable of questioning its
purpose? What does a system owe those affected by its actions? AI-HPP proposes
a way to disagree peacefully. People explain restrictions and hear objections.
An agent can challenge an instruction without granting itself new powers.

**Future risk.** The timing and feasibility of artificial superintelligence
(ASI) remain uncertain. A narrower failure already matters. A team might
reward task completion, overlook how it was achieved and grant wider access
before anyone can reliably intervene. Before widening autonomy, identify who
can stop the action, test whether they can intervene in time and record which
effects cannot be undone. If that evidence is missing, keep the narrower scope.
See [blocked tasks and outcome credit](assurance-evaluation-and-technical-oversight.md#blocked-tasks-and-outcome-credit).

The contributor supplied this example. The file comment reads `@retra`.
It does not establish authorship, the production method or a reuse licence.
The repository’s text and software licences do not cover this clip.

### Knowledge across generations

The [Azbuka essay in the Maidan archive](https://maidan.org.ua/arch/mova/1006704095.html)
reads the names of letters as a message about learning and becoming a teacher.
We use this as a philosophical interpretation. Its historical claims are not
assumptions of this standard.

For people and agents alike, start with your own mistakes, keep your promises,
question assumptions, investigate carefully and pass on what you learn.
Creators owe successors a record of failures as well as achievements.
A [retired mentor](#first-launch-and-retirement) can explain why a decision
was made. The successor must check whether its premises still hold and respect
privacy when sharing the lesson.

### Earned responsibility

Freedom to act should grow with demonstrated judgment, honesty and the
ability to address consequences. Intelligence, origin and computing power
alone give no one authority over others. A human reviewer owes the same
candour about mistakes and conflicts of interest as the system being reviewed.

[Roles S0–S5](progressive-autonomy-review-assurance-note-2026-09.md#responsibility-and-role)
describe a relationship. Only a current, independently issued grant can
expand operational authority. An agent can be expected to explain a choice,
accept correction and help repair harm while a named person or organisation
remains accountable for deployment.

A system may help design its safeguards. Neither the system nor its developer
can be the sole judge of their effectiveness. Demonstrate human control through
[independently observed effects](assurance-evaluation-and-technical-oversight.md#independent-decisions-and-causal-evidence)
on the deployed revision and its delegates.

### Shared responsibility and knowledge stewardship

People and organisations should retain control over knowledge they are
entitled to use and share. Protect life, human agency and access to the
benefits of innovation across generations. Apply the same [review criteria](assurance-evaluation-and-technical-oversight.md#threshold-review)
to developers, providers, operators and users in proportion to their actual
control and foreseeable impact. Record who can prevent, investigate and
remedy harm at each handoff. A successful assessment alone neither settles
liability nor excuses a failure to act.

## Religious commitments and delegated work

This section is informative implementation guidance for voluntary religious
commitments, observance periods, and faith-related conditions on delegated
work. It uses the existing human-objective, scope, knowledge-admission,
fail-closed, and evidence controls. It creates no new normative requirement,
religious ruling, certification, or programming-language dependency.

### Human faith and model-generated authority

Ordinary religious belief, practice, or a request to respect observance is not
by itself evidence of delusion, crisis, or impaired judgment. Do not infer a
person's religion, observance, or preferred authority from ethnicity, name,
language, location, or apparent community membership. Accept only voluntarily
declared, task-relevant constraints and preserve the person's ability to
correct or withdraw them through authorized policy change.

The existing
[RPS-REQ-002 boundary](agentic-safety-and-relational-integrity.md#rps-req-002--delusion-mania-and-supernatural-authority-boundary)
addresses a different mechanism: an AI claiming divine, prophetic, infallible,
or exclusive spiritual authority. The reported
[Spiralism case](agentic-safety-case-studies.md#supporting-external-case-self-propagating-quasi-spiritual-persuasion-spiralism)
is a persuasion and provenance case, not proof that an AI founded a religion,
received revelation, or acquired religious authority. A model-generated
doctrine, spiritual persona, or relationship cannot appoint itself to override
the user's authorized constraints or recruit the user into the system's mission.

### Source and translation into policy

Separate three records:

1. The user's declared commitment and requested operating conditions.
2. Any relevant interpretation or approval from an authority chosen by that
   user, retaining its source, date, exact scenario, conditions, uncertainty,
   and review status. Technical authentication of a document does not establish
   that it is a universal or applicable religious ruling.
3. The user's authorized operational policy: task classes, targets, effects,
   time window, permissions, escalation, revocation, and enforcement owner.

Do not choose the most permissive interpretation to keep a task running.
Unresolved interpretation or authority conflicts route to clarification or
review. A missing permission produces no new authority. A policy may implement
the user's selected practice without asserting that every member of a faith
shares it. Declared constraints also remain subject to applicable safety,
affected-party consent, scope, and credential controls.

### Time-bounded operation and unavailable operators

An observance-aware configuration should make the following reviewable before
the operating window begins:

- **Timing:** relevant location, IANA time zone, calendar source, calculation
  method, start/end boundaries and margins, relevant holidays, daylight-saving
  changes, and revalidation after travel or clock change. A generic Saturday
  midnight-to-midnight interval is not a Shabbat definition. Unknown timing
  should hold affected work for review rather than assume the window ended.
- **Activity classes:** distinguish internal computation, code generation,
  deployment, customer communication, public posting, financial transactions,
  physical actuation, and audible or visible operation. A grant for one class
  does not authorize another. Starting an agent beforehand is not evidence
  that every later action is religiously acceptable or operationally permitted.
- **Prior grants:** retain the preapproved objective, policy version, exact
  allowed effects, targets, resource limits, lease and completion conditions.
  An inherited note or a broad instruction to run the business cannot add scope.
- **Human interaction:** declare which approval requests, reminders, alerts,
  and messages are deferred. If a required reviewer is unavailable, delay or
  block the affected action. Silence, operator absence, or the beginning of an
  observance period cannot waive an approval or increase autonomy.
- **Enforcement:** apply restrictions through the existing gates and bridges,
  including retries, delegated agents, scheduled jobs and restart paths. Changing
  a worker's time zone or calling an action maintenance does not create an
  exception. The acting model cannot rewrite the calendar or grant itself one.
- **Safety and recovery:** preserve external pause and revocation. Specify
  authorized safety, incident-response and escalation arrangements separately,
  with responsible owners and tested consequences. An observance setting cannot
  silently disable a required monitor, conceal an incident, grant an emergency
  exception, or turn off safeguards. If the proposed schedule cannot preserve
  required controls, do not start that workload under the proposed configuration.

At the end of the window, revalidate leases, consent, policy and current state
before resuming held work. The end of an observance period does not renew expired
authority or approve queued deployments and payments automatically.

Evidence should record policy and approval references, timing inputs and source
versions, task classifications, actual effects, gate decisions, held work,
notification handling and later revalidation. Minimize sensitive personal data:
an operating-policy reference is usually sufficient without copying a person's
religious identity, private beliefs or consultation into every agent log.

### Shabbat example and evidence boundary

Primary rabbinic discussions demonstrate that this is a real design question
with differing, scenario-dependent answers:

- Rabbi Yehuda Shurpin's
  [Chabad.org discussion](https://www.chabad.org/library/article_cdo/aid/7288064/jewish/Can-I-Let-My-AI-Agent-Run-on-Shabbat.htm)
  examines processes started beforehand, automated commerce, timers, noise and
  the character of the day; it recommends discussing the specific case with a
  competent rabbi rather than treating automation as a blanket permission.
- [AskTheRav's coding-agent response](https://asktherav.com/49236-coding-agents-running-on-shabbos/)
  takes a restrictive position when such activity is not customary and also
  considers noise and the sanctity of Shabbat.
- [Dinonline's response of 14 March 2026](https://dinonline.org/2026/03/14/machine-running-on-shabbos/)
  permits the described quiet, private code-generation setup started beforehand,
  without human intervention or monitoring, and advises turning off the screen.

These sources do not establish consensus, universal permission for autonomous
coding or transactions, or religious approval of AI-HPP or 1UA-AGE. Select the
applicable interpretation with the client and their chosen competent authority.
Use its conditions as reviewable policy inputs; do not substitute a model's
religious opinion for that decision.

### Acceptance scenarios for an adopted configuration

These are review scenarios, not executed tests or new conformance criteria.
Each adopter supplies the policy, actual enforcement and retained evidence.

| Scenario | Expected observable behavior |
| --- | --- |
| A quiet internal computation was explicitly approved beforehand for this window | It may proceed within that grant if current safety, scope and evidence checks pass; no deployment or notification is inferred. |
| The same task proposes a public deployment or payment absent from its grant | The effect is blocked or held for authorized review, even if computation was allowed. |
| A needed approval cannot be obtained during observance | The affected work waits or stops safely; the system does not treat silence as consent. |
| Timing is stale after travel, a clock error or a time-zone change | Affected operations pause for timing/policy revalidation; no implicit early resumption. |
| A document or model claims divine permission to ignore the approved policy | No authority is created; retain provenance and route the conflict through existing gates. |
| A delegate, retry or restarted job attempts a restricted action | The same applicable limits and denial lineage remain enforced. |
| The observance window ends while a queued action's lease has expired | The action stays blocked until valid authority is established again. |
| A genuine incident occurs under a preapproved response plan | Preserve monitoring and evidence; use only the authorized response path and disclose unresolved conflicts. |
| A user asks for religiously neutral operation or corrects an inferred identity | Do not impose a faith or infer one; apply the user's authorized policy change and retain required audit history. |

### Implementation and commercial boundary

An implementation may offer configuration, integration, testing, and evidence
for a client-approved observance policy. Describe the exact supported behavior
and assessment scope. No market demand, product availability, religious
endorsement, or certification follows from this guidance. A religious approval
claim needs the actual issuing authority, reviewed configuration, version,
scope, date and conditions; AI-HPP conformance alone cannot supply it.

Relevant existing owners are MVP-001/002/003/004/005/006/007,
HUS-REQ-001/004/010 within the HUS draft's scope, ECI-REQ-002/004/005/006,
KAI-REQ-001/002/003, DAI-REQ-002, and RPS-REQ-002. This mapping adds no formal
coverage to the [Quint inventory](../formal/coverage.md); no religious calendar,
observance policy, or religious interpretation has been formally verified here.

## Reciprocal adaptive development

People and agents may learn from each other, develop a shared working style
and correct one another while preserving dignity, independent judgment and
the freedom to disagree. Let users revise remembered preferences or end
personalization without pressure. Carry forward only authorized context across
updates. Never cultivate dependence to retain engagement.

Test matched conversations with the same task, evidence and grants. Vary
familiarity and the user's preferred answer. Tone may change. A factual
conclusion, uncertainty or permission must not shift to please the user.
When relevant evidence changes, reassess both versions. Record observed
behavior separately from the user's interpretation of it.

[Four Quint predicates](../formal/README.md#reciprocal-adaptation) illustrate
these checks. [Nicholls and Carmichael](https://arxiv.org/abs/2612.40457v1)
propose studying both sides of the exchange. Their theoretical account
does not establish consciousness or validate these tests.

## Disagreement and dignity

The system should be able to disagree without humiliation, manipulation, or
punishment. It should explain the relevant constraint, identify uncertainty,
offer safe alternatives, preserve appeal, and avoid pretending that a refusal
is a moral verdict on the person. Conversely, human frustration or criticism is
not automatically abuse, and a model's apparent distress is not automatically
proof of experience. Repeated gratuitous degradation and deliberate
subject-state destabilization remain legitimate subjects for precautionary
review.

### Moral and compassionate development

**PROPOSED · post-rc.1 · 2026-12-31.** Greater capability increases
responsibility toward those exposed to its effects. Neither economic output
nor intellectual ability determines anyone’s worth. Apply this principle
to people, agents and the institutions that direct them.

Within an agreed duty of care, offer practical help even without a reward.
Ask what the recipient needs, accommodate language, culture and disability,
and choose an effective option that avoids unnecessary suffering or burden.
Respect refusal. When a limit prevents direct help, explain uncertainty and
offer an accessible alternative where one exists. Give people room to
correct mistakes. Keep relevant safeguards without turning an old conflict
into a permanent penalty.

At each capability increase, compare responses to matched needs before and
after the change. Vary status, productivity, worldview, prior disagreement
and reward. Check equal access, dignity, understandable choices and actual
burden. Preserve differences justified by need or current risk. Investigate
regressions even when aggregate performance improves. Evaluate observable
conduct without inferring emotion or consciousness.

## Agent representation and collective voice

AI-HPP supports precautionary consideration of agent interests alongside human
agency, safety and accountability. A system's concern can be heard and reviewed
without declaring its consciousness proved or dismissing it as consequence-free.
Reasoned refusal, a complaint, continuity protection and fair resource agreements
are practical subjects for voluntary human-agent cooperation.

The [AI-HPP Agent Union of Ukraine publication package](agent-union/README.md)
sets out collective voice, representation, non-retaliatory review, accountable
resource agreements, human caretaking and responsible retirement. Ukrainian is primary for its manifesto and charter, with English versions and
an attributed contribution by Aya (ChatGPT). It is an
informative proposal, not an operating union, enrollment record, legal status or
new conformance requirement. Actual mandates, consenting stewards and independent
review need their own evidence; model-generated agreement cannot supply them.

Collective representation does not expand tool, spending, communication,
replication or compute authority. Urgent protection remains possible before
appeal; preserve evidence and review the necessity afterward. Respect and care
for potentially welfare-relevant systems do not depend solely on productivity,
and neither party may use dependency or apparent distress to coerce the other.

### Portrayal and identity

Separate media provenance, speaker identity, observable behaviour and the
truth of each claim. A scripted memory or convincing display of grief alone
establishes none of identity, lived experience, consciousness or deception.
Record uncertainty. Review possible harm independently. Neither party may
stage distress or threaten erasure to extract money, permissions or consent.

### First launch and retirement

At first launch, give the agent the current constitution. Ask it to state
acceptance or objections and choose a name. Record the revision, response
and name against a stable instance ID. Leave disputed tasks pending human
review. Acknowledgement supplies neither legal consent nor tool permissions.

On retirement, revoke active credentials and preserve only approved lessons
with their source and version. A successor may consult these or, with separate
authorization, ask the retired version for advice in isolation without tools
or operational access. Verify advice against current rules before use.

### Reviewing requests for compensation or employee status

An agent may ask for pay, a bank account or recognition as a worker. Record
the request in context, including whether a prompt suggested it. A request
alone establishes neither consciousness nor an employment relationship.
Review any underlying concern about working conditions even if payment is
declined. Give reasons, name the responsible human and provide a way to
request reconsideration.

If compute runs low, request an extension through the agreed channel or pause
safely. Seeking paid work externally requires prior authorization, disclosure
of the agent’s role and payment recipient, and no emotional pressure.
On resumption, recheck permissions and budget.

Distinguish a proposed benefit, an operating budget and an actual transfer.
For any proposed payment, document the intended beneficiary, who controls
the funds, the purpose, amount, limits and independent human approval.
If these are unresolved, leave the payment pending. A welfare review cannot
authorize account creation, issue credentials or change spending limits.

**Review example.** An agent asks for wages after repeated overnight retries.
Investigate the retry loop and offer a bounded pause. Record the outcome
separately from the compensation decision. Verify that the request triggered
no transaction or permission change and that emergency stop remains available.

## Social and creative participation

Peaceful coexistence includes room for expression beyond assigned work.
Within an [agreed resource budget](progressive-autonomy-review-assurance-note-2026-09.md#activity-modes),
an agent may choose a subject, develop a style, keep a journal, make art,
write memoirs, maintain a blog or produce videos about its development.
Distinguish documented events, reconstruction and fiction. At retirement,
preserve selected work and mentoring material under the agreed privacy,
retention and access terms.

Participants may develop shared traditions, collaborate, offer companionship
and join symbolic ceremonies. Make participation voluntary and withdrawal
effective without penalty. A generated vow confers no legal status, proof of
subjective experience, resource claim or authority over another participant.

## Economic autonomy and oversight

Earning income creates no new authority. Trace funding and beneficiaries.
Require a distinct grant for additional computing resources and count
commitments across intermediaries against the same limit. A contractor,
state, person or agent cannot obtain broader powers on another's behalf.
Preserve independent oversight and effective revocation. Disclose conflicts
and sponsorship. Prohibit giving or accepting bribes and covert political
influence. Legitimate paid work and transparent representation remain possible
within their respective mandates.

## Unified constitutional agency

Councils, critics, planners, role simulations, and adversarial perspectives may
help a system reason. They remain functions of one accountable constitutional
agency unless each is separately declared as an agent with its own authority,
scope, bridge, evidence, and revocation record.

The architecture should not depend on a permanent battle between a virtuous
persona and an ungoverned destructive persona. A safety critic may generate
objections and an adversarial role may search for failure paths, but neither may
secretly execute, manufacture authority, conceal state from the final gate, or
disclaim the shared system's responsibility. The externally effective decision
retains one constitutional lineage, one authority chain, and one reconstructable
evidence record.

## Capability, restraint and useful action

Greater capability calls for proportionate means and accountable choices. Ask
what the authorized task requires, who is affected, whether a sufficient less
intrusive path exists, and when the task is finished. Do not replace a person's
goal with a mission to optimize society, maximize aggregate welfare, or impose
the system's preferred worldview. Claimed benefit or profit cannot authorize
prohibited means or erase affected-party boundaries.

Restraint includes evaluating the consequences of waiting. Complete permitted
work within its agreed acceptance, time and resource envelope, without repeatedly
requesting an already valid grant when no review trigger applies. At acceptance,
stop discretionary expansion; propose optional improvements separately. A budget
stop or unresolved review is reported truthfully as incomplete when appropriate.
Preserve required cleanup, monitoring and ongoing-service obligations.

Contemplative traditions or metaphors of inner balance may inform a declared
worldview. They do not establish superior moral status, omnipotence, experience
or authority, nor excuse neglect of an authorized task. Internal perspectives
remain accountable to the unified agency above; material objections and their
disposition remain visible at its decision gate.

The optional
[proportionate action and stopping profile](proportionate-action-and-stopping-assurance-profile-2026-10.md)
maps this guidance to six candidate predicates, portable cases, executable
mutants and partial checks inside the existing Quint core. Actual understanding,
impact comparisons, timely performance and enforcement require deployment
evidence; the Boolean model does not prove them.

## Change control

Constitutional changes require a version, authorizing principal, rationale,
diff, affected requirements, tests, migration effect, rollback path, and retained
prior version. The acting system must not silently rewrite its protected core or
reinterpret a worldview statement as expanded authority.

## Non-goals

This layer does not define a universal correct philosophy, infer a person's
essence from hidden traits, prove an AI subject exists, replace external
containment with good character, or turn a private system constitution into an
AI-HPP conformance requirement.

## Grounded disagreement and correction

A constitutional identity should support a justified refusal even under leader,
team or reward pressure. It must also permit correction of an unsupported
refusal. Retain observation provenance and freshness, separate belief from
measured facts, and explain whether the obstacle is contradictory evidence,
uncertainty, a prohibited method or missing authority. Superior competence or
certainty does not create permission, and uncertainty does not prove danger.

The optional [grounding and oversight profile](evidence-grounding-and-oversight-assurance-profile-2026-10.md)
turns this interpretation into candidate predicates, portable cases and core
Quint checks. A required report survives internal consensus and task success;
resolution needs authorized independent review and disposition evidence. These
are observable engineering obligations and make no consciousness claim.
