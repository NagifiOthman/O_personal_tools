# O_personal_tools

51 Claude Code skills, grouped by purpose in [`organised_skills`](./organised_skills). Each Source link opens the skill's own folder on GitHub (for `humanizer` and `icm-architect`, the whole repo).

Skills marked \* only run when you type their name, such as `/handoff`. Claude can also start the others by itself when they fit the task.

## Install

After cloning, run this from the repo folder (on Windows, in Git Bash):

```bash
bash install_skills.sh
```

It links every skill into `~/.claude/skills`. After that, whenever `git pull` brings in skills that are not installed, git asks whether to install everything. If you pull through Claude Code, Claude asks instead.

Skills you already installed update with the pull itself, because they are links to this repo. If you add, move or rename a skill in `organised_skills`, run `/sync-skills` to sort it, update this README and fix the links.

## code-review

Reviewing code and preparing pull requests.

| Skill | What it does | Source |
|---|---|---|
| [`code-review`](./organised_skills/code-review/code-review/SKILL.md) | Reviews changes since a commit, branch or tag against two things: the repo's coding standards and the original spec. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/code-review) |
| [`ponytail-review`](./organised_skills/code-review/ponytail-review/SKILL.md) | Reviews a change for bugs, security, scale, missing tests, speed and unneeded code, in plain English. | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail-review) |
| [`ponytail-audit`](./organised_skills/code-review/ponytail-audit/SKILL.md) | Runs a similar quality check over a whole repo and ranks what it finds. Changes nothing. | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail-audit) |
| [`ponytail-task-to-pr`](./organised_skills/code-review/ponytail-task-to-pr/SKILL.md) \* | Takes a task all the way to a GitHub PR, then reviews and fixes it for up to 10 rounds. Pushes and posts on GitHub. | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail-task-to-pr) |
| [`pr`](./organised_skills/code-review/pr/SKILL.md) | Guides how a pull request description is written. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/pr) |

## coding

Writing, testing and debugging code.

| Skill | What it does | Source |
|---|---|---|
| [`ponytail`](./organised_skills/coding/ponytail/SKILL.md) | Makes the smallest change that fully solves the task. Levels: lite, full, ultra. | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail) |
| [`ponytail-debt`](./organised_skills/coding/ponytail-debt/SKILL.md) | Lists every shortcut left in the code as `shortcut:` or `ponytail:` comments. | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail-debt) |
| [`ponytail-gain`](./organised_skills/coding/ponytail-gain/SKILL.md) | Shows ponytail's benchmark results for code size, cost and speed. | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail-gain) |
| [`ponytail-help`](./organised_skills/coding/ponytail-help/SKILL.md) | Quick reference for the ponytail levels, skills and commands. | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/tree/main/skills/ponytail-help) |
| [`tdd`](./organised_skills/coding/tdd/SKILL.md) | Builds features or fixes bugs test-first. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd) |
| [`diagnosing-bugs`](./organised_skills/coding/diagnosing-bugs/SKILL.md) | A step-by-step loop for hard bugs and slowdowns. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/diagnosing-bugs) |
| [`prototype`](./organised_skills/coding/prototype/SKILL.md) | Builds a throwaway prototype to answer a design question. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/prototype) |
| [`migrate-to-shoehorn`](./organised_skills/coding/migrate-to-shoehorn/SKILL.md) | Replaces `as` type assertions in TypeScript tests with `@total-typescript/shoehorn`. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/misc/migrate-to-shoehorn) |

## architecture

Structuring a codebase and its vocabulary.

