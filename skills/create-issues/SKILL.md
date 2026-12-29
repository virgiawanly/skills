---
name: create-issues
description: Break a plan, spec, or discussed feature into ordered GitHub issues that match the project's existing issue style, review the drafts with the user, then create them after one popup confirmation. Use when the user says "buatkan issue", "pecah jadi issue", "buat tiket dari spec ini", "jadikan github issues", or "to tickets". To choose an existing issue to work on, use pick-task instead.
argument-hint: "[spec file, feature, or issue]"
---

Turn agreed work into GitHub issues that someone can pick up without this conversation. Create nothing on GitHub until the user confirms.

## 1. Understand the work

Use the source the user named: a spec, a roadmap section, an existing issue, or the discussion in this conversation. Read it fully, along with the code it touches, so that finished work does not become an issue.

If decisions that change the issues are still open, settle them first by following `../discuss/SKILL.md`, relative to this skill's folder, stopping before its final popup.

## 2. Learn the project's style

Confirm the target with `gh repo view --json nameWithOwner,hasIssuesEnabled`. If `gh` is not signed in or issues are disabled, say so and offer to write the drafts to a file instead.

Check `.github/ISSUE_TEMPLATE`, the recent issues with their bodies, `gh label list`, and the open milestones. Copy the title pattern, sections, language, labels, and milestones in use. Never create a label or milestone without asking.

Without an existing style, use these sections, translated to the project's language: Goal, References, Checklist (acceptance criteria that can be verified), and Depends on.

Search open and closed issues for the same work. Leave duplicates out and mention them.

## 3. Ask how to split

Ask in a popup every time, using `AskUserQuestion` or your agent's own question tool, recommending what fits this work:

- **By complete flow**: each issue delivers one behavior that can be tried, from interface to database
- **By layer**: separate issues for database, API, and interface

Skip the question only if the work fits in a single issue.

## 4. Draft

- Size each issue to fit one pull request.
- Order them so that dependencies come first. State each dependency in the issue that waits for it.
- Link the spec, mockup, or ADR instead of copying it. Link only to files that are already pushed; warn the user about any that are not.
- Leave out secrets and personal data, especially in a public repository.

Show all drafts in chat: a table with number, title, labels, milestone, and dependencies, then each body.

## 5. Confirm once

Open a popup whose question states the repository, whether it is public or private, and the number of issues. Options: create all of them (Recommended), change something first, save the drafts to a file only. Without a popup tool, ask this in chat and wait for the answer.

## 6. Create

Create them in dependency order with `gh issue create --body-file`, replacing draft numbers with the real issue numbers as they become known. If one fails, stop, report which were created, and do not create those again on retry.

Finish with the list of issue URLs and which one can be started first. The `pick-task` skill can take it from there.
