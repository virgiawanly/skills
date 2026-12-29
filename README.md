# skills

A Claude Code plugin with skills for everyday work, from project planning to pull requests. Questions come as multiple-choice popups instead of lists you have to answer by typing.

| Command | What it does |
| --- | --- |
| `/virgiawanly:plan-project` | Run a full interview, then write the PRD, architecture, standards, specs, and roadmap |
| `/virgiawanly:pick-task` | Find and pick one task, discuss it, then start |
| `/virgiawanly:discuss` | Discuss a design through popups before writing code |
| `/virgiawanly:discuss-docs` | Discuss a design, then record the outcome in ADRs, the PRD, specs, or the roadmap |
| `/virgiawanly:create-issues` | Break a plan or spec into GitHub issues, then create them after confirmation |
| `/virgiawanly:run-testenv` | `start` / `stop` an isolated test environment for a PR or issue |
| `/virgiawanly:write-commit` | Suggest commit messages in a popup, then copy the chosen one to the clipboard |
| `/virgiawanly:open-pr` | Sync docs, commit, confirm, then open a PR |
| `/virgiawanly:save-session` | Save progress as a handoff document in the OS temp folder |
| `/virgiawanly:resume-session` | Continue from the latest handoff |

## Install

```sh
claude plugin marketplace add virgiawanly/skills
claude plugin install virgiawanly@skills
```

`pick-task`, `create-issues`, and `open-pr` use the [GitHub CLI](https://cli.github.com) (`gh`) for issues and pull requests.

## Development

Clone this repo, then add its folder as a marketplace:

```sh
claude plugin marketplace add ./skills
claude plugin install virgiawanly@skills
```

After changing a skill, run `/reload-plugins` or start a new session.

## Credits

Inspired by [mattpocock/skills](https://github.com/mattpocock/skills).
