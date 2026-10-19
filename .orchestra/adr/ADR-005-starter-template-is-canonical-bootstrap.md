---
id: ADR-005
status: accepted
created_on: 2026-10-18
---

# ADR-005: The Starter Template Is the Single Source of New-Project Bootstrap

## Context

Orchestra spread across several projects — Crate (discogs), My Movement Plan
(mmp), Savvy, the workers catalog, and the chiropractor app (chiro) — and the
practices each one accumulated diverged. The flagship was Crate: a rich
`AGENTS.md` encoding ADR-driven conventions, a `.githooks/` pre-commit guard,
a `scripts/setup-hooks.sh`, and the full `.orchestra/` knowledge base. The
others were partial or drifted copies.

Meanwhile `templates/starter/` — the thing `create.sh` stamps into a new
repo — shipped only three files (`README.md`, `.mcp.json`, `.gitignore`). A
new project therefore booted with none of what Crate had learned, and each
new project re-derived the same conventions by hand.

Three specific drifts were observed on 2026-10-18:

- **Xcode bridge:** Crate and Savvy use `xcrun mcpbridge` (Xcode 27 native);
  chiro still pinned `npx xcodebuildmcp@latest`; Crate's own
  `.claude/settings.local.json` still listed `XcodeBuildMCP` even though its
  AGENTS.md says that server never connected.
- **MCP scope:** Crate moved servers to user scope (ADR-009); Savvy and chiro
  pinned them in `.mcp.json`; the starter pinned only `orchestra`.
- **Decision artifacts:** chiro introduced a `BDR` (Big Decision Record) that
  exists nowhere else.

## Decision

1. **`templates/starter/` is the canonical bootstrap**, and `create.sh` stamps
   it. It now ships `README.md`, a generalized `AGENTS.md` (Hard Rules, ADR
   index, "Done means"), a thin `CLAUDE.md` pointing at it, `.mcp.json`,
   `.gitignore`, `.githooks/pre-commit`, and `scripts/setup-hooks.sh`.
   `create.sh` substitutes `{{PROJECT_NAME}}` and `{{IDEA}}` into both
   `README.md` and `AGENTS.md`.
2. **The Xcode bridge is `xcrun mcpbridge`** (Xcode 27 native), at user scope.
   `XcodeBuildMCP` (`npx xcodebuildmcp`) is retired.
3. **MCP scope is hybrid:** `orchestra` and `context7` are repo-scoped in the
   committed `.mcp.json`; `xcode` is person-scoped at user registration
   (ADR-009). Personal MCP enablement lives in `.claude/settings.local.json`,
   which stays gitignored — no committed `.claude/settings.json`.
4. **ADR remains the only decision-artifact type.** chiro's `BDR` is a
   one-off and is not adopted into the canonical structure.

## Rationale

The starter's own README already states the division of labor: the process
arrives over the wire from the MCP server; the repo holds everything else. The
gap was that "everything else" — the project conventions an agent must not
re-derive — had no canonical home. Folding Crate's accumulated practices into
the starter closes that gap once, instead of per project.

The AGENTS.md template generalizes the *pattern* (generated files never edited
by hand, no magic numbers, comments explain why not what, "Done means" is not
negotiable), not Crate's SwiftUI specifics, so a non-Swift project (Cloudflare,
React, a worker) still gets the shape.

## Consequences

- `create.sh` now emits a repo that boots with the best-of-best: agents get
  the Orchestra workflow and the convention skeleton without hand-copying.
- The gherkin file is intentionally *not* a template: it is generated on
  demand by the `orchestra-gherkin` skill from a PRD or spec, so
  `.orchestra/work/TEMPLATES/` keeps only `prd.md` and `spec.md`.
- Existing repos are not yet retro-fitted; the known drifts to fix are:
  chiro's `XcodeBuildMCP` pin, Crate's stale `settings.local.json` entry, and
  the workers catalog's minimal `.orchestra/`. Those are follow-up work, kept
  separate from this template change.
