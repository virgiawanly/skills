# skills

Skills for everyday work with coding agents, from project planning to pull requests. They work in Claude Code, Codex, OpenCode, Cursor, Antigravity, and other agents that support `SKILL.md`. Questions come as multiple-choice popups where the agent has a question tool, and as a numbered list in chat where it does not.

| Skill | What it does |
| --- | --- |
| `plan-project` | Run a full interview, then write the PRD, architecture, standards, specs, and roadmap |
| `pick-task` | Find and pick one task, discuss it, then start |
| `discuss` | Discuss a design through popups before writing code |
| `discuss-docs` | Discuss a design, then record the outcome in ADRs, the PRD, specs, or the roadmap |
| `create-issues` | Break a plan or spec into GitHub issues, then create them after confirmation |
| `run-testenv` | `start` / `stop` an isolated test environment for a PR or issue |
| `write-commit` | Suggest commit messages in a popup, then copy the chosen one to the clipboard |
| `open-pr` | Sync docs, commit, confirm, then open a PR |
| `save-session` | Save progress as a handoff document in the OS temp folder |
| `resume-session` | Continue from the latest handoff |

## Install

### Claude Code

```sh
claude plugin marketplace add virgiawanly/skills
claude plugin install virgiawanly@skills
```

Run a skill with `/virgiawanly:<skill>`, such as `/virgiawanly:discuss`.

### Other agents

```sh
npx skills add virgiawanly/skills --global --skill '*'
```

Choose your agents when asked, or name them with `--agent codex opencode cursor antigravity`. Install all the skills, because some of them use each other. Leave Claude Code out if it already has the plugin, or every skill appears twice.

Run a skill with `$discuss` in Codex or `/discuss` in Antigravity, or ask for it by name in any agent. Update with `npx skills update --global`.

While this repository is private, Git must be signed in to a GitHub account that can read it.

### Requirements

`pick-task`, `create-issues`, and `open-pr` use the [GitHub CLI](https://cli.github.com) (`gh`) for issues and pull requests.

## Development

Clone this repo, then add its folder to Claude Code as a marketplace:

```sh
claude plugin marketplace add ./skills
claude plugin install virgiawanly@skills
```

After changing a skill, run `/reload-plugins` or start a new session.

Each skill is installed as a separate folder next to the others, so keep its files inside that folder and refer to them by relative path. Name another skill without a prefix, and describe tools in a way that any agent can follow.

## Credits

Inspired by [mattpocock/skills](https://github.com/mattpocock/skills).

## License

[MIT](LICENSE)
