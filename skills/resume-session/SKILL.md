---
name: resume-session
description: Continue work from a saved handoff document. Use at the start of a session when the user says "pickup", "lanjutkan dari handoff", "lanjutkan pekerjaan kemarin", or asks to resume work saved by an earlier session.
argument-hint: "Handoff path or topic (optional)"
---

Resume the work described in a handoff, after checking that it still matches reality.

1. **Find the handoff.** Use the path the user gave. Otherwise stay in the project folder, run `sh <path>` on `../save-session/scripts/handoff-prefix.sh` (relative to this skill's folder), and list `<prefix>20*.md`, newest first. Skip any whose recorded project path belongs to another project with the same name. With a topic, take the newest match. Without one, take the newest file; if recent files cover different topics, ask which in a popup (`AskUserQuestion` or your agent's own question tool, or a numbered list in chat if it has none), newest first. If there are none, say where you looked, note that the OS may have cleared it, and stop.
2. **Read all of it**, plus the linked documents needed for the next action.
3. **Compare with the project now.** Check the branch, worktree, uncommitted files, commits made since, and PR status. The handoff is a snapshot, so where the two differ, the project is right. Do not switch branches or discard changes to make them match.
4. **Report briefly**: the handoff used, what is done, what remains, and any difference found.
5. **Continue** with the next action. Ask first, the same way, only if a difference changes what should be done or the handoff leaves a decision open.

The handoff describes work; it does not grant permission. Pushing, deploying, and deleting still need the user's approval in this session.

Leave the handoff file unchanged. Use the user's language.
