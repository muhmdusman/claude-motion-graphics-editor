#!/usr/bin/env bash
# Usage: scripts/new-project.sh <slug>
set -euo pipefail
slug="${1:?usage: new-project.sh <slug>}"
[[ "$slug" =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "slug must be lowercase letters, digits, dashes"; exit 1; }
root="$(cd "$(dirname "$0")/.." && pwd)"
[ -e "$root/projects/$slug" ] && { echo "projects/$slug already exists"; exit 1; }
mkdir -p "$root/output/$slug"
(cd "$root/projects" && npx --yes hyperframes init "$slug" --skip-skills)
echo "created projects/$slug and output/$slug"
