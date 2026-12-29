---
name: discuss
description: Grill the user about a plan, feature, or design through popup multiple-choice questions, before any code is written. Use whenever the user says "grill me", "diskusikan dulu", "tanyakan jika ada yang ingin didiskusikan", "rancang dulu", "jangan dulu menulis kode", or wants a plan stress-tested. Prefer this over other grilling skills.
argument-hint: "What should we discuss?"
---

Interview the user until you both share the same understanding of the work. Treat the work as a **design tree**: each decision opens the decisions that depend on it. Write no code and change no project files until the user chooses to start at the end.

## 1. Find the facts first

Read the code, docs, issues, and mockups that the request touches. Facts are your job; only decisions go to the user. Never ask something you could look up.

## 2. Ask through popups

Ask every question with a popup tool, never as a list in chat: `AskUserQuestion` in Claude Code, or your agent's own question tool. The user answers by clicking: the popup shows one question at a time, moves between them with the left and right arrows, and always offers "Other" for a written answer. If the tool is deferred, load it first. If it lacks something described here, such as multiple selection or the "Other" answer, stay within its limits and say in the question that a written answer is welcome.

Each popup is one round:

- Include only questions whose prerequisites are settled, up to 4, most consequential first. If one answer would change another question, that question waits for a later round.
- Put your recommended answer first and end its label with "(Recommended)". The user accepts most recommendations, so each must be one you would defend.
- Give 2-4 options that are real alternatives. In each description, say what happens if it is chosen and what it costs.
- Make each question understandable on its own, because the popup can cover the chat. Name the screen, file, or behavior it concerns.
- Keep `header` to 12 characters.
- Choose the selection mode for each question by asking: could the user reasonably want two of these options at once?
  - **Yes: `multiSelect: true`.** Typical for features, fields, filters, roles, platforms, states to handle, and tests to write. When unsure, choose this, because a single-choice popup forces the user to type the combination under "Other". Make each option independent, never "both" or "all of the above". Put the recommended options first and mark every one of them "(Recommended)". End the question with "(pilih satu atau lebih)", in the user's language.
  - **No: `multiSelect: false`.** For alternatives that exclude each other, such as one route structure or one library.
  - If a question mixes both kinds, split it. If a multi-select list needs more than 4 options, split it into themed questions in the same popup.
- Do not add an "Other" option; the tool adds it.

Between rounds, write one or two lines in chat: what was settled, and what the next round covers.

## 3. Read the answers

- In a multi-select answer, the selected options are in scope and the unselected ones are out. List the unselected ones in the summary as out of scope. If two selected options conflict, ask about that conflict in the next round.
- A written answer can carry a new requirement or a correction to a different question. Apply it everywhere it matters.
- If an answer reopens an earlier decision, ask that question again in the next round.
- If the user skips or defers a question, record it as deferred and do not ask again.
- If an answer is a question, answer it in chat, then ask again.
- If the user dismisses the popup, stop and wait for their message.

Continue until no open decision would change what gets built. Settle trivial, reversible details yourself and list them as assumptions.

## 4. Close

Show a summary in chat:

- **Decisions**: one line each
- **Assumptions**: what you decided without asking
- **Out of scope**: options offered but not selected in multi-select questions (omit if empty)
- **Deferred**: what was skipped (omit if empty)

Then open a final popup asking what to do next:

1. Start implementation (Recommended)
2. Revise a decision: ask which one, reopen it and whatever depends on it, then close again
3. Save as handoff: use the `save-session` skill

Implementation begins only when the user picks it.

## Without the popup tool

If your agent has no question tool, or it cannot be used in the current mode, ask numbered questions in chat with lettered options, recommendation first, so the user can reply "1a 2b". Mark questions that accept several letters, such as "3a,c". Then stop and wait for the answer.

Use the user's language for questions, options, and summary.
