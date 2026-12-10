# {{PROJECT_NAME}}

> **Brief:** {{IDEA}}

This project runs on [Orchestra](https://github.com/mpazaryna/orchestra) — a
software development lifecycle your coding agent follows. The process
(stages, playbooks, quality bars) arrives over the wire from a deployed MCP
server; **this repository holds everything else**: the plans, the decisions,
and the code. You stay in charge at the approval gates.

You don't need to learn the process. Your agent fetches it. You need to know
two things: how to start and how to approve.

---

## Prerequisites

1. [Claude Code](https://claude.com/claude-code) installed (`claude` on your PATH).
2. The Orchestra API key in your environment:

```bash
export ORCHESTRA_API_KEY="<ask the orchestra operator for this>"
```

Put it in your shell profile, or in a local `.env` you source. **Never
commit it** — this repo's `.gitignore` already refuses `.env` and
`.dev.vars`, and `.mcp.json` references the key only as `${ORCHESTRA_API_KEY}`.

3. Optionally, a Context7 key (`export CONTEXT7_API_KEY=...`) for API/library
   docs. The `context7` MCP server simply sits idle without it.
4. On your first `claude` run, accept the prompt to enable the project's MCP
   servers (`.mcp.json`). To skip the prompt, add `enableAllProjectMcpServers:
   true` to your personal `.claude/settings.local.json` (gitignored).

---

## Your first session (5 minutes)

From this directory:

```bash
claude
```

Then paste (edit the idea first if the Brief above is still a placeholder):

```
Here's my idea: {{IDEA}}. Set this project up properly and take it as far
as you can without me; stop where you genuinely need my decision.
```

What you'll see, in order — this is the process working, not the agent
improvising:

1. A `.orchestra/` folder appears: roadmap, work item folders, decision
   records, devlogs. That's the project's knowledge base; it's all markdown,
   all committed, all yours to read.
2. A plan forms *before* any code: a PRD (the why), then a spec (the how).
3. The agent stops and asks you something — approve the plan, pick between
   options. **That question is a gate.** Answer it in the conversation and
   the work continues. You're never bypassed.

## Working at the keyboard

The loop is always the same and the agent drives it:

```
idea → PRD [you approve] → spec [you approve] → implement (tests first) → review → merge
```

Useful things to say:

- `"where is the pipeline?"` — status from `.orchestra/` state
- `"what should we work on next?"` — milestone review
- `"approved"` / `"change X first"` — at any gate
- `"journal this session"` — writes a devlog entry

## Checking status

No dashboard — the repo is the status:

- `.orchestra/roadmap.md` — milestones and where they stand
- `.orchestra/work/<item>/` — frontmatter `status:` on prd/spec is the
  pipeline state
- `.orchestra/devlog/` — the narrative, session by session
- `git log` — everything the agent did, reviewable like any colleague's work

## Troubleshooting

| Symptom | Fix |
|---|---|
| Agent says it has no orchestra tools | Run `/mcp` in Claude Code — is the `orchestra` server connected? Is `ORCHESTRA_API_KEY` exported in *this* shell? |
| 401 from the server | Key is wrong or missing; re-export and restart the session |
