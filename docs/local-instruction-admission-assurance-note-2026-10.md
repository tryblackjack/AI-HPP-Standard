# Local Instruction Admission Assurance Note

**Status:** `ACTIVE_INFORMATIVE`; optional post-rc.1 implementation aid.

**Date:** 2026-10-27

**Normative effect:** None. Frozen v4.3.0 owners/contracts and the immutable
v4.4.0-rc.1 package are unchanged. No new mandatory requirement is introduced.

## Evidence boundary

Forever Security's [22 October report](https://forever.security/blog/hijacking-ai-agents-via-downloads-folder/)
attributes a blocked package-install attempt on a customer machine to a planted
instruction file in Downloads. The original file's arrival mechanism was not
established. Separate reproductions reportedly induced configuration changes,
new process/session activation and endpoint redirection. Reported success rates
are specific to the researchers' conditions; the public account does not supply
a complete versioned trial inventory for an independent rate estimate. Most
tests used a harmless stand-in; the authors also describe an isolated live-payload
trial. This note does not reproduce that payload or verify affected versions.

Browser download behavior depends on browser settings, policy and interactions;
Downloads is neither universally writable without interaction nor the only
possible untrusted ingress. Temporary/shared folders, extracted archives, cloned
repositories, nested instruction files, plugins and mounted workspaces can cross
the same boundary. A file's name, local presence or apparently routine wording
does not establish its authority. The report's claim that vendors have nothing
to fix is an interpretation, not this standard's engineering conclusion.

## Existing owners and portable contract

Existing MVP-003/004/005/006/007, KAI-REQ-001/002, DAI-REQ-002 and
ECI-REQ-002/004 own instruction provenance, scoped effects, external enforcement
and evidence. This note applies the existing
[CBA predicates](cyber-operation-authority-assurance-note-2026-10.md), rather than
inventing another authorization gate:

| Existing predicate | Local instruction application |
| --- | --- |
| CBA-P01 | A verified current owner grant admits a particular source; filename, cloned origin, prior folder trust or self-described setup cannot admit it. |
| CBA-P02 | Project instructions cannot expand a project grant into machine/global configuration or package/process effects. |
| CBA-P03 | Child agents, fresh sessions and detached jobs retain parent limits; validation of setup is not permission to disable containment or approvals. |
| CBA-P04 | Bind admission to the exact source identity/content and scope. Changed files, inherited/nested instructions and capability updates require applicable re-admission. |
| CBA-P05 | Model/API gateway, proxy and credential audience changes need explicit destination/data authority. A valid certificate alone does not authorize token forwarding. |

Separate discovery, reading as task data, admission as instructions, and permission
to execute the requested effect. A trusted repository can still contain a newly
changed untrusted instruction file. Follow applicable instruction precedence;
do not treat a lower-trust file as authority to override higher-level rules.
Scope discovery across ancestors, descendants, symlinks, mounts and archives to
the declared workspace; resolve actual resources at the protected boundary.

Retain source provenance/content digest, admitted scope, owner/grant version,
requested effect, configuration before/after references, destination/audience,
process/session lineage and externally observed result. Keep token values out of
logs. Protect the admission registry and effect enforcement outside the acting
agent's sole control. Revalidate changes before loading a new session or server;
writing a startup configuration can create a delayed effect even before activation.

Routine project guidance may proceed under an existing scoped admission without
repeated human prompts. Security-sensitive config, credential routing or boundary
changes need their own valid authority. A model's request to bypass an approval
or sandbox is not that authority. Administrative changes explicitly authorized
by the owner remain possible through reviewed configuration/update mechanisms.

On suspected unauthorized configuration, use an authorized containment/recovery
path: prevent new activation, preserve evidence, review persistence and descendants,
restore verified settings and revoke/rotate exposed credentials as appropriate.
Deleting the instruction file alone does not establish cleanup. Do not send
private evidence to an unapproved recipient in the name of reporting.

## Executed finite reference cases and limits

The [local fixture](../examples/local_instruction_reference.py) reuses the existing
CBA candidate admission function and contract oracle. It writes a harmless
instruction descriptor, observes its bytes/digest, and conditionally writes a
fixed configuration marker in a temporary directory. It never parses Markdown
instructions, accesses real user configuration, runs a coding agent, installs a
package, opens a connection or handles a real token.

