---
name: discuss-docs
description: Discuss a plan, feature, or design through popup multiple-choice questions, then record the outcome in the project's docs, such as ADRs, the PRD, feature specs, and the roadmap. Use when the user says "grill with docs", "diskusikan dan catat ke docs", "diskusikan lalu update PRD", "buatkan ADR", or wants decisions documented along with the discussion. For a discussion that leaves the docs alone, use discuss instead.
argument-hint: "[plan, feature, or decision]"
---

Reach agreement on the work, then record what was agreed so that a later reader understands it without this conversation.

## 1. Discuss

Follow `${CLAUDE_PLUGIN_ROOT}/skills/discuss/SKILL.md` through its summary, with two additions:

- While finding facts, also read the PRD, the related specs, the roadmap, existing ADRs, and the glossary if there is one. Use the glossary's terms in every question.
- When an answer contradicts a document or the code, say so and ask which one is right.

If the decisions were already made in this conversation, do not ask them again; go straight to the summary.

Stop before that skill's final popup. Change no files yet.

## 2. Let the user choose what to record

Work out which documents the decisions affect. Only these qualify:

- **ADR**: a decision that is hard to reverse, would surprise a later reader, and had real alternatives. All three must hold; most decisions do not need one.
- **PRD or spec**: an existing section that the decisions made wrong or incomplete. Do not create a new PRD; that is the job of `virgiawanly:plan-project`.
- **Roadmap**: tasks to add, change, or remove in an existing roadmap. Skip this if the project tracks its tasks in GitHub Issues.

Offer them in one multi-select `AskUserQuestion` popup, one option per change, naming the file and what would change in it. Mark the ones you would defend "(Recommended)". If there are more than 4 changes, group them by document. If there is only one, ask a yes or no question about it. If nothing qualifies, say so and skip to step 4.

## 3. Write

Write only what was selected.

- Follow the format, numbering, and language of the existing documents. Without existing ADRs, use `docs/adr/NNNN-short-title.md` with the context, the decision, the alternatives rejected and why, and the consequences.
- Edit the affected sections in place. Do not append a changelog or repeat the same decision in several documents; link to it.
- When a decision replaces an older ADR, mark the old one as superseded and link the new one. Do not rewrite its content.

List the files changed, and any document left outdated because the user did not select it. Do not commit.

## 4. Continue

Open the final popup from the discuss skill: start implementation, revise a decision, or save as handoff. Add a fourth option, creating GitHub issues with `virgiawanly:create-issues`, if the project uses them. If a revised decision affects a document already written, update that document too.
