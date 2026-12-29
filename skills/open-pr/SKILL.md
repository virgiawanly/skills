---
name: open-pr
description: Finish implemented work by syncing docs, committing, and opening a pull request that follows the project's conventions, with one popup confirmation before pushing. Use when the user asks to commit and create a PR, such as "commit dan buat PR", "buat PR ke dev", or "ship". Not for a commit alone, and never start it unasked.
argument-hint: "Target branch (optional)"
---

Take finished work to an open pull request. Commit locally without asking, then confirm once before anything leaves the machine.

1. **Learn the conventions.** Read CLAUDE.md, AGENTS.md, CONTRIBUTING, any coding standards in `docs/`, and the PR template. Check recent commits and merged PRs for the style actually used. Project conventions override this skill.
2. **Inspect the changes.** Read the status and the full diff. Leave out changes unrelated to this work and mention them. Never commit secrets, `.env` files, or debug output.
3. **Sync the docs.** Update existing docs that the change made wrong. Do not create new ones unless the conventions require it.
4. **Verify.** Run the checks the project defines for this change, such as tests, lint, and type check. Fix failures caused by this work. If any failure remains, stop and report it.
5. **Commit.** If on the default or a shared branch, create a branch using the project's naming pattern first. Stage files by name and split unrelated concerns into separate commits.
6. **Prepare the PR.** Pick the target branch: the user's argument, then the documented convention, then the repository default. Draft the title and body, link the issue, and include how the change was tested. If the branch already has an open PR, update that one.
7. **Confirm once.** Show the PR body in chat, then open a popup, using `AskUserQuestion` or your agent's own question tool, whose question states the source branch, target branch, commit count, and PR title. Options: push and create the PR (Recommended), change something first, keep it local. Without a popup tool, ask this in chat and wait for the answer.
8. **Push and open the PR** only after approval, then give its URL. Never force-push and never merge.

Write commits and the PR in the language the project uses. Talk to the user in theirs.
