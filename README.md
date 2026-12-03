<div align="center">

# rigup

**One command to set up Claude Code with your team's skills, agents and commands, and keep every machine the same.**

[![npm version](https://img.shields.io/npm/v/@sychusdev/rigup?color=cb3837&logo=npm)](https://www.npmjs.com/package/@sychusdev/rigup)
[![npm downloads](https://img.shields.io/npm/dm/@sychusdev/rigup?color=cb3837)](https://www.npmjs.com/package/@sychusdev/rigup)
[![node](https://img.shields.io/node/v/@sychusdev/rigup?color=339933&logo=node.js&logoColor=white)](https://nodejs.org)
[![license](https://img.shields.io/npm/l/@sychusdev/rigup?color=blue)](https://github.com/sychus/rigup/blob/main/LICENSE)
![dependencies](https://img.shields.io/badge/dependencies-0-brightgreen)

[Install](#install) · [Quick start](#quick-start) · [Commands](#commands) · [Docs](#documentation) · [npm](https://www.npmjs.com/package/@sychusdev/rigup)

<img src="https://raw.githubusercontent.com/sychus/rigup/main/docs/images/demo.gif" alt="rigup add, rigup setup and rigup doctor in a terminal" width="860">

</div>

---

## Why rigup?

Teams collect skills, agents and commands in a repo, and then nobody uses them the same way:
some people never installed half the plugins, auto-update is off by default for third-party
marketplaces, a skill needs a CLI tool or an MCP connector nobody told you about, and nobody
knows what changed last week.

rigup is **not another skill installer**. It drives Claude Code's own plugin system
(marketplaces, plugins, scopes, auto-update) and adds what it lacks for a team:

| | |
|---|---|
| 🔁 **One config, every machine** | `rigup setup` is declarative and idempotent. Run it on any laptop and it converges to the same setup. |
| 🩺 **A doctor** | What is missing on this machine and the exact command that fixes it, including the tools, env vars and MCP connectors each plugin needs. |
| 📁 **Local folders are first-class** | Point at a folder of `SKILL.md`s and rigup wraps it as a plugin. No marketplace boilerplate. |
| 💸 **What it costs, what you don't use** | Every plugin adds its descriptions to every prompt. `rigup list` shows that cost and `rigup prune` finds the plugins you stopped using. |
| 📰 **What changed** | `rigup changes --since 2w`: new, updated, renamed and removed skills across all your sources. |

## Install

Published on npm as [`@sychusdev/rigup`](https://www.npmjs.com/package/@sychusdev/rigup). The package is scoped; the command is `rigup`.

```bash
pnpm add -g @sychusdev/rigup   # recommended: `rigup update` can then update rigup itself
# or
npm install -g @sychusdev/rigup
```

With npm (or yarn), `rigup update` still updates every source and plugin, and tells you the
`npm install -g @sychusdev/rigup@latest` to run for rigup itself.

Try it without installing anything:

```bash
npx @sychusdev/rigup doctor
```

**Requirements:** Node 22+, [Claude Code](https://code.claude.com/docs/en/overview) 2.1.292+, macOS or Linux.

## Quick start

Thirty seconds from zero to a fully set up machine. Copy and paste, it works as is:

```bash
# 1. Tell rigup where your skills live: here, three plugins from Anthropic's public marketplace
rigup add anthropics/claude-code --plugins commit-commands,code-review,pr-review-toolkit

# 2. Apply it: register the marketplace, turn on auto-update, install the plugins
rigup setup

# 3. Check the machine; anything missing comes with the command that fixes it
rigup doctor
```

Then add your team's own sources the same way:

```bash
rigup add your-org/claude-skills                # a GitHub repo that is a marketplace
rigup add https://gitlab.com/your-org/skills.git # any git host
rigup add ~/work/my-skills                      # a local folder of SKILL.md files
rigup setup
```

That's it. Share the same sources with your team, everyone runs `rigup setup`, and every
machine ends up with the same skills. Run `rigup update` now and then (rigup reminds you once a
day when there is something new).

## See it in action

### Everything you have, and what it costs per prompt

`rigup list` shows every skill, agent and command across your sources, and roughly how many
tokens each plugin adds to **every** prompt.

<img src="https://raw.githubusercontent.com/sychus/rigup/main/docs/images/list.png" alt="rigup list output grouped by source and plugin, with tokens per prompt" width="860">

### Find the right skill by topic

`rigup search` ranks matches and tells you exactly how to invoke each one.

<img src="https://raw.githubusercontent.com/sychus/rigup/main/docs/images/search.png" alt="rigup search pull request output with usage for each match" width="860">

### Know what changed

`rigup changes` reads the git history of your sources: what is new, updated, renamed or removed.

<img src="https://raw.githubusercontent.com/sychus/rigup/main/docs/images/changes.png" alt="rigup changes output showing a new and an updated skill" width="860">

## Commands

| Command | What it does |
|---|---|
| `rigup add <source> [--plugins a,b]` | Add a source: `owner/repo[@ref]`, a git URL, or a local folder |
| `rigup remove <source>` | Remove a source from the config (installed plugins stay) |
| `rigup sources` | List the configured sources |
| `rigup setup [--dry-run]` | Apply the config; safe to repeat. [Details](https://github.com/sychus/rigup/blob/main/docs/commands.md#rigup-setup) |
| `rigup doctor [--json]` | What is missing on this machine, and how to fix it (read-only) |
| `rigup list [--json]` | Every skill, agent and command, with its token cost. [Details](https://github.com/sychus/rigup/blob/main/docs/commands.md#rigup-list-and-rigup-search) |
| `rigup search <words> [--all]` | Find a skill by topic, and how to use it |
| `rigup changes [--since 2w]` | New, updated, renamed and removed items. [Details](https://github.com/sychus/rigup/blob/main/docs/commands.md#rigup-changes) |
| `rigup prune [--days 28] [--yes]` | Plugins you did not use lately. [Details](https://github.com/sychus/rigup/blob/main/docs/commands.md#rigup-prune) |
| `rigup update` | Update rigup, every source and every plugin. [Details](https://github.com/sychus/rigup/blob/main/docs/commands.md#rigup-update) |
| `rigup completion zsh\|bash\|fish` | Print a Tab-completion script. [Details](https://github.com/sychus/rigup/blob/main/docs/commands.md#shell-completion) |

## Documentation

| Doc | What's inside |
|---|---|
| [Commands](https://github.com/sychus/rigup/blob/main/docs/commands.md) | What `setup`, `update`, `list`, `search`, `prune` and `changes` do, step by step |
| [Sources and config](https://github.com/sychus/rigup/blob/main/docs/configuration.md) | Every kind of source, the config file, picking and excluding plugins |
| [Declaring requirements](https://github.com/sychus/rigup/blob/main/docs/requirements.md) | `requirements.json`: tell `rigup doctor` which tools, env vars and MCP connectors a plugin needs |
| [Contributing](https://github.com/sychus/rigup/blob/main/CONTRIBUTING.md) | Run from a checkout, tests, architecture, regenerating the screenshots |

## Status

Early (0.x) and moving fast. Feedback, ideas and bug reports are very welcome:
[open an issue](https://github.com/sychus/rigup/issues). If rigup saves your team some setup
pain, a ⭐ on the repo helps others find it.

## License

[GPL-3.0](https://github.com/sychus/rigup/blob/main/LICENSE)
