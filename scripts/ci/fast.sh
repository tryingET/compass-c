#!/bin/sh
set -eu

script_dir="$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)"
repo_root="$(CDPATH='' cd -- "$script_dir/../.." && pwd)"
cd "$repo_root"

"$script_dir/smoke.sh"
"$script_dir/toolchain.sh"
uv run --locked --extra dev ruff format --check .
uv run --locked --extra dev ruff check .
uv run --locked --extra dev python scripts/build_skill.py --check
uv run --locked --extra dev python scripts/validate_skill.py
uv run --locked --extra dev python scripts/build_archives.py --check-plugin
uv run --locked --isolated --extra dev python -m pytest tests/ -q
uv run --locked --isolated --extra dev --extra mcp python -m pytest tests/test_mcp_live.py -q
./scripts/check-document-policy.sh
