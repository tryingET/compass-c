---
summary: "Repo-local override notes for the shared engineering-core lane used by this repo."
read_when:
  - "Aligning implementation decisions with the stack baseline for this project repo."
  - "Reconciling local workflow differences with shared lane guidance."
system4d:
  container: "Repo-local deltas on top of shared lane guidance."
  compass: "Keep project work reproducible while preserving local constraints."
  engine: "Use shared lane -> apply local override -> validate with repo scripts."
  fog: "Upstream lane guidance may evolve independently of this repo."
---

# engineering.local (project repo)

Primary lane:

- `py`
- executable upstream retrieval lives in `policy/engineering-lane.json` -> `engineering_core.command`

Default selected disciplines:

- `validation`
- `testing`
- `security-privacy`
- `documentation`
- `dependency-governance`

Executable contract surface:

- `policy/engineering-lane.json` declares the upstream lane reference, retrieval command, catalog/list commands, and selected disciplines.
- `docs/engineering.local.md` records repo-local deltas.
- Repo validation should at least verify the declared lane metadata and may smoke the declared command when available.

Repo-local emphasis:

- This file is the local override layer on top of the upstream lane contract.
- Keep workflow scripts and docs aligned with the declared lane contract.
- Prefer local deterministic wrappers before ad-hoc commands.
- Update this file when local practice intentionally diverges from the upstream lane.
- If the upstream lane ships a conditional `engineering-<lane>.ts-quality.md` addendum and this repo adopts `ts-quality`, keep repo-local rollout truth in `docs/dev/ts-quality-current-vs-target.md` and keep the detailed adoption doctrine upstream in the `ts-quality` repo.

## Python checks and exceptions (engineering-core v0.14.0)

Runtime floor: Python 3.14 for core, standalone scripts and MCP. Verify only on
3.14.x (`.python-version`) with uv 0.12.17. `scripts/ci/toolchain.sh` checks the
frontend, rejects warnings and stale locks, and checks the project interpreter.
Use that same uv for deliberate lock refreshes. The seven-day quarantine lives
only in `pyproject.toml`; a sibling `uv.toml` would shadow it.

The [maintenance decision](decisions/2026-09-26-adr-pause-discretionary-expansion.md)
limits this change to compatibility and verification. Differences from `py` and
its Justfile guidance:

- Keep the notebook on standard-library SQLite and the adapter on local stdio.
  This preserves offline, dependency-free core use; only the MCP extra needs
  Pydantic. There is no HTTP or background service to deploy or instrument.
- Keep the existing `dev` extra and its version ranges, not a second dependency
  group. The lock selects pytest 9.1.1 and Ruff 0.16.5 (not 0.16.8). Changing tool
  versions or the extra consumed by existing checkouts is a separate migration.
- Keep Ruff's `E,F,I,B,UP` set. `SIM`/`RUF` and strict `ty` 0.0.81 (including
  `just typecheck`) need separate source fixes and dependency work. Do not infer
  type coverage from `just check`. Exclude vendored ROCS and digest-bound jury
  inputs from Ruff; lint the frozen dogfood script but do not reformat it. These
  are external or historical bytes, not editable runtime sources.
- Keep direct pytest scenarios mirroring the feature files: they already exercise
  runtime behavior without a second pytest-bdd binding layer. No service or
  development server runs here. `dogfood-jury` uses `--no-sync` in the external
  DSPx checkout to avoid modifying another owner's environment.
- Keep Hatchling rather than `uv_build` to preserve the package selection and
  exclusions for local databases and caches. Build with the locked development
  backend, without isolated dependency resolution. CI clears its own output;
  local `just build` must not erase unrelated files in `dist/`. Use a clean
  checkout for distribution checks. Relative README links serve the checkout;
  v0.6.0 shipped as a [GitHub release](https://github.com/tryingET/compass-c/releases/tag/v0.6.0).
  PyPI rendering and trusted publishing are outside this workflow.
- Lane metadata is checked separately with the pinned `engineering-core doctor`,
  not fetched by offline project checks. A lock check does not establish scanner
  coverage for vendored ROCS binaries; check provenance and hashes separately
  when updating them.

Load `release-package` for wheels/archives, `local-first-data`, `data-governance`
and `domain-modeling` for notebook schemas and migrations, `service-api` for
MCP contracts, and `ai-ml` for evaluation provenance when those surfaces change.
These are task-specific, not always-on disciplines.
