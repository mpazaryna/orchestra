# orchestra

> A software development lifecycle encoded for agents, shipped as skills.

**The MCP server (`apps/mcp-sdlc`) is deprecated.** It still runs for projects
that already use it. New projects should install the skills. See
[ADR-007](.orchestra/adr/ADR-007-mcp-server-deprecated.md).

## Brief

**Vision:** A suite of SDLC tools — agents, MCP servers, and skills — that together cover the full software development lifecycle, from idea intake through shipping and review. Any project can adopt the pieces it needs.
**Audience:** Engineers and teams who want a composable, agentic SDLC they can deploy, extend, and run across multiple projects with minimal ceremony.

## Install

The skills install as a plugin. No server or API key is needed.

**Claude Code**

```bash
claude plugin marketplace add mpazaryna/orchestra
claude plugin install orchestra@mpazaryna
```

Skills are namespaced, for example `/orchestra:orchestra-usher`. To get new
commits, run `claude plugin marketplace update mpazaryna` then
`claude plugin update orchestra@mpazaryna`, or turn on auto-update for the
marketplace under `/plugin`.

**Codex**

```bash
codex plugin marketplace add mpazaryna/orchestra
codex plugin add orchestra@mpazaryna
```

**Other agents, or editable copies**

```bash
npx skills@latest add mpazaryna/orchestra
```

Use either the plugin or the MCP server's skills in a given project, not both,
or the agent sees every skill twice.

## Usage

{fill in after first milestone ships}
