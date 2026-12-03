# Declaring what a plugin needs: `requirements.json`

[← Back to README](../README.md)

A skill that needs `gh`, an API token or an MCP connector fails in confusing ways on a machine
that does not have it. A plugin can declare those needs in a `requirements.json` at its root.
`rigup doctor` reads it and tells each person exactly what is missing and how to fix it, so a new
skill never needs a change in rigup.

```json
{
  "tools": [
    { "name": "gh", "why": "pull requests", "install": "brew install gh" },
    { "name": "jq", "optional": true, "usedBy": ["report"] }
  ],
  "env": [
    { "name": "TRACKER_TOKEN", "why": "ticket lookups", "where": "your password manager", "optional": true }
  ],
  "connectors": [
    { "name": "Docs", "alternatives": ["Docs MCP"], "why": "search the docs" }
  ]
}
```

| Field | Meaning |
|---|---|
| `tools[]` | Commands that must be on `PATH`. `install` is the fix shown. |
| `env[]` | Environment variables. `where` says how to get the value. |
| `connectors[]` | MCP servers, by the name `claude mcp list` shows. Found under one of `alternatives` is a warning: tool names (`mcp__<name>__*`) will not match what the skills call. |
| `optional` | `true`: only some skills need it; missing is shown as information, never as an error. |
| `usedBy` | The skills, agents or commands that need an optional item. |
