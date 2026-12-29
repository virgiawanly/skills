---
name: write-commit
description: Suggest commit messages that fit the current changes and the project's own commit style, offered as a popup of candidates and copied to the clipboard. Use whenever the user asks for a commit message or suggestion, such as "sarankan commit message", "ada saran commit?", "beri saran commit untuk perubahan ini", or "generate commit message". Suggests only and never commits; if the user asks to actually commit or open a PR, do that instead.
argument-hint: "1 line | lengkap | extra context (optional)"
---

Suggest a message the user can paste into their own commit. They commit themselves, so change nothing in the repository: no staging, no committing.

## 1. Read the changes

Run `git status --short`. If anything is staged, describe only the staged diff (`git diff --cached`), since that is what the commit will contain. Otherwise cover all changes: `git diff` plus the contents of untracked files. For lockfiles, generated files, and binaries, the file name is enough. If there are no changes, say so and stop.

Use the conversation to learn why the change was made, but describe only what the diff contains. If a secret or an `.env` file would be committed, warn the user before suggesting anything.

## 2. Learn the style

Follow the first source that gives a clear answer:

1. Written rules: CLAUDE.md, AGENTS.md, CONTRIBUTING, coding standards in `docs/`, commitlint config
2. History: `git log -30 --no-merges --format='%s%n%b---'`. Match the language, type prefix, scope names, capitalization, length, and issue references. Reuse existing scopes instead of inventing new ones.
3. If history is empty or inconsistent: Conventional Commits in English, such as `feat(auth): add login page`

## 3. Write the candidates

- **One line**: the outcome of the change, specific enough to recognize in a log. Aim for 72 characters or fewer.
- **One line, alternative**: a different emphasis or scope, not a reworded copy. Omit it if there is no real alternative.
- **With description**: the subject, a blank line, then a short body saying why and listing the notable changes. Do not narrate the diff file by file.

If the user asked for one line or a full message, make every candidate that format. Recommend the format the project's history uses.

**Unrelated changes:** when the diff holds separate concerns, such as a feature and an unrelated fix, propose a split: each commit with its files and message. Offer one combined message as the alternative. Tests, docs, and types that belong to a change are part of that change.

## 4. Offer the choice

Show any multi-line message or split plan in chat first, because the popup flattens line breaks. Then ask with `AskUserQuestion` or your agent's own question tool. Use a short label for the kind of message, put the message itself in the description, and place the recommended one first with "(Recommended)". If the tool does not add an "Other" choice, say that a written answer is welcome. Treat text written there as a revision request or as the final message, whichever it reads as.

If the popup tool is unavailable, show the candidates in chat in separate code blocks and stop there.

## 5. Copy the chosen message

Copy with a quoted heredoc, so backticks and `$` stay literal:

```sh
pbcopy <<'COMMIT_MSG'
<message>
COMMIT_MSG
```

Off macOS, use `wl-copy`, `xclip -selection clipboard`, or `clip.exe`. Then show the message in a code block and say it was copied. If copying fails, say so.

For a split, copy the first message and show every commit in order with its `git add <files>` command and message.

Write messages in the language the project's commits use. Talk to the user in theirs.
