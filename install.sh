#!/usr/bin/env bash
# Copies skills/ into ~/.claude/skills and installs the plugins in plugins.txt.
set -euo pipefail
cd "$(dirname "$0")"
dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
mkdir -p "$dest"
cp -R skills/. "$dest/"
echo "Skills copied to $dest: $(ls skills | wc -l | tr -d ' ')"
command -v claude >/dev/null || { echo "claude not on PATH; skipped plugins"; exit 0; }
grep -v '^#' plugins.txt | while read -r kind name; do
  [ -z "$kind" ] && continue
  if [ "$kind" = marketplace ]; then claude plugin marketplace add "$name" || true
  else claude plugin install "$name" || true; fi
done
