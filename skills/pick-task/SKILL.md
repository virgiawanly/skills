---
name: pick-task
description: Find what can be worked on next in an existing project from GitHub issues, handoffs, the roadmap, and code TODOs, let the user pick one task in a popup, then discuss it before implementation. Use when the user asks "apa yang bisa dikerjakan selanjutnya", "pilihkan issue", "lanjut ke task berikutnya", "cari ticket yang bisa dilanjut", or names an issue to discuss and start. To resume one known handoff, use resume-session instead.
argument-hint: "Issue number, topic, or filter (optional)"
---

Help the user choose one task, agree on how to do it, and only then start.

## 1. Collect candidates

If the user named a task, go straight to step 3 with it. Otherwise check every source that exists, in parallel:

- **GitHub issues**: `gh issue list --state open --limit 100 --json number,title,labels,assignees,body,url`, plus open PRs to see what is already being worked on
- **Handoffs**: stay in the project folder, run `sh <path>` on `../save-session/scripts/handoff-prefix.sh` (relative to this skill's folder), and read the recent `<prefix>20*.md` files
- **Roadmap**: unfinished tasks in `docs/ROADMAP.md` or its equivalent
- **Code TODOs**: `git grep -nE 'TODO|FIXME'`

If a source is unavailable, such as `gh` not being signed in, continue with the rest and tell the user which one was skipped.

Merge entries that describe the same work. Drop tasks that are blocked by unfinished dependencies, already have an open PR, or are assigned to someone else. Check that a task is not already done in the code: roadmaps and handoffs go stale.

## 2. Let the user pick

Rank by: work already in progress from a handoff, then priority labels and roadmap order, then how much other work it unblocks. TODOs rank last unless they mark a real defect. Apply any filter the user gave.

Offer the top candidates, 4 at most, in a popup, using `AskUserQuestion` or your agent's own question tool, or as a numbered list in chat if it has none. Label each with its number and a short name. In the description give its source, why it is a good choice now, and its rough size. In chat, say how many other candidates there are. If only one candidate exists, propose it and ask whether to discuss it. If nothing is available, say what you checked and stop.

## 3. Understand it

Read the whole issue with its comments, the linked spec, AGENTS.md or CLAUDE.md, the PRD and coding standards, and the code it touches. Tell the user briefly what the task requires, what exists already, and what is missing.

## 4. Discuss it

Follow `../discuss/SKILL.md`, relative to this skill's folder, for the discussion, treating step 3 above as its fact-finding. Ask only what the issue and documents leave open; if nothing is open, go directly to its closing summary. Include the acceptance criteria and how the work will be verified in that summary.

Write no code before the user chooses to start.

## 5. Start

Ask in a popup where to work: a new worktree or a new branch in the current folder. Recommend a worktree if the current folder has uncommitted changes or other work in progress. Follow the project's naming pattern for branches and worktree locations, taken from its documents or from `git worktree list` and existing branches, and branch from the latest target branch. Leave uncommitted changes as they are.

If the discussion changed what a spec says, update the spec as part of the work. Then implement and verify against the acceptance criteria. Do not push, comment on the issue, or close it unless asked. When finished, mention the `open-pr` skill.
