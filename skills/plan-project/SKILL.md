---
name: plan-project
description: Start a project spec-first, with a full interview that produces docs/PRD.md, ARCHITECTURE.md, CODING_STANDARDS.md, AGENTS.md, a spec per feature, and an implementation ROADMAP before any code. Use when the user wants to start or plan a new application, says "setup projek dari awal", "buat PRD dan roadmap", "mulai aplikasi baru", or wants to finish an interrupted project interview. Not for a single feature in an existing project.
argument-hint: "What do you want to build?"
---

Interview the user about the application, then turn the answers into documents an agent can build from. Write no application code and install nothing: this skill ends at the documents.

## Before asking

- Read `../discuss/SKILL.md`, relative to this skill's folder. Its sections "Ask through popups", "Read the answers", and "Without the popup tool" govern every question here. Its closing section does not apply.
- Read whatever exists already: briefs, mockups, code, docs. Treat stated facts as answered.
- If some of the documents below exist, this may be an interrupted interview. Continue from the first incomplete stage. Never overwrite a document this interview did not write without approval.

## Interview in stages

Take the stages in order, with as many popup rounds as each needs. Recommend concrete answers suited to this product, since the user may not have thought about a topic yet. Scale the depth to the project: a personal tool needs no compliance questions.

| Stage | Settle | Then write |
| --- | --- | --- |
| 1. Product | problem, users and roles, goal, how success is judged, document language, constraints such as deadline or budget | nothing yet |
| 2. Features | feature list, what is in the first release, what is out of scope, main flows | `docs/PRD.md` |
| 3. Technical | platform, stack, data model, auth, integrations, hosting, security and privacy needs | `docs/ARCHITECTURE.md` |
| 4. Working rules | code style, testing level, branch, commit and PR conventions, review and merge rules | `docs/CODING_STANDARDS.md`, `AGENTS.md` |
| 5. Feature details | for every feature: behavior, rules, edge cases, permissions, empty and error states | `docs/specs/<feature>.md`, one per feature |
| 6. Roadmap | phases, order, and where tasks live: GitHub Issues or a checklist in the roadmap | `docs/ROADMAP.md` |

Write each stage's documents as soon as the stage is settled, so an interrupted session loses nothing. After each stage, tell the user in two or three lines what was settled and which stage comes next.

If a later answer contradicts an earlier document, update that document too.

## What the documents contain

Everything comes from the interview or from existing material. Where you filled a gap yourself, mark it as an assumption; where something is undecided, list it under open questions. Do not present invented requirements, figures, or users as fact. State each fact in one document and link to it from the others.

- **PRD**: problem, goals, users and roles, features with priority, out of scope, constraints, assumptions, open questions
- **ARCHITECTURE**: stack with the reason for each choice, folder structure, data model, main flows, integrations, security
- **CODING_STANDARDS**: only rules someone can follow or check, including branch, commit, and PR formats with an example of each
- **AGENTS.md**: a short entry point: what the project is, which document to read when, commands (mark those that do not exist yet), and hard rules. If the project uses Claude Code, add a `CLAUDE.md` containing `@AGENTS.md`.
- **Spec per feature**: purpose, user flow, rules, edge cases, data touched, and acceptance criteria that can each be tested as pass or fail
- **ROADMAP**: phases, each with its goal and tasks. A task fits in one pull request, links its spec, and names the tasks it depends on. The first task is project scaffolding.

## Review and tasks

Check the set before showing it: every in-scope feature has a spec, every spec is covered by tasks, dependencies have no cycles, and names agree across documents. Fix what fails.

Show a summary with the document paths, assumptions, and open questions. Then ask in a popup whether to approve or revise.

After approval, set up the tasks as chosen in stage 6:

- **Checklist**: `- [ ]` items in ROADMAP.md.
- **GitHub Issues**: show the full list of issues first and create them only once the user approves that list. Use `gh`, reuse existing labels, and link the issues from ROADMAP.md. If there is no GitHub repository or `gh` is not signed in, keep the checklist and say why. Do not create a repository unasked.

## Finish

Stop here, and suggest starting the scaffolding task as the next step, through the `pick-task` skill. Do not commit unless asked.
