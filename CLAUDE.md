# CLAUDE.md

Orchestra — a software development lifecycle encoded for agents. This monorepo
ships it as skills, installed by plugin or link. The MCP server is deprecated
(ADR-007).

## Layout

- `apps/mcp-sdlc/` — **deprecated** (ADR-007), no new features. Cloudflare Worker serving the SDLC over MCP (Streamable HTTP,
  Bearer auth). Live at `https://orchestra-mcp-sdlc.mpazbot.workers.dev/mcp`.
- `apps/agent-lenny/` — **removed** (M3; see ADR-003 addendum — code at git history `92b1281`).
- `templates/` — consumer starter (`templates/create.sh <dir> "idea"` stamps a new
  workspace repo).
- `packages/core/` — stages, gates, and stage prompts shared across apps.
- `skills/` — the 17 Orchestra skill playbooks (`*/SKILL.md`). **Source of truth**
  for skill content. Unfinished skills go in `skills/in-progress/`.
- `.orchestra/` — this repo's own knowledge base (roadmap, ADRs, work items, devlog).

## MCP tools served (7, deprecated)

`orchestra_get_prompt`, `orchestra_get_gates`, `orchestra_list_stages`,
`orchestra_devlog_entry`, `orchestra_scaffold`, `orchestra_list_skills`,
`orchestra_get_skill`.

Tools never touch the local filesystem — they return `{path, content}` or a
`files` array, and the calling agent writes the files. Keep that split.

## Dogfooding — this is the SDLC, use it

This repo follows its own process. Read `.orchestra/roadmap.md` and relevant
ADRs before acting on any work item. PRD before spec, spec before
implementation, human approval at each gate. Write devlog entries with the
`orchestra-devlog` skill and commit them.

## Linear

Query Linear via the GraphQL API directly (`POST https://api.linear.app/graphql`,
`Authorization: <key>`) — not the `mcp__claude_ai_Linear__*` MCP tools, which
lack access to the workspace.

- **Workshed**, team **SHE** — where every small project lands
  (`https://linear.app/workshed/team/SHE/projects/all`). Key `LINEAR_WORKSHED_API_KEY`
  in `~/.api_keys`.
- The old Singles/SIN workspace (`LINEAR_API_KEY_SINGLES`) is retired — don't use it.

## Development

```bash
cd apps/mcp-sdlc
pnpm test          # codegen + vitest (unit); integration/e2e are skipped without a live server
pnpm run deploy    # codegen + wrangler deploy — NOT `pnpm deploy` (reserved pnpm command)
pnpm build:skills  # regenerate src/skills.generated.ts from skills/*/SKILL.md
```

- `src/skills.generated.ts` is codegen output (gitignored via `*.generated.ts`).
  Never edit it; edit `skills/*/SKILL.md` and rerun the build. Codegen is chained
  into `dev`/`test`/`deploy` so it can't go stale.
- Editing a skill? Linked copies on this machine are live, plugin users get it on
  push. The deprecated server only changes on `pnpm run deploy`.
- Adding a tool? Update `TOOL_DEFINITIONS` + `handleTool` in `src/tools.ts`,
  add unit tests, and bump the tool-count assertions in `tools.test.ts` and
  `index.test.ts`.
- Tool design rule: if a tool accepts agent-composed prose (devlog, ADR, ticket),
  take ONE free-form markdown `body` field — never multiple flat strings that
  invite compression. Put the quality bar in the field description, cross-reference
  the relevant skill in the tool description, and let the server contribute only
  path/frontmatter/structure. Schema descriptions are the only guidance always in
  a consumer's context — they are the wire-native channel for quality.
- Auth: `API_KEY` Worker secret (`wrangler secret put API_KEY`); local value in
  `apps/mcp-sdlc/.dev.vars` (gitignored).
- MCP protocol notes: notifications (no `id`) must get a 202, never a JSON-RPC
  error — Claude Code's handshake depends on it.
