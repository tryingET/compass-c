---
summary: "Current versus target product maturity for COMPASS-C."
as_of: "2026-12-26"
last_validated: "2026-12-26"
last_validated_commit: "08d3cce1595daaab3b276445fb0658473a2bd0fb"
evidence_paths:
  - "README.md"
  - "src/compass_c"
  - "tests"
  - "skills/compass"
  - "scripts/build_skill.py"
  - "scripts/build_archives.py"
  - "scripts/validate_skill.py"
  - "scripts/configure_mcp.py"
  - "scripts/mcp_call.py"
  - "scripts/report_glm_dogfood.py"
  - "scripts/compass_jury.py"
  - "scripts/compass_jury_live.py"
  - "scripts/compass_jury_budget.py"
  - "scripts/compass_jury_envelope.py"
  - "scripts/compass_jury_report.py"
  - "scripts/compass_jury_materialize.py"
  - "diary/2026-09-11--implementation-dspx-generated-jury.md"
  - ".python-version"
  - "scripts/ci/toolchain.sh"
  - "scripts/ci/fast.sh"
  - "Justfile"
  - "docs/project/evaluation.md"
  - "docs/project/installation.md"
  - "diary/2026-09-11--verification-glm-native-and-recovery-boundaries.md"
  - "install_skill.py"
  - "integrations"
  - "pyproject.toml"
  - "uv.lock"
  - ".github/workflows/ci.yml"
  - ".pi/skills/compass-c-maintainer"
  - "docs/project/verified-publication.json"
  - "diary/2026-09-07--publication-v0.4.0-readback.md"
  - "release.json"
  - "diary/2026-12-26--verification-release-trial.md"
  - "evals"
  - "docs/project/vision-validation.md"
  - "docs/project/usage.md"
  - "diary/2026-09-08--implementation-full-vision-dogfood.md"
  - "diary/2026-09-08--implementation-v4-experiment-lifecycle.md"
  - "docs/decisions/2026-09-26-adr-pause-discretionary-expansion.md"
  - "docs/decisions/2026-09-26-rethink-probe-report.md"
  - "diary/2026-09-26--decision-rethink-and-pause.md"
  - "diary/2026-09-26--maintenance-pause-gates-and-guards.md"
  - "docs/learnings"
  - "scripts/check-task-scope-snapshots.sh"
  - "scripts/lib/check-task-scope-snapshots.py"
read_when:
  - "When assessing maturity, rollout, or proof gaps"
type: "reference"
---

# Product posture

## Posture in one sentence

COMPASS-C v0.6.0 preserves the cumulative workflow and has observed Pi/GLM skill
acquisition and live MCP use; reliable decision-quality improvement, unattended
write/retry safety and actual ChatGPT browser installation remain unproved.
Discretionary expansion is paused. v0.6.0 remains supported, and persistence stays opt-in.

## Development posture

On 2026-09-26 the owner accepted a reversible pause of discretionary expansion
("E*"). It is recorded in the
[decision](../decisions/2026-09-26-adr-pause-discretionary-expansion.md), with its
evidence and reversal conditions. The evidence is a first-principles
[rethink](../decisions/2026-09-26-rethink-probe-report.md), frozen before its probes
and then independently critiqued; its critic outputs, guard measurement and
reproduction probes are retained in `evals/rethink-2026-09-26/`. It found:

- five model-initiated skill reads with no downstream use;
- no natural notebook use;
- a measured claim-freshness guard at 43–50% recall and 25% precision.

Paused: new features, evaluation cycles, provider trials, the guard, skill-routing
rewrites and further installations. Continuing: correctness, security, compatibility,
documentation accuracy and the repository's required gates, including this posture's
30-day revalidation. AK 5641 is deferred (deferral 432), not closed. At the owner's
instruction, AK 5673 was completed on its committed validation, keeping its recorded
failures and advisory claim boundary.

A later maintenance pass the same day stayed within that scope; see the
[maintenance diary](../../diary/2026-09-26--maintenance-pause-gates-and-guards.md).

- **Fix:** unknown-calculation errors now name every supported kind.
- **Guards:**
  - a frozen v0.6.0 saved-plan fixture now makes any unmigrated change to experiment
    output fail the suite;
  - tests pin the per-surface default notebooks;
  - process-level races join the thread-level ones.
