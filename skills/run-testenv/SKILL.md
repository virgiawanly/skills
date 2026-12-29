---
name: run-testenv
description: Start or stop an isolated local environment for testing one PR, issue, or branch, with its own env file, separate database, and running server. Use when the user says "buatkan env untuk testing PR 70", "setup env PR ini", "nyalakan server testing", "stop server testing", or "hapus database testing".
argument-hint: "start [PR/issue/branch] | stop [name]"
---

Give the user a running copy of one change to test by hand, and remove it cleanly afterwards.

Pick the mode from the request: **start** when they want to test something, **stop** when they are finished. With neither stated, show the recorded environments and ask in a popup, using `AskUserQuestion` or your agent's own question tool, or in chat if it has none.

## The record

Keep one file per environment at `$(git rev-parse --path-format=absolute --git-common-dir)/test-env/<name>.json`. It lies outside version control and is shared by all worktrees. Name it after the target, such as `pr-70`. Record the working folder, branch, URL and port, each process with its PID and start command, the log path, and every resource **created by this skill**: databases, env files, containers, worktrees. Write each entry as soon as the resource exists, so a failed start can still be cleaned up.

The record decides what stop may remove. Anything not in it belongs to the user.

## Start

1. **Check for an existing one.** If it is recorded and still running, give its URL. If it is recorded but stopped, start it again with the same database.
2. **Find the code.** Use the worktree that already has the branch. Otherwise create one following the project's pattern. Do not switch branches in a folder with uncommitted changes.
3. **Learn the setup** from AGENTS.md, README, `.env.example`, scripts, and compose files.
4. **Prepare the env.** Base it on the main checkout's env file and change only what isolation needs: database, port, URLs. If the working folder already has an env file, leave it alone and pass the overrides as process variables. Confirm git ignores any file you create. Never print secret values.
5. **Create a separate database** named for the environment, such as `myapp_test_pr_70`. Before running anything against it, confirm that the final connection points to a local host and to that name; if the host is remote or unclear, stop and ask. If a database with that name exists but is not in the record, choose another name. Then run migrations and seeders.
6. **Prevent outside effects.** If the env has live credentials for email, payments, or messaging, switch them to log or sandbox mode, or tell the user what remains live.
7. **Run the server** in the background on a free port, with output going to a log file, detached so it outlives this command. Request the URL and check the response before calling it ready. If it fails, show the relevant log lines.
8. **Report** the URL, test account if seeded, and log path. Then list short manual test steps drawn from the PR or issue: what to do and what should happen. End with the stop command.

## Stop

1. Read the record. If several exist and the user named none, ask which.
2. Stop the recorded processes. PIDs get reused, so first confirm that the PID still runs the recorded command from the recorded folder, and include its child processes. Do not kill by name or by port alone. Check that the port is free afterwards.
3. Ask in a popup what to do with the rest, listing the exact names: keep the database and env for next time (Recommended), or delete them. If the user's request already said to delete them, do that without asking again.
4. Delete only recorded resources. Remove a worktree only if this skill created it and it has no uncommitted changes or unpushed commits; otherwise keep it and say so.
5. Update the record, or remove it when nothing is left. Report what was stopped, deleted, and kept.

If the popup tool is unavailable, keep the data and ask in chat.
