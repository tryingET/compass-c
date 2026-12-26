---
summary: "COMPASS-C decision-support library, CLI, portable skill, and integration tooling."
read_when:
  - "You are evaluating, installing, integrating, or changing COMPASS-C."
type: "reference"
---

# COMPASS-C

**Charter → Observe → Model → Probe → Anticipate → Select → Self-correct**

COMPASS-C is a local-first, computational refinement of the COMPASS decision framework. It
combines a Python library, JSON CLI, revisable SQLite decision records, bounded calculators,
and a portable Agent Skill for comparing alternatives under uncertainty.

COMPASS-C is advisory. A calculation, complete record, or recommendation never grants
permission to spend, deploy, send, delete, or otherwise act outside the user's authority.

## Status

[Release v0.6.0](https://github.com/tryingET/compass-c/releases/tag/v0.6.0)
is available on GitHub. [Verify and try it without installing](docs/project/installation.md#try-v060-without-installing):
one skill ZIP, one calculation, no checkout or notebook.

Version **0.6.0** connects bounded experiment planning to saved models, cold resume,
read-only observation previews, and atomic posterior updates with preserved history.
It builds on portfolios, inspectable briefs, exact sensitivity, and evidence batches.
Package versions are implementation checkpoints; **v1–v4 in the vision describe
product outcomes**, not a claim that version 0.6.0 completes every outcome.
The core is **standalone and standard-library only**. Agent Kernel and other development
systems are not required to install or use it. MCP is an optional, separately installed extra.

**Development is paused for discretionary expansion as of 2026-09-26.** Version 0.6.0
remains supported, usable, and opt-in for persistence. Maintenance continues for
correctness, security, compatibility and documentation accuracy. The
[decision](docs/decisions/2026-09-26-adr-pause-discretionary-expansion.md) records
the evidence behind the pause and the conditions that would reverse it.

Executable acceptance tests cover the library, fresh-process CLI, portable skill, and
local MCP SDK client/server path. The included 24-case skill corpus remains author-visible
development material. Bounded Pi/Codex local discovery and a model-driven Pi/MCP workflow
have now been observed. Account installation and general decision-quality improvement
remain unestablished; local tests alone cannot prove those outcomes.

This repository now [dogfoods its own decisions](evals/dogfood/2026-09-08/final-brief.json)
and retains a [small actual host evaluation](evals/observations/2026-09-08-work-mode-guidance/README.md).
The study found one additional passing case with guidance and no regressions; its
sample and grading uncertainty do not establish general improvement. See the
[vision acceptance map](docs/project/vision-validation.md) for every horizon and its evidence boundary.

A later [96-trial Pi/GLM study](evals/observations/2026-09-11-glm-native/README.md)
observed native skill acquisition and live MCP use, but did not establish reliable
quality improvement. Its historical same-model grades (20/24 versus 19/24
answer-rubric passes; p=1.0) are not accepted quality measurements: a later forensic
review (AK 9198) found equivalent answers graded inconsistently, and a separate
[jury re-adjudication](evals/dspx-jury/subscription-review.md) did not recover the
apparent gains. Failures and regressions remain visible. A missing-notebook error now states its limited scope;
model recovery assurances can still be wrong. **Do not treat this as approval for
unattended writes or retries.**

The [saved-experiment dogfood](evals/dogfood/v4-lifecycle/README.md) retains cold
handoffs, actual observed checks, failed effort gates and their corrections.
The workflow saves its model and protocol, previews an observation, and updates
the notebook once while preserving the prior and invalidating dependent reasoning.

`LICENSE` exactly matches `tryingET/pi-extensions`, including its provider rider. It is **not
standard MIT**. Review the license before distributing or installing the skill in a restricted
host.

## Components

| Path | Purpose |
|---|---|
| `src/compass_c/` | Canonical notebook, calculations, paired evaluation, CLI and optional MCP implementation |
| `skills/compass/` | Portable skill, conditional references, generated scripts, and development cases |
| `.pi/skills/compass-c-maintainer/` | Repo-local maintenance skill candidate, KES improvement intake, and development routing cases; not shipped in portable skill archives |
| `scripts/build_skill.py` | Regenerates standalone skill scripts from the canonical package |
| `scripts/build_archives.py` | Produces deterministic toolkit, skill, and skills-only plugin archives |
| `install_skill.py` | No-overwrite install and remotely verified replacement workflow |
| `integrations/mcp_server.py` | Compatibility wrapper for the installed `compass-c-mcp` stdio adapter |

## Quick start

The core, CLI, portable skill scripts and optional MCP adapter require Python 3.14 or newer.
The Markdown guidance alone needs no interpreter.

```bash
python -m pip install .

compass-c calculate bundle --parameters \
  '{"test_accuracy":0.95,"test_cost":3,"gain":100,"loss":400}'
```

Under that explicitly synthetic parity model, the pair value is `20.25`. This is conditional
arithmetic, not empirical validation.

Create and inspect a local decision record:

```bash
compass-c --db .compass/decisions.sqlite3 start \
  --objective "Choose between a pilot and a full launch" \
  --stakes high \
  --constraints '["No deployment without owner approval"]'

compass-c --db .compass/decisions.sqlite3 list
compass-c --db .compass/decisions.sqlite3 brief <decision-id>
```

Construction, calculations, and reads do not create storage. Only a validated `start` command
may initialize a new notebook.

Use `record` to retain sourced evidence, alternatives, checks, limitations, a
conditional decision, and explicit `reversal_condition` notes. `brief` groups the
current material, preserves its provenance, and separates stale conclusions.
`revise` appends corrected evidence with a reason and invalidates affected conclusions
without overwriting history. Existing schema-1 records stay readable; `migrate`
explicitly upgrades them before the first revision operation.

Find the point where a conditional choice changes:

```bash
compass-c calculate sensitivity --parameters \
  '{"actions":["pilot","delay"],"scenarios":["success","failure"],"payoffs":[[10,-10],[0,0]],"probability_start":[0,1],"probability_end":[1,0]}'
```

This synthetic model switches from delay to pilot at probability `1/2`, with a tie
at the boundary. Exact fraction coordinates preserve even very narrow intervals;
no probabilities or decision criteria are chosen for you.

Coordinate a set of decisions with shared constraints and competing preferences using
[`calculate portfolio`](skills/compass/references/portfolio.md). Compare bounded
information-gathering options and update a model from an explicit observed result using
[`calculate experiment` and `calculate update_beliefs`](skills/compass/references/experiments.md).
Both preserve supplied assumptions and provenance. Portfolio analysis retains disagreement;
experimental analysis uses the declared expected-value model without executing an experiment.

`update-evidence` previews a sourced replacement batch; adding `--apply` commits the
whole batch at the supplied revision. A stale revision or invalid member changes nothing.

See [the standalone workflow](docs/project/usage.md) for the complete record lifecycle
and [evaluation](docs/project/evaluation.md) for reporting paired host observations.

## Validation and packaging

Use Python 3.14.x, uv 0.12.17 and `just`. If your default uv differs, prefix each
`just` command with `uvx --from uv==0.12.17`, for example `uvx --from uv==0.12.17 just ci`.
The checks reject lock drift and uv configuration warnings without updating `uv.lock`.

```bash
just doctor
just check
just test
just ci
just build
```

`just ci` verifies generated-file drift, lint, tests, skill structure, template policy, and
archive reproducibility. The optional MCP test suite executes when the MCP extra is installed;
CI also runs it against an isolated built wheel. These checks do not prove improved reasoning.

The repo-local maintainer skill adopts `agent-skill-engineer` with explicit handoffs,
not a copied universal workflow. `scripts/validate_skill.py` checks both packages.
Pi project-skill discovery depends on trusting/loading this checkout; committing
files does not prove discovery, actual use, or behavioral improvement. KES signals
are reviewed improvement inputs, not permission for automatic self-modification.
See the existing [vision](docs/project/vision.md) for the standalone v1-v4 horizons
and [product posture](docs/project/product_posture.md) for current proof gaps.

## Skill installation

Preview a first local installation:

```bash
uv run --locked python install_skill.py --dry-run
```

To install from source, check out the **current public default-branch head**.
The installer verifies that commit and its skill files against GitHub. A release
tag alone will not pass this check once the branch moves:

```bash
commit=$(git rev-parse HEAD)
uv run --locked python install_skill.py \
  --repository tryingET/compass-c \
  --commit "$commit"
```

Replacing an existing installation additionally requires `--replace` and a non-empty
rights-holder permission record. The prior skill is backed up outside the discovery root.
This installs local files only; it does not modify a ChatGPT account.

See [installation and publication boundaries](docs/project/installation.md).

## Optional MCP adapter

```bash
python -m pip install '.[mcp]'
python scripts/configure_mcp.py --db "$PWD/.compass/decisions.sqlite3"
```

The command prints configuration; it does not edit host settings. Without `COMPASS_DB`
the server uses `~/.compass/decisions.sqlite3`, while the CLI and portable script use
`.compass/decisions.sqlite3` in their working directory. Give every surface in one task
the same explicit path. The installed
`compass-c-mcp` entry point uses the pinned MCP SDK 2.1.1. Local stdio round-trips
are executable acceptance tests; each vendor host still needs its own discovery
and fresh-session verification. Keep the adapter local; shared hosting is out of scope.

## Provenance

The repository was rendered from Softwareco's `tpl-project-repo` Python profile. The skill
revision applies the `tryingET/procesio-cli` `agent-skill-engineer` methodology: bounded routing,
progressive references, frozen criterion IDs, deterministic helpers, explicit failure semantics,
and honest evidence labels. The public shared conversation that supplied the design is recorded
as source provenance in `docs/project/source-provenance.md`; private reasoning traces are not
included.
