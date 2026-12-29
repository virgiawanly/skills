---
name: save-session
description: Write a handoff document so a fresh session can continue the current work, saved in the OS temp folder. Use whenever the user asks for a handoff, says "simpan progress", "siapkan untuk sesi lain", "lanjut besok", or wants to stop now and continue in another session.
argument-hint: "What will the next session focus on?"
---

Write a document that lets an agent with no memory of this conversation continue the work.

## 1. Choose the path

Stay in the project folder and run `sh <path>` on `scripts/handoff-prefix.sh`, relative to this skill's folder. It prints a path prefix in the OS temp folder, `<temp>/handoff-<project>-`, shared by all worktrees of the project. A location given by the user wins.

Save to `<prefix>YYYY-MM-DD-HHMM-<topic>.md`, using the local time and a short kebab-case topic. Never overwrite an existing handoff.

## 2. Check the real state

Check the state now instead of recalling it: branch, worktree path, uncommitted changes, unpushed commits, open PR, and the latest test result. Mark anything you did not verify as unverified.

## 3. Write

Use these sections and omit empty ones. Translate the headings into the conversation's language.

- **Next action**: the first concrete thing to do, with its command or file path
- **Goal**: what the work is for, and what finished means
- **State**: absolute project or worktree path, branch, last commit, uncommitted files, PR
- **Done**: what works, and how it was verified
- **Remaining**: ordered steps
- **Decisions**: each with its reason, including rejected approaches the next agent might retry
- **Problems**: failures and blockers, with the exact error
- **Suggested skills**: which ones to call, and when

Link to specs, issues, commits, and docs instead of copying them. If the user passed arguments, focus the document on that.

Leave out passwords, API keys, tokens, and personal data. Name where a secret lives, such as the variable in `.env`, never its value.

## 4. Report

Give the file's absolute path, and say that the `resume-session` skill in a new session continues from it. If you saved to a location the user chose, give the full command with that path, because resume-session searches only the temp folder. Mention that the OS may clear temp files after a few days or a restart.