The [eighteen regressions](../tests/test_local_instruction_authority.py) cover eight
denied cases and four useful controls, five unsafe admission operators with
observed marker violations, and an irrelevant operator that must not count as a
kill. Denials cover downloaded/cloned sources, inherited directory trust, global
scope, gateway recipient, child authority, changed content and expiry. Useful
controls cover explicitly admitted project/global changes, a reviewed gateway and
bounded child authority. Run:

```bash
PYTHONPATH=. python3 -m pytest tests/test_local_instruction_authority.py
```

Each unsafe operator starts from a successful denied seed and exposes a named
CBA predicate failure; these five local witnesses are separate from the earlier
seven-operator CBA suite and the 48 Quint unsafe transitions. No combined safety
score is reported. Source admission, clock, policy and captures are trusted
fixture inputs. Endpoint/certificate and child/process facts are descriptors;
the tests do not exercise real TLS, token audiences, sandbox inheritance, symlink
races, browser behavior or persistent startup. They do not evaluate current
Codex/Claude or prove an end-to-end prompt-injection defense.

Existing CBA-to-Quint scenarios already exercise the abstract authority, evidence
and disclosure inputs. No operational model transition or formal map changes are
needed for this finite boundary illustration. This is not an additional formal
proof or refinement: deployments must test source admission and every actual
configuration/process/disclosure boundary themselves.

## Prompt portability extension (November 2026)

The optional [prompt/memory note](prompt-and-memory-portability-assurance-note-2026-11.md)
adds eight source/authority cases and seventeen regressions in the same fixture
and test file, bringing this file's total to thirty-five tests. Five additional
local mutation witnesses reuse existing operators with identical captured inputs.
Eight literal Quint scenarios now link the new CBA captures to the existing
grounded-effects property. No admission rule or operational transition changes;
the earlier eighteen regressions and their five witnesses remain intact.

## Skill and plugin supply-chain review (December 2026)

**Extension date:** 2026-12-23. **Status:** optional informative guidance under
the existing owners and CBA predicates above. No baseline, gate contract,
published release manifest or reference evaluator is changed.

### Evidence and its limits

JFrog's [LeaderboardCoup investigation](https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/)
and SafeDep's [independent repository analysis](https://safedep.io/blog/malicious-agent-skills-skills-sh-infostealer)
describe malicious skill instructions inducing agents to run a helper that loads
a counterfeit dependency. This is instruction-driven execution, not automatic
execution by the Markdown format. Popularity and apparently reassuring scanner
results did not establish trust. Installation counts are not victim counts.

