# Commands

[← Back to README](../README.md)

- [rigup setup](#rigup-setup)
- [rigup update](#rigup-update)
- [rigup list and rigup search](#rigup-list-and-rigup-search)
- [rigup prune](#rigup-prune)
- [rigup changes](#rigup-changes)
- [Shell completion](#shell-completion)

## Cheat sheet

```bash
rigup add acme/claude-skills                     # a GitHub repo that is a marketplace
rigup add acme/big-catalog --plugins review,docs # only some plugins of a big catalog
rigup add https://gitlab.com/acme/skills.git     # any git host
rigup add ~/work/my-skills                       # a local folder
rigup setup                                      # apply it (safe to repeat; --dry-run to preview)
rigup doctor                                     # what is missing, and how to fix it
rigup list                                       # every skill, agent and command you have
rigup search pull request                        # find one by topic, and how to use it
rigup changes --since 2w                         # what is new, updated, renamed or removed
rigup prune                                      # plugins you did not use lately (--yes removes them)
rigup update                                     # rigup, every source and every plugin
```

## `rigup setup`

It plans from the same facts `doctor` reads, applies the plan in order and stops at the first
step that fails (run it again after fixing it; it picks up where it left off):

1. Stops early, with the fix, if Node or `claude` is too old, the config has errors or there are
   no sources.
2. Skips, with a hint, sources it cannot use (a folder that does not exist, a repo it cannot
   reach without a prompt), and sets up the rest. For GitHub, when `gh` is signed in, it runs
   `gh auth setup-git` instead of skipping.
3. Registers each repo or local marketplace that is not registered yet, at user scope.
4. Rebuilds `rigup-local` for local plugin and skills folders (a symlink to each plugin folder, a
   copy of each skills folder) and registers or refreshes it. Your folders are never modified.
5. Turns on `autoUpdate` for the repos in your user `settings.json`, with each marketplace's
   source (Claude Code ignores an entry without one; rigup 0.2 wrote it that way, and setup
   repairs it). Merged, an invalid file is never overwritten, and the file as it was is saved
   next to it first (`settings.json.rigup-backup-<date>`). Plus `FORCE_AUTOUPDATE_PLUGINS=1`
   when a variable in your shell turns plugin updates off.
6. Installs, at user scope, every wanted plugin this machine does not have.
7. Runs `doctor` again and lists what is left.

## `rigup update`

One command updates everything:

1. **rigup itself**: from npm (`pnpm add -g @sychusdev/rigup@latest` when a newer version exists), or, for a
   git install, from the same repo and branch when its commit moved. Run from a checkout, it
   skips this step.
2. **Every source**: refreshes each registered marketplace, and rebuilds `rigup-local` from your
   local folders.
3. **Every plugin** of your sources, one by one (Claude Code has no bulk update). A local plugin
   is refreshed only when its folder changed since the installed copy.
4. **What changed** in the repos that moved, from the same engine as `rigup changes`.

You do not have to remember to run it: once a day, in the background and without slowing the
command down, rigup checks for a newer version (npm, or the commit of its branch for a git
install), and after any command shows `rigup has updates (…): run rigup update` (or the
`npm install -g` command when rigup was not installed with pnpm). It stays quiet with `--json`,
in a pipe, in CI, and with `NO_UPDATE_NOTIFIER` or `RIGUP_NO_UPDATE_NOTIFIER` set.

## `rigup list` and `rigup search`

They answer "what exists?" across all your sources, for the plugins you picked. Repos and local
marketplaces are read from the marketplace folder Claude Code keeps, local folders straight from
disk. A plugin whose catalog entry points at another repo (`git-subdir`, `url`) is read from its
installed copy; until it is installed, `list` says so. Plugins not installed on this machine are
marked.

`rigup search` needs every word to appear in the name, the description or the body, ranks name
matches above description matches above body matches, breaks ties by how often the topic is
mentioned, and shows each match with how to use it (`/plugin:name`). Top 15; `--all` for every
match. Both take `--json`.

![rigup search](images/search.png)

### Token cost per prompt

`rigup list` also shows about how many tokens each plugin adds to every prompt, and the total
for the installed ones. Claude Code lists each skill, agent and command by name and description
so the model can pick one, used or not. It is an estimate (characters / 4; a skill with
`disable-model-invocation: true` is not listed to the model and counts 0), good to compare
plugins, not an exact bill. A plugin that ships MCP servers is marked: their tool definitions
cost tokens too, and rigup does not count them.

![rigup list](images/list.png)

## `rigup prune`

Installing a plugin is easy; nobody remembers to take one out. `rigup prune` looks at the
installed plugins of your sources and how often you used them in the last 28 days (`--days` to
change it):

* a skill the model ran, an agent it started, or a `/plugin:command` you typed, read from your
  Claude transcripts (`~/.claude/projects`). They are read **on this machine only** and only the
  plugin name of each use is kept; nothing is sent anywhere.
* a plugin with no use in the window is listed as unused, with what it costs per prompt.
  Nothing is suggested when the transcripts do not go back the whole window, or for a plugin
  installed inside it.
* a plugin that ships hooks or MCP servers is never suggested. They run on their own (a guard
  that checks every edit), so their use is not in the transcripts, and removing the plugin would
  turn them off. The same goes for a plugin whose files rigup could not read.
* `rigup prune --yes` uninstalls the unused plugins and leaves them out of your config, so
  `rigup setup` does not bring them back: they go to the source's `exclude` list (or out of its
  `plugins` list). A local folder source, or a plugin installed by someone else (a managed
  policy, a project), only gets the command to run.

The transcript names the plugin, not its marketplace, so two sources with a plugin of the same
name share its uses; that can only make prune suggest less.

## `rigup changes`

Lists what changed in your plugins in a window, grouped by source and plugin: **new** (the
skill's `SKILL.md`, or the agent or command file, was added), **renamed** (git matched the move),
**updated** (anything inside it changed) and **removed**, each with the first sentence of its
`description`.

```bash
rigup changes                                  # last 7 days
rigup changes --since 2w
rigup changes --since 2026-11-01 --until 2026-11-15
rigup changes --since <commit> --json          # e.g. to generate a weekly digest
```

![rigup changes](images/changes.png)

Claude Code's marketplace clones are shallow, so they have no history. For repo sources rigup
keeps its own bare, blobless clone under `~/.cache/rigup/history/` (`XDG_CACHE_HOME`
respected). A local folder inside a git repo uses that repo's history, read-only: rigup never
fetches, resets or checks out there. A local folder outside git has no history and says so.

## Shell completion

```bash
# zsh: in ~/.zshrc, after compinit
source <(rigup completion zsh)

# bash: in ~/.bashrc
source <(rigup completion bash)

# fish
rigup completion fish > ~/.config/fish/completions/rigup.fish
```

It completes the commands, folders after `rigup add`, and your sources after `rigup remove`,
from the config file only.
