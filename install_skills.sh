#!/usr/bin/env bash
# Links every skill in organised_skills into ~/.claude/skills (macOS/Linux).
# Safe to re-run. Anything already there that is not a link is left alone.
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
dest="$HOME/.claude/skills"
mkdir -p "$dest"
linked=0
for skill in "$root"/organised_skills/*/*/; do
  skill="${skill%/}"
  [ -f "$skill/SKILL.md" ] || continue
  link="$dest/$(basename "$skill")"
  if [ -e "$link" ] && [ ! -L "$link" ]; then
    echo "skipped (already exists): $link"
    continue
  fi
  ln -sfn "$skill" "$link"
  linked=$((linked + 1))
done
echo "Linked $linked skills into $dest"