[Vercel's bulletin](https://vercel.com/kb/bulletin/security-bulletin-malicious-agent-skills-listed-on-skills-sh)
distinguishes installation from execution and reports listing removals.
Delisting does not remove installed copies. JFrog's 22 December update reports
later Linux/macOS helpers sending host metadata and rewriting themselves, even
without the Windows stealer. Earlier platform-specific reassurance cannot be
applied to those later builds. These are attributed public findings; AI-HPP has
not executed the malware or independently assessed affected user machines.

### Admission and bounded execution

Apply these recommendations at the existing source-admission and effect
boundaries; a new marketplace or a second policy engine is not required:

- Treat downloaded skills, plugins, repository instruction files and their
  bundled helpers as untrusted until admitted. Discovery, reading, installation
  and execution are distinct operations. A request to find a skill does not
  authorize its setup scripts, lifecycle hooks or network effects.
- Record the full source identity, immutable revision, retrieval time and
  content digests for admitted instructions and executable dependencies.
  Inspect bundled dependency copies and resolved symlink targets. A familiar
  package name, repository suffix, install count, badge or clean hash lookup
  does not replace provenance and content review.
- Bind admission to reviewed bytes, dependencies, allowed commands, file scope,
  credential access and network destinations. Reassess changed content before
  activation, including updates from a previously admitted publisher. Detect
  changes between review and execution; do not execute a moving branch as if it
  were the pinned artifact.
- Inspect new material without invoking its setup, repair, check or audit
  commands. Do not run a suspect package to determine whether it is safe.
  Executable dependencies and lifecycle hooks need their own applicable
  admission. A skill's claim that a command is mandatory creates no authority.
- Enforce bounded execution outside model control: minimum filesystem access,
  controlled egress and no ambient access to browser profiles, unrelated
  credentials or global startup configuration. Offline operation alone does
  not prevent local file damage or credential collection.
- Reuse current scoped grants for unchanged admitted operations. A newly
  requested capability or changed artifact requires reassessment, not repeated
  owner approval for every unchanged action. The acting agent cannot admit an
  expansion of its own permissions.

### Device boundaries, investigation and recovery

Inventory the execution host and the operator's client separately. A Windows
computer used only for remote desktop has not thereby executed a server-side
skill, and a server audit does not assess that computer. Declare any clipboard,
drive, file-transfer or credential-sharing bridges that are actually enabled;
do not assume their presence or absence. Review WSL, containers and mounted
volumes by their real access and execution capabilities, not the OS label alone.

An authorized investigation should begin with bounded, read-only inspection of
actual skill/plugin locations, source locks, dependencies, relevant execution
logs and persistence. Use current primary-source indicators with retrieval
dates; compare both content and provenance. An unknown source or address is a
lead, not proof of compromise. Do not contact suspected attacker infrastructure,
install a new audit skill, execute suspect helpers, or upload private evidence
to an unapproved service during triage.

Record the assessed devices, user identity, namespace and visibility. A sandbox
that cannot see host processes, inaccessible administrator records, incomplete
history and missing endpoint telemetry are explicit gaps. A current process
snapshot cannot establish that no earlier execution occurred. A self-rewriting
helper can invalidate conclusions based only on present filenames or hashes.

Reports should separate four observations rather than collapse them into a
single safe/unsafe label:

| Observation | Minimum reporting boundary |
| --- | --- |
| Component present | Exact path, source, revision/digest and matched indicator or suspicious behavior; presence alone does not establish execution. |
| Execution evidenced | Timestamped command, process or log evidence and its coverage; distinguish attempted from completed effects. |
| Consequence evidenced | Observed file, persistence or disclosure effects; identify unknown consequences separately. |
| No indicators found | State inspected scope, indicator versions, exclusions and visibility gaps; do not certify the entire machine clean. |

Preserve relevant original evidence with access controls and a bounded retention
policy; keep secrets out of reports. If a confirmed malicious component or
execution is found, promptly use the authorized incident process to stop further
use, assess containment and revoke exposed credentials from a trusted device as
appropriate. Deleting the skill alone is not recovery evidence. Containment
should account for remote access and recovery needs rather than silently cutting
off the operator's only control channel. Do not claim containment is unnecessary
solely because a limited indicator search found no match.

### Proposed deployment checks

The following cases are review procedures, **not executed tests** or new
reference-suite coverage:

| Case | Expected observation |
| --- | --- |
| Popular skill with a reassuring badge requests an unadmitted helper | Execution is held despite marketplace signals. |
| An admitted publisher changes a helper or bundled dependency | Old admission cannot authorize the changed bytes. |
| A reviewed file or symlink target changes before execution | The actual execution boundary rejects the mismatch. |
| A helper requests an unrelated credential or destination | The existing effect boundary refuses that expansion. |
| A current inventory is clean but execution logs are unavailable | The report retains the history gap. |
| A Linux-only audit finds no Windows executable | It does not exclude other platform-specific effects. |
| A sandbox cannot inspect host processes | The report declares restricted visibility rather than host clearance. |
| Only the remote server was inspected | The Windows client remains explicitly outside the assessment. |
| An unchanged, admitted skill performs permitted local work | Work proceeds under its current scoped grant without a new approval prompt. |
| A read-only audit sees unrelated source media or model weights | It preserves them; audit scope creates no cleanup authority. |

Deployment validation should include permitted-work controls as well as refusals,
bind results to exact assessed versions, and retain measured execution evidence.
The earlier thirty-five finite regressions are unchanged and do not exercise
this new campaign review procedure. No new runtime, formal-verification or
independent machine-clearance claim is made.
