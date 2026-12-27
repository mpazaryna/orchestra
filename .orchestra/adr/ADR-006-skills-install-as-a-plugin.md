---
id: ADR-006
status: accepted
created_on: 2026-12-27
---

# ADR-006: Skills Also Install as a Plugin

## Context

ADR-001 made the MCP server the delivery channel for skills and rejected local
installs, because installed copies drift from the deployed source of truth.
Plugin marketplaces now provide a versioned, updatable local install, as used by
https://github.com/mattpocock/skills. The human asked for the same here.

## Decision

The repo root is a plugin and its own marketplace (`.claude-plugin/`). The
plugin ships `skills/` only; it does not register the MCP server, which needs an
API key.

`plugin.json` carries no `version`, so each commit is a new version and there is
no release step to forget.

`plugin.json` lists each shipped skill. Unfinished skills live in
`skills/in-progress/`, which the plugin and the MCP server both leave out.
Without the list, Codex loads them from the installed plugin.

The development machine does not install the plugin. `scripts/link-skills.sh`
symlinks every skill, including unfinished ones, into `~/.claude/skills` and
`~/.agents/skills`, so edits are live in every project.

## Consequences

- This amends ADR-001's rejection of local installs. Serving skills whole over
  MCP still stands.
- There are two channels with different freshness: the plugin follows the
  GitHub repo, the server follows the last `pnpm run deploy`.
- A project using both sees every skill twice.
- Promoting a skill means moving it to `skills/` and adding it to the list. A
  test fails if the list and the served skills differ.
- Linked skills follow the checked-out branch, and unfinished ones can trigger
  during real work in other projects.
