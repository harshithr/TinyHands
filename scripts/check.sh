#!/usr/bin/env bash
# The local stand-in for CI (GitHub Actions minutes ran out, 8 Dec 2026).
# Run before merging any PR into dev; paste the last lines into the PR.
set -euo pipefail
cd "$(dirname "$0")/.."
uv run -q pytest -q
echo "CHECK PASSED at $(git rev-parse --short HEAD)"