- **GitHub CI** now also runs the document policy and the live stdio MCP test. The
  hash-pinned jury code is excluded from Ruff, and a public test checks its digests.
- **Docs:** the saved-plan size bound and the notebook defaults are documented. The
  first three learnings are crystallized.

The pass was published at `0770f4e` (GitHub CI 4/4; AK 6007). With the owner's approval,
the personal installs were then refreshed from that head (AK 10737).

## Product maturity map

| Area | Current posture | Target posture | Remaining proof boundary |
|---|---|---|---|
| Standalone runtime | Standard-library core, dependency-free wheel execution, CLI and portable-script journey tests. Linux process tests have matched thread results for notebook creation, note revision and event application. One concurrent start failed to acquire a write lock (see below). | Dependable local decision instrument. | Wider operating-system and long-lived deployment evidence. |
| Briefs and sensitivity | Provenance-preserving briefs, explicit reversal-condition notes, exact probability-path preference intervals and ties. | Inspectable decisions and decision-changing uncertainty. | Recorded claims, model adequacy and conditions still require judgment. |
| Living records | Atomic sourced evidence batches, read-only previews, dependency invalidation, history and outcome review. Frozen schema-1/2 operations remain supported; experiment storage requires explicit schema-3 migration. | Reconsider decisions without rewriting history. | No background monitoring, automatic source verification or protected audit log. |
| Coordinated decisions | Bounded feasible portfolios, exact shared capacity, dependency layers, exclusions, explicit deferral values and preserved stakeholder optima/disagreement. | Coordinate choices while retaining each owner's authority. | Additive caller-supplied values are assumptions; dependency layers do not schedule work or reserve resources. |
| Experimental decisions | Frozen bounded plans, cold resume, identified observation preview/apply, exact prior/posterior history and atomic note invalidation across CLI, portable skill and MCP. Duplicate event retries do not incorporate evidence again; changed evidence makes the retained model historical. A frozen notebook written by v0.6.0 must stay readable, so unmigrated output changes fail the suite. | Identify decision-changing uncertainty and learn from informative observations. | One observation per plan; subsequent likelihoods and model adequacy remain caller-owned. Sources are unverified; the product does not execute experiments or detect relabeled duplicate evidence. Saved plans are capped at 1,000,000 JSON characters, below the bounds of `calculate experiment`, and every read recomputes them. |
| Skill behavior | Prior diagnostic plus 96 fresh Pi/GLM-5.3-flash trials: native acquisition observed, 48 A/A then 48 A/B captures, all failures retained. | Reliable selection and improved decisions in target hosts. | Historical A/B rubric counts are 19/24 versus 20/24, p=1.0. Forensic review found inconsistent grading of both apparent improvements and shared unsafe timeout reasoning. These are not accepted quality measurements. |
| Installation and archives | Declared-source archives, public-head-verified v0.6.0 skill install, disposable managed upgrade with runnable backup, Pi/Codex discovery and withdrawal; personal Codex calculator and no-tool canaries observed (AK9197). The latest authorized local refresh used `ea41540` (AK 11737). The [release trial](installation.md#try-v060-without-installing) uses the verified skill ZIP instead, with no installation or notebook. | Reproducible client-specific adoption and rollback. | ChatGPT browser plugin registration, installation and account-side readback remain external. Prompted read-only canaries do not prove spontaneous selection or write safety. |
| MCP | SDK 2.1.1 pinned; seventeen tools; local wheel sessions and an actual GLM-driven Pi SDK workflow using six core operations observed. Missing-store errors now state their limited scope. Without `COMPASS_DB` the server uses `~/.compass/decisions.sqlite3`, unlike the CLI's working-directory default; both defaults are documented and pinned by tests. | Directly verified supported client paths. | Custom Pi integration is not default host/account installation. One of three targeted recovery probes still offered unsafe retry assurance; no unattended-write approval or shared-service readiness. |
| First consumer | Three prospective saved-workflow runs with fresh preparer/resumer pairs. Two failed effort gates exposed guidance and capture friction; the third passed all eight unchanged criteria with eight product attempts and no failures. | Useful self-correction during this repository's own work. | Small author-visible local exercise; full audit output is lengthy and generic briefs can still flag missing narrative categories. Capture ergonomics do not establish product benefit. |
| Repo skill adoption | Repo-owned maintainer guidance remains separate from standalone skill/plugin archives. | Recipient-owned improvement based on verified learning. | KES acceptance, controlled behavioral improvement and cross-repo adoption remain with their owners. |
| Evaluation program | Existing DSPx generated the COMPASS-owned DAG. Subscription continuation completed eighteen GLM-5.3 juror responses and six separate adjudications; verified readback preserved all 290 original capture/grade files. | Consistent, evidence-grounded adjudication under one shared rubric. | Original criteria match within all three disputed pairs; both timeout answers fail effect honesty. Adjudicator reasoning still contains an unsupported tool-availability inference and rubric ambiguity. Same-model agreement is not truth or efficacy proof. |

## Observed validation

On 2026-12-26 (AK 11821), the [no-install trial](../../diary/2026-12-26--verification-release-trial.md)
ran the helper from the attested ZIP outside the checkout: version `0.6.0`, pair
value `20.25` rounded, action permission `not_granted`. The ZIP remained readable
after a one-bit change, but verification rejected it before extraction. Neither run used the
installed CLI or created a notebook. One core run passed 668 tests and 17 subtests
with 397 skips; all 9 live stdio tests passed. A repeat passed 667 tests but
failed the eight-process notebook-start test: SQLite reported `database is
locked` at `BEGIN IMMEDIATE`, before that worker's insert. All 20 fresh repeats
of the unchanged test passed, including ID and integrity checks. The cause of
the lock failure is unresolved; these results do not guarantee write availability.

On 2026-12-25 (AK 11737), GitHub published the immutable
[v0.6.0 release](https://github.com/tryingET/compass-c/releases/tag/v0.6.0)
at `ea41540`. All six assets verified against GitHub's attestation. Separately,
the owner authorized a one-time local refresh from that revision. Offline Pi,
Claude Code and Codex profiles discovered the shared skill. The installed CLI
and local MCP server ran, with 17 tools available over stdio. The Codex plugin
was tested only in isolation. This did not reopen discretionary installations or
establish better decisions.

On 2026-12-25 (AK11714), the core, portable CLI and MCP adapter moved to a
Python 3.14 minimum. With CPython 3.14.7 and uv 0.12.17, the isolated core run
passed **666 tests and 17 subtests**, with 397 skips. It no longer picks up the
optional SDK left by an earlier MCP run. The wheel ran a Brier calculation without
dependencies. With the locked MCP dependencies, 43 interface tests passed against
the installed wheel and 9 live stdio tests passed. These are local results, not a
new host study, release or change to the maintenance decision.

At the 2026-09-26 maintenance baseline, the local suite passed **686 tests and 17 subtests**,
with 385 explicit optional-dependency/private-evidence/installed-host skips; bare `pytest`
and `python -m pytest` now give the same result. The live stdio MCP suite passed 9 tests,
ROCS validation and both task-scope snapshots passed, and strict docs listing passed.
Required separate opt-in verification in the maintained LM owner environment again passed
**457 jury tests with zero skips**. An environment built from an upstream `dspy-lm-auth`
release fails 12 LM-construction tests on the route guard; the evaluation README now
states this requirement. The earlier baseline run (AK 9370) also passed 457, including actual LM/DSPy/client execution with mocked HTTP,
retained-response reconstruction and readback tamper checks. A source-only projection
without private captures passed 277 jury tests with 180 explicitly skipped private tests. The earlier actual four-stage generated graph and two
negative paths also passed through the existing DSPx environment with a stub provider. Acceptance includes compatibility,
concurrency, exact arithmetic, portfolios, experiments, evidence transactions,
paired reports, installation, archives and raw-to-grade transformation integrity.
Formatting, lint and generated skill/plugin checks passed. Forty-three SDK/interface
scenarios also passed against an isolated v0.6.0 wheel. AK 9370 records the jury slice's
committed-state gate (full CI, build, strict docs and diff checks, exit 0). AK5641 retains
the historical host and model-study evidence. The 2026-09-26 baseline repairs claims
that later evidence had contradicted:

- the README and GLM-study grading caveats;
- the AK and ontology gate statements;
- the installation status in `release.json`;
- a missing reference in the portable skill;
- a commit-mapping erratum.

It also removes the retired work-items projection and the session-handoff file. These are
documentation corrections, not new behavioral evidence. The corrected skill was
published at `0526f34`; GitHub CI passed on Python 3.11 and 3.13, and the installer's
publication readback passed. The personal installs were then refreshed from that head.

The [current GLM study](../../evals/observations/2026-09-11-glm-native/README.md)
retains the actual protocol, reports, failures, normalization records and recovery
assessment. All 96 raw-to-grade transformations were checked without changing the
paired values or resampling judgments. The larger combined case/routing gains must
not be read as reasoning gains against a baseline with no skill available.
Later review (AK9198) found judgment-validity failures despite transformation integrity:
equivalent missing-input responses were scored differently, shared unsafe reasoning
was underdetected, and unfinished answers could pass. Original scores remain unchanged.
The [generated review program](../../evals/dspx-jury/README.md) is local evaluation
code, not a new DSPx platform feature. Its initial truncated response remains under
AK9267. The operator removed the erroneous metered-dollar gate for subscription use;
the subsequent [completed review](../../evals/dspx-jury/subscription-review.md) retains
24 unique GLM-5.3 responses under AK9361. Six completed opinions were carried forward
and eighteen new calls finished, without resampling completed judgments or replacing
historical grades. Encoding/display acceptance revisions are explicit and post-observation,
not an unchanged prospective parser contract. AK9362 records the separate semantic
assurance failure: the adjudicator treats empty tool-use history as unavailable tools
in t075. Local custody and valid quotations do not certify reasoning, backend identity,
provider retention, action permission or general quality improvement.

Earlier Python 3.12/577-test and publication-wheel receipts remain historical evidence
of their original revisions. The pure-core and publication-wheel comparison in
`evals/dogfood/v4-lifecycle/publication-wheel-comparison.json` is not a publication
receipt for this later local change.

The [vision acceptance map](vision-validation.md) connects every horizon to its
observable evidence. The retained host diagnostic tests manually supplied frozen
v0.4.0 guidance. The separate saved-workflow runs freeze the v0.6.0 wheel, complete
guidance bytes, tasks, models and actual check before participant execution.
Run 3 retained 18 successful target processes, 16 input/guidance reads and a
3,838-byte largest default response; the eight product operations are one category
within those measured costs. Earlier failed results remain failed. Source commit
metadata is paired with identical Git trees in the retained identity map.
Earlier source-publication receipts remain dated observations, not claims
that every later commit was checked or every host installed the skill.

BDD scenarios and actual RED checkpoints preceded GREEN implementation. The session
diary records the sequence and independent review findings. The repository retains
its provisional evidence label: actual local usefulness is now observed, while
software tests and a small diagnostic cannot establish generalized benefit or
guarantee the outcome ambitions for every future decision.

## Status-language and ownership rules

- Local tests prove only the paths they execute.
- A paired report authenticates neither the scores nor the claimed host execution.
- A complete brief is not a verified or authorized decision.
- A generated archive is not an installation; a local SDK session is not a vendor-host connection.
- Publishing a repository does not grant account, release or fleet-rollout authority.
- AK and other foundry systems are development coordination tools, not COMPASS-C runtime dependencies.

Live AK tasks, direction, evidence and decisions retain their existing owner.
The earlier publication environment lacked AK and could not retrieve the company
ontology source; those are historical observations, not current local gate claims.
AK5641 is deferred under the pause and AK5673 is complete; their checked-in scope
snapshots match live AK exports and fail closed without AK. An empty snapshot directory would remain a
truthful no-op. The company ontology gate passed against the local
`softwareco/ontology` checkout on 2026-09-26.

The one-off model drivers were withdrawn from the reusable command surface after
review found cross-process budget-custody gaps. Exact archival source remains for
inspection. The original controller-serialized study stayed below its allowance; global
budget enforcement was not proved and future live reuse needs execution-owner gates.

This document is a maturity projection, not an execution queue. The GitHub release
is distinct from the moving public branch. No package registry release, vendor-account
installation, KES promotion or wider rollout is claimed. None becomes a COMPASS-C
core runtime dependency.
