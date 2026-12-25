#!/bin/sh
# Run from the repository root, before any project sync or build.
set -eu

uv_version=$(uv --version)
printf '%s\n' "$uv_version"
if ! printf '%s\n' "$uv_version" | grep -Eq '^uv 0\.12\.17( \([^)]+\))?$'; then
  echo 'error: use uv 0.12.17 (try: uvx --from uv==0.12.17 just check)' >&2
  exit 1
fi

# uv can otherwise warn, ignore project settings (including quarantine) and succeed.
if ! output=$(uv lock --check --color never 2>&1); then
  printf '%s\n' "$output" >&2
  exit 1
fi
printf '%s\n' "$output"
if printf '%s\n' "$output" | grep -q '^warning:'; then
  echo 'error: uv lock --check emitted a warning' >&2
  exit 1
fi

python_version=$(uv run --locked --extra dev python --version)
printf '%s\n' "$python_version"
if ! printf '%s\n' "$python_version" | grep -Eq '^Python 3\.14\.[0-9]+$'; then
  echo 'error: verification requires Python 3.14.x' >&2
  exit 1
fi
