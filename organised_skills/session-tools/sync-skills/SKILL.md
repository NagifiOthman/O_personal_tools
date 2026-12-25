---
name: sync-skills
description: Keep the user's personal tools repo in order. Sorts skills into the organised_skills category folders, updates the repo README, and links the skills into Claude Code. Use when the user adds, moves, renames or removes a skill in that repo, asks to organise, sync or install their skills, or pulls from their personal tools repo.
---

# Sync skills

The repo holds this skill, so find it from here: run `git rev-parse --show-toplevel` in the real path of `${CLAUDE_SKILL_DIR}`. Run every command below from the repo root.

- `bash organised_skills/session-tools/sync-skills/scripts/check_skills.sh` lists everything that doesn't match. It changes nothing.
- `bash install_skills.sh` links every skill into Claude Code. `--list` only shows what is missing.

## Pull

If the current branch is already merged into `origin/main` and there is nothing uncommitted, run `git switch main` before pulling. Otherwise ask first. Then run `git pull`.

A git hook runs after `git pull` brings something in. In a terminal it asks the user itself. When you ran the pull it can't, so it prints what isn't installed.

1. If it lists skills, ask the user whether to install everything, naming the skills. Run `bash install_skills.sh` only if they say yes.
2. If it printed nothing about skills, nothing new was merged or the hook isn't set up in this clone. Run `bash install_skills.sh --list` and ask in the same way. Installing also sets up the hook.

Installed skills are links into the repo, so a pull updates those straight away, whatever the answer. Say so if a pull changed skills the user already has.

## Organise

1. Run `git status` and `git fetch`. If there are changes you didn't make, ask before touching them. Work on `main`: switch to it if needed, and pull first. The user wants everything on one branch, so don't create a branch or pull request unless they ask.
2. Run the check script.
3. Move each skill reported as "not organised yet" to `organised_skills/<category>/<skill>/`, using `git mv` if it is tracked.
   - Choose the category from the one-line descriptions in the repo's root `README.md`, and keep the structure that is there. Ask before adding, renaming or merging categories.
   - Name the folder after `name` in the skill's frontmatter. If that name is taken, ask which one to keep.
   - Read a skill from someone else before adding it, scripts included, and tell the user about anything risky. Keep its licence file. This repo is public, so ask before adding one that has no licence.
   - `AI_stacks` holds whole source projects. Copy a skill out of it only when the user asks for that skill, and leave the original there.
4. Update the repo's root `README.md`:
   - the number of skills in the first line
   - one row under the skill's category: name and link, a short plain-English description, and its source. Put `\*` after the link if the frontmatter has `disable-model-invocation: true`
   - the counts in the Source repos table
5. Run the check script again until it reports that the folder and README match.
6. Ask whether to install everything, as above. Moving or renaming a skill breaks its link until this runs, so say that if you moved one.
7. Show the user what changed. Commit on `main`, and push only if they asked for that.

Removing a skill deletes its folder, so confirm the name with the user first.
