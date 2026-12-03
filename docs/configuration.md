# Sources and config

[← Back to README](../README.md)

## Sources

A source is where your skills live. `rigup add` accepts any of these:

| Source | What rigup does |
|---|---|
| `owner/repo[@ref]`, `github:owner/repo` | Registers it as a Claude Code marketplace |
| Git URL (`https://…`, `git@…`, `ssh://…`), optional `#ref` | Same, any host |
| Local marketplace folder (`.claude-plugin/marketplace.json`) | Registers it as a directory marketplace |
| Local plugin folder (`skills/`, `agents/`, `commands/` or `.claude-plugin/plugin.json`) | Links it into `rigup-local`, a marketplace rigup generates |
| Local folder of skills (`<name>/SKILL.md`) | Wraps it as a plugin in `rigup-local` |

Claude Code only accepts plugin sources inside the marketplace folder, and it installs a *copy*
of each plugin. So a local folder you edit needs `rigup update` (and a new session) before Claude
sees the change; `rigup doctor` tells you when that is the case.

## Config file

`~/.config/rigup/config.json` (`XDG_CONFIG_HOME` respected, `RIGUP_CONFIG` overrides). `rigup add`
and `rigup remove` edit it for you, but it is plain JSON, so you can also write it by hand or
share it with your team:

```json
{
  "sources": [
    { "source": "acme/claude-skills" },
    { "source": "acme/big-catalog", "plugins": ["review", "docs"] },
    { "source": "/home/me/work/my-skills" }
  ]
}
```

## Picking and excluding plugins

`plugins` defaults to `"*"`, every plugin in the source's catalog. `exclude` leaves some out of
`"*"` while new catalog plugins still arrive (`rigup prune --yes` adds to it):

```json
{ "source": "acme/claude-skills", "exclude": ["legacy-tools"] }
```
