#!/usr/bin/env bash
# Usage: scripts/qa.sh projects/<slug>   Runs lint, check and snapshots. Exit non-zero on failure.
set -euo pipefail
dir="${1:?usage: qa.sh projects/<slug>}"
cd "$dir"
echo "== lint";     npx --yes hyperframes lint
echo "== check";    npx --yes hyperframes check --json | tee .qa-check.json   # pipefail: non-zero exit fails the script
echo "== snapshots"; npx --yes hyperframes snapshot
echo "Snapshots are in .hyperframes/artifacts/snapshots/. Read every PNG before rendering."
echo "Draft render:  npx hyperframes render --quality draft -o ../../output/$(basename "$PWD")/draft.mp4"
