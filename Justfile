set shell := ["bash", "-euo", "pipefail", "-c"]

default: help

help:
    @just --list

toolchain:
    @./scripts/ci/toolchain.sh

test: toolchain
    uv run --locked --isolated --extra dev python -m pytest tests/ -v --tb=short

# Real subprocess transport using the lockfile-selected SDK; no model or network host.
test-mcp: toolchain
    uv run --locked --isolated --extra dev --extra mcp python -m pytest tests/test_mcp_live.py -v --tb=short

# Linux opt-in: isolated HOME and network namespace; requires local Pi and Codex.
# Set PI_CODING_AGENT_PACKAGE to the reviewed installed Pi package directory.
dogfood-hosts: toolchain
    test -n "${PI_CODING_AGENT_PACKAGE:?Set the installed Pi package directory}"
    COMPASS_HOST_DOGFOOD=1 uv run --locked --isolated --extra dev python -m pytest tests/test_host_dogfood.py -v --tb=short

# Real generated DSPy graph, using the existing DSPx environment and an offline stub.
dogfood-jury:
    test -n "${DSPX_REPO:?Set the existing DSPx checkout path}"
    MLFLOW_ENABLE=0 PYTHONDONTWRITEBYTECODE=1 uv run --project "$DSPX_REPO" --no-sync python evals/dspx-jury/smoke.py
    MLFLOW_ENABLE=0 PYTHONDONTWRITEBYTECODE=1 uv run --project "$DSPX_REPO" --no-sync python evals/dspx-jury/smoke.py --invalid-stage juror_1_json
    MLFLOW_ENABLE=0 PYTHONDONTWRITEBYTECODE=1 uv run --project "$DSPX_REPO" --no-sync python evals/dspx-jury/smoke.py --invalid-stage adjudication_json

check: toolchain
    uv run --locked --extra dev ruff format --check .
    uv run --locked --extra dev ruff check .
    uv run --locked --extra dev python scripts/build_skill.py --check
    uv run --locked --extra dev python scripts/validate_skill.py
    uv run --locked --extra dev python scripts/build_archives.py --check-plugin

build: toolchain
    uv build --no-build-isolation
    uv run --locked --extra dev python scripts/build_archives.py --sync-plugin
    uv run --locked --extra dev python scripts/build_archives.py

lint: toolchain
    uv run --locked --extra dev ruff check .

fmt: toolchain
    uv run --locked --extra dev ruff format .
    uv run --locked --extra dev ruff check --fix .

ci:
    ./scripts/ci/full.sh

run: toolchain
    uv run --locked compass-c --help

doctor: toolchain
    @git --version
    @just --version
