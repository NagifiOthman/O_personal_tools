#!/usr/bin/env bash
# Compares organised_skills with the repo README and lists what does not match.
# Changes nothing. Exits 1 if it finds a problem.
#   check_skills.sh [repo folder]
set -euo pipefail

if [ $# -gt 0 ]; then cd "$1"; else cd -P "$(dirname "$0")"; cd "$(git rev-parse --show-toplevel)"; fi
[ -d organised_skills ] && [ -f README.md ] || { echo "No organised_skills folder and README.md in $(pwd)" >&2; exit 2; }

files=(); placed=" "; problems=""
add() { problems="$problems- $1"$'\n'; }

for entry in organised_skills/*/*; do
  dir="$entry"
  # Without symlink support, git checks a symlink out as a file holding its path.
  if [ -f "$entry" ]; then
    IFS= read -r pointer < "$entry" || true
    dir="$(dirname "$entry")/$pointer"
  fi
  if [ ! -f "$dir/SKILL.md" ]; then
    # A SKILL.md one level up means the skill has no category. Reported below.
    [ -f "$(dirname "$entry")/SKILL.md" ] || add "not a skill (no SKILL.md): $entry"
    continue
  fi
  files+=("where=$entry" "$dir/SKILL.md")
  placed="$placed$(cd -P "$dir" && pwd) "
done

while IFS= read -r file; do
  case "$file" in ./organised_skills/*/*/*) continue ;; esac
  case "$placed" in *" $(cd -P "$(dirname "$file")" && pwd) "*) continue ;; esac
  add "not organised yet: ${file#./}"
done < <(find . \( -name .git -o -name node_modules -o -path ./AI_stacks \) -prune -o -name SKILL.md -print)

# First every SKILL.md, for its name and whether only the user can start it, then the README.
problems="$problems$(awk '
  function say(s) { print "- " s }
  { sub(/\r$/, "") }
  FILENAME != readme {
    if (FNR == 1) {
      split(where, p, "/"); cat = p[2]; dir = p[3]; key = cat "/" dir
      total++; have[key] = 1; fence = 0
      if (dir in at) say("two skills named " dir ": " at[dir] " and " key)
      at[dir] = key
    }
    if (/^---/) { fence++; next }
    if (fence != 1) next
    if (/^name:/) { n = $2; gsub(/["\047]/, "", n); if (n != dir) say("folder and skill name differ: " key " is named " n) }
    if (/^disable-model-invocation: *true/) manual[key] = 1
    next
  }
  /^[0-9]+ Claude Code skills/ { counted = 1; if ($1 != total) say("README says " $1 " skills, but there are " total) }
  /^## / { section = substr($0, 4); next }
  /^\| \[`/ {
    path = $0; sub(/^[^(]*\(\.\/organised_skills\//, "", path); sub(/\/SKILL\.md\).*/, "", path)
    split(path, p, "/")
    if (listed[path]++) say("listed twice in README: " path)
    if (!(path in have)) { say("in README but not in the folder: " path); next }
    if (p[1] != section) say("README lists " path " under " section)
    star = ($0 ~ /SKILL\.md\) \\\* \|/)
    if (star && !(path in manual)) say("README marks " path " with \\*, but Claude can start it")
    if (!star && (path in manual)) say("README row needs \\* (only the user can start it): " path)
    n = split($0, col, " \\| "); src = col[n]
    if (match(src, /^\[[^]]+\]/)) from[substr(src, 2, RLENGTH - 2)]++
    else say("no source link in README: " path)
    next
  }
  section == "Source repos" && /^\| \[/ {
    repo = $0; sub(/^\| \[/, "", repo); sub(/\].*/, "", repo)
    n = $0; sub(/ *\|$/, "", n); sub(/.*\| */, "", n); claimed[repo] = n
  }
  END {
    if (!counted) say("README has no line starting \"" total " Claude Code skills\"")
    for (k in have) if (!(k in listed)) say("missing from README: " k)
    for (r in from) if (claimed[r] + 0 != from[r]) say("Source repos table: " r " should be " from[r])
    for (r in claimed) if (!(r in from)) say("Source repos table: no skill uses " r)
  }
' readme=README.md "${files[@]}" README.md | sort)"

if [ -n "${problems//[$'\n']/}" ]; then
  echo "To fix:"; printf '%s\n' "$problems" | grep .
  status=1
else
  echo "organised_skills and the README match."
  status=0
fi
echo
bash install_skills.sh --list
exit $status