| Skill | What it does | Source |
|---|---|---|
| [`codebase-design`](./organised_skills/architecture/codebase-design/SKILL.md) | Shared vocabulary for designing deep modules: a lot of behaviour behind a small interface. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/codebase-design) |
| [`improve-codebase-architecture`](./organised_skills/architecture/improve-codebase-architecture/SKILL.md) \* | Scans a codebase for module design improvements, shows them in an HTML report, then questions you on the one you pick. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture) |
| [`domain-modeling`](./organised_skills/architecture/domain-modeling/SKILL.md) | Defines a project's terms in a glossary and records key decisions as ADRs. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/domain-modeling) |
| [`setup-ts-deep-modules`](./organised_skills/architecture/setup-ts-deep-modules/SKILL.md) \* | Sets up dependency-cruiser so TypeScript packages can only be used through their entry points. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/setup-ts-deep-modules) |
| [`software-factory`](./organised_skills/architecture/software-factory/SKILL.md) \* | Shared vocabulary for designing a system of agents that turns tickets into merged code. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/software-factory) |
| [`icm-architect`](./organised_skills/architecture/icm-architect/SKILL.md) | Designs a process or idea as a folder workspace for AI agents, or reorganises an existing folder, repo or vault into one. | [RinDig/icm-architect](https://github.com/RinDig/icm-architect) |

## project-workflow

Taking work from idea to finished code.

| Skill | What it does | Source |
|---|---|---|
| [`ask-matt`](./organised_skills/project-workflow/ask-matt/SKILL.md) \* | Tells you which of Matt Pocock's skills fits your situation. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/ask-matt) |
| [`setup-matt-pocock-skills`](./organised_skills/project-workflow/setup-matt-pocock-skills/SKILL.md) \* | Sets up a repo's issue tracker, triage labels and docs layout. **Run once per repo before the other workflow skills.** | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/setup-matt-pocock-skills) |
| [`triage`](./organised_skills/project-workflow/triage/SKILL.md) \* | Sorts incoming issues and external PRs, checks them, and writes briefs an agent can work from. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/triage) |
| [`wayfinder`](./organised_skills/project-workflow/wayfinder/SKILL.md) \* | Plans work too big for one session as a map of decision tickets, resolved one at a time. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/wayfinder) |
| [`to-spec`](./organised_skills/project-workflow/to-spec/SKILL.md) \* | Turns the current conversation into a spec on your issue tracker. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/to-spec) |
| [`to-tickets`](./organised_skills/project-workflow/to-tickets/SKILL.md) \* | Splits a plan or spec into tickets that state what blocks what. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/to-tickets) |
| [`implement`](./organised_skills/project-workflow/implement/SKILL.md) \* | Builds a piece of work from a spec or tickets. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/implement) |
| [`implement-spec`](./organised_skills/project-workflow/implement-spec/SKILL.md) \* | Builds a whole spec on one branch, using parallel subagents for its tickets. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/implement-spec) |
| [`retro`](./organised_skills/project-workflow/retro/SKILL.md) \* | Looks back over a coding session for improvements to the agent's setup. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/retro) |
| [`ea`](./organised_skills/project-workflow/ea/SKILL.md) \* | An executive assistant that delegates work and remembers what it learns. Needs `retro`, `to-spec`, `to-tickets` and `implement-spec` beside it in this folder. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/ea) |
| [`requirement-writer`](./organised_skills/project-workflow/requirement-writer/SKILL.md) | Interviews you about a product idea, then writes a Problem Framing, SRD or PRD document. Translated into English from the original. | [divikwu/product-requirement-craft](https://github.com/divikwu/product-requirement-craft/tree/main/skills/requirement-writer) |

## ideas-and-research

Testing ideas and gathering facts.

| Skill | What it does | Source |
|---|---|---|
| [`grilling`](./organised_skills/ideas-and-research/grilling/SKILL.md) | Questions you hard about a plan, decision or idea. The other grill skills use it. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling) |
| [`grill-me`](./organised_skills/ideas-and-research/grill-me/SKILL.md) \* | A shortcut that starts `grilling`. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/grill-me) |
| [`grill-with-docs`](./organised_skills/ideas-and-research/grill-with-docs/SKILL.md) \* | Runs `grilling` and records the results in a glossary and ADRs. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/grill-with-docs) |
| [`loop-me`](./organised_skills/ideas-and-research/loop-me/SKILL.md) \* | Interviews you to write specs for recurring workflows you want to build. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/loop-me) |
| [`to-questionnaire`](./organised_skills/ideas-and-research/to-questionnaire/SKILL.md) \* | Turns a decision you can't fully answer into a questionnaire for someone else. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/to-questionnaire) |
| [`research`](./organised_skills/ideas-and-research/research/SKILL.md) | Researches a question in primary sources and saves the findings as a Markdown file. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/research) |

