#!/usr/bin/env bash
# Links every skill in organised_skills into Claude Code's skills folder.
# Works on Windows (Git Bash), macOS and Linux. Safe to re-run: anything in the
# skills folder that did not come from this repo is left alone.
#
#   ./install_skills.sh          install everything, and ask again after each git pull
#   ./install_skills.sh --ask    ask before installing (the git hook runs this)
#   ./install_skills.sh --list   show what would change, without changing anything
set -euo pipefail

mode="${1:-install}"
case "$mode" in
  install | --ask | --list) ;;
  *) echo "Usage: $0 [--ask | --list]" >&2; exit 2 ;;
esac

root="$(cd -P "$(dirname "$0")" && pwd)"
dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
case "$(uname -s)" in MINGW* | MSYS* | CYGWIN*) windows=1; shell="in Git Bash" ;; *) windows=; shell="in a terminal" ;; esac

# Windows uses directory junctions, which need no admin rights.
make_link() { # target, link
  if [ -n "$windows" ]; then
    MSYS2_ARG_CONV_EXCL='*' cmd /c mklink /J "$(cygpath -w "$2")" "$(cygpath -w "$1")" > /dev/null
  else
    ln -s "$1" "$2"
  fi
}

# Removes only the link. Both commands refuse a real folder with files in it.
remove_link() {
  if [ -n "$windows" ]; then
    MSYS2_ARG_CONV_EXCL='*' cmd /c rmdir "$(cygpath -w "$1")"
  else
    rm "$1"
  fi
}

# Work out what needs to change.
total=0; kept=0; seen=" "; names=""
new=(); new_from=(); stale=(); notes=()
for entry in "$root"/organised_skills/*/*; do
  skill="$entry"
  # Without symlink support, git checks a symlink out as a file holding its path.
  if [ -f "$entry" ]; then
    IFS= read -r pointer < "$entry" || true
    skill="$(cd -P "$(dirname "$entry")/$pointer" 2> /dev/null && pwd)" || continue
  fi
  [ -f "$skill/SKILL.md" ] || continue
  name="${entry##*/}"; link="$dest/$name"
  case "$seen" in *" $name "*) notes+=("skipped, two skills share this name: $name"); continue ;; esac
  seen="$seen$name "; total=$((total + 1))
  if [ "$link" -ef "$skill" ]; then continue; fi
  if [ -L "$link" ]; then
    case "$(readlink "$link")" in
      "$root"/*) ;;
      *) if [ -e "$link" ]; then notes+=("skipped, links somewhere else: $link"); kept=$((kept + 1)); continue; fi ;;
    esac
  elif [ -e "$link" ]; then
    notes+=("skipped, already exists: $link"); kept=$((kept + 1)); continue
  fi
  new+=("$name"); new_from+=("$skill"); names="$names $name"
done
for link in "$dest"/*; do
  if [ ! -L "$link" ] || [ -e "$link" ]; then continue; fi
  case "$seen" in *" ${link##*/} "*) continue ;; esac
  case "$(readlink "$link")" in "$root"/*) stale+=("$link") ;; esac
done

describe() {
  if [ ${#new[@]} -gt 0 ]; then echo "Not installed in Claude Code yet (${#new[@]}):$names"; fi
  if [ ${#stale[@]} -gt 0 ]; then
    echo "Dead links to skills no longer in this repo (${#stale[@]}):"
    printf '  %s\n' "${stale[@]##*/}"
  fi
}

if [ "$mode" != install ] && [ ${#new[@]} -eq 0 ] && [ ${#stale[@]} -eq 0 ]; then
  if [ $kept -eq 0 ]; then
    echo "All $total skills from this repo are installed in Claude Code."
  else
    echo "$((total - kept)) of $total skills from this repo are installed in Claude Code. You have your own version of the other $kept."
  fi
  if [ "$mode" = --list ] && [ ${#notes[@]} -gt 0 ]; then printf '%s\n' "${notes[@]}"; fi
  exit 0
fi

if [ "$mode" = --list ]; then
  describe
  if [ ${#notes[@]} -gt 0 ]; then printf '%s\n' "${notes[@]}"; fi
  exit 0
fi

if [ "$mode" = --ask ]; then
  describe
  # Nobody can answer here when an agent or a GUI ran the pull.
  if [ -n "${CLAUDECODE:-}" ] || [ ! -t 2 ] || ! (: < /dev/tty) 2> /dev/null; then
    echo "Nothing was installed. To install everything, run $shell: bash \"$root/install_skills.sh\""
    echo "If you are an agent, ask the user whether to install everything before running that."
    exit 0
  fi
  printf 'Install everything? [y/N] '
  IFS= read -r answer < /dev/tty || answer=""
  case "$answer" in
    [Yy] | [Yy][Ee][Ss]) ;;
    *) echo "Nothing was installed. To do it later, ask Claude to install your skills, or run $shell: bash \"$root/install_skills.sh\""; exit 0 ;;
  esac
fi

mkdir -p "$dest"
i=0
while [ $i -lt ${#new[@]} ]; do
  link="$dest/${new[$i]}"
  if [ -L "$link" ]; then remove_link "$link"; fi
  make_link "${new_from[$i]}" "$link"
  i=$((i + 1))
done
if [ ${#stale[@]} -gt 0 ]; then
  for link in "${stale[@]}"; do remove_link "$link"; done
fi
echo "Installed ${#new[@]} and removed ${#stale[@]} dead links. This repo has $total skills, linked from $dest"
if [ ${#notes[@]} -gt 0 ]; then printf '%s\n' "${notes[@]}"; fi

# Git does not copy hooks when cloning, so each clone gets its own here.
if [ -e "$root/.git" ]; then
  hook="$(git -C "$root" rev-parse --git-path hooks/post-merge)"
  case "$hook" in /* | ?:*) ;; *) hook="$root/$hook" ;; esac
  if [ -e "$hook" ] && ! grep -q 'install_skills.sh' "$hook"; then
    echo "You already have a post-merge hook, so git pull will not ask about skills: $hook"
  else
    mkdir -p "$(dirname "$hook")"
    cat > "$hook" <<'HOOK'
#!/bin/sh
# Added by install_skills.sh: after a git pull, ask whether to install the skills.
root="$(git rev-parse --show-toplevel)" || exit 0
grep -q -e '--ask' "$root/install_skills.sh" 2> /dev/null || exit 0
bash "$root/install_skills.sh" --ask
exit 0
HOOK
    chmod +x "$hook"
  fi
fi
