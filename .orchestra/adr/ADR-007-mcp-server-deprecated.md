---
id: ADR-007
status: accepted
created_on: 2026-12-27
---

# ADR-007: The MCP Server Is Deprecated

## Context

ADR-001 served skills over MCP so an unattended agent could run with nothing
installed. The AFK runner that needed this is gone (ADR-003 addendum), and
skills now reach agents by plugin or link (ADR-006). The human has been moving
away from the server.

## Decision

`apps/mcp-sdlc` is deprecated, not removed. It stays deployed with all its tools
for projects that already connect to it. No new features or tools are added.

New projects do not connect to it. The starter template uses the skills.

## Consequences

- Supersedes ADR-001 as the delivery channel for skills, and ADR-005's inclusion
  of `orchestra` in the starter's `.mcp.json`.
- The server's copy of the skills changes only when someone deploys, so it may
  lag behind `main`.
- `templates/check.sh`, which compared the template with the live server, is
  deleted.