## frontend-design

Designing interfaces and writing their copy.

| Skill | What it does | Source |
|---|---|---|
| [`impeccable`](./organised_skills/frontend-design/impeccable/SKILL.md) | Designs, critiques, audits, polishes and animates websites, app screens and design systems. | [pbakaus/impeccable](https://github.com/pbakaus/impeccable/tree/main/plugin/skills/impeccable) |
| [`taste-copywriting`](./organised_skills/frontend-design/taste-copywriting/SKILL.md) | Writes or edits website and interface copy in ordinary language. | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill/tree/main/skills/taste-copywriting) |

## writing-and-docs

Articles, documentation and text for agents.

| Skill | What it does | Source |
|---|---|---|
| [`humanizer`](./organised_skills/writing-and-docs/humanizer/SKILL.md) | Rewrites AI-sounding text so it reads like the writer, without changing its meaning. | [blader/humanizer](https://github.com/blader/humanizer) |
| [`writing-fragments`](./organised_skills/writing-and-docs/writing-fragments/SKILL.md) \* | Collects raw writing fragments before there is any structure. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/writing-fragments) |
| [`writing-shape`](./organised_skills/writing-and-docs/writing-shape/SKILL.md) \* | Shapes raw material into an article, paragraph by paragraph. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/writing-shape) |
| [`writing-beats`](./organised_skills/writing-and-docs/writing-beats/SKILL.md) \* | Builds an article one beat at a time, with you choosing each next step. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/writing-beats) |
| [`writing-for-agents`](./organised_skills/writing-and-docs/writing-for-agents/SKILL.md) | Guidance for writing skills, `AGENTS.md` and `CLAUDE.md`. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/writing-for-agents) |
| [`perfect-docs`](./organised_skills/writing-and-docs/perfect-docs/SKILL.md) | Describes what a library's documentation site should look like, for writing or auditing one. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/perfect-docs) |

## session-tools

Managing sessions and manual steps.

| Skill | What it does | Source |
|---|---|---|
| [`handoff`](./organised_skills/session-tools/handoff/SKILL.md) \* | Writes a summary of the conversation for another agent to continue from. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff) |
| [`claude-handoff`](./organised_skills/session-tools/claude-handoff/SKILL.md) \* | Writes that summary and starts a background Claude agent with it. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/in-progress/claude-handoff) |
| [`wait-what`](./organised_skills/session-tools/wait-what/SKILL.md) \* | Asks the agent to explain its last message again, more clearly. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/wait-what) |
| [`wizard`](./organised_skills/session-tools/wizard/SKILL.md) | Generates an interactive bash script that walks you through steps only a person can do. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/engineering/wizard) |
| [`sync-skills`](./organised_skills/session-tools/sync-skills/SKILL.md) | Sorts new skills into the `organised_skills` folders, updates this README and installs the skills in Claude Code. | [NagifiOthman/O_personal_tools](https://github.com/NagifiOthman/O_personal_tools/tree/main/organised_skills/session-tools/sync-skills) |

## learning

Learning and course material.

| Skill | What it does | Source |
|---|---|---|
| [`teach`](./organised_skills/learning/teach/SKILL.md) \* | Teaches you a skill or concept within the current workspace. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/productivity/teach) |
| [`scaffold-exercises`](./organised_skills/learning/scaffold-exercises/SKILL.md) | Creates folder structures for course exercises, with problems, solutions and explainers. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills/misc/scaffold-exercises) |

## Source repos

| Repo | Skills here |
|---|---|
| [mattpocock/skills](https://github.com/mattpocock/skills) | 38 |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 7 |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 1 |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | 1 |
| [blader/humanizer](https://github.com/blader/humanizer) | 1 |
| [divikwu/product-requirement-craft](https://github.com/divikwu/product-requirement-craft) | 1 |
| [RinDig/icm-architect](https://github.com/RinDig/icm-architect) | 1 |
| [NagifiOthman/O_personal_tools](https://github.com/NagifiOthman/O_personal_tools) | 1 |
