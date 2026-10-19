# {{PROJECT_NAME}}

{{IDEA}}

## Workflow: Orchestra (required)

`.orchestra/` is the agent knowledge base. Before starting non-trivial work, read
`.orchestra/README.md`, `.orchestra/roadmap.md` and the relevant ADRs.

- Each work item in `.orchestra/work/<item>/` has an approved PRD before its spec, and an
  approved spec (with scenarios) before any code. A human approves each, and nothing moves
  without that approval.
- When the `orchestra` MCP server is connected, use it. Call `orchestra_list_skills`, then
  `orchestra_get_skill` for the activity (PRD, spec, gherkin, implement, review, merge) and
  follow that playbook. Get the approval steps from `orchestra_get_gates`, and record each
  session with `orchestra_devlog_entry` (write the file it returns). When it isn't connected,
  use the templates in `.orchestra/work/TEMPLATES/`.
- Record significant decisions as ADRs in `.orchestra/adr/`, numbered after the last one.

## Hard Rules

The project's non-negotiable conventions. Keep this list short and real; every rule here
costs every future session. Delete the examples and write the ones that hold for this
project. Good rules are the "why, not what" kind — the workflow already covers *what* and
*how*.

- **Generated files are never edited by hand.** If a project file is generated from a source
  (XcodeGen `project.yml`, a lockfile, a schema), edit the source and regenerate. Never edit
  the generated output in the tool's UI — it's silently lost on the next generate.
- **No magic numbers / no scattered config.** All layout, threshold, and environment values
  live in one named config location, never as literals in view or business logic.
- **Code comments explain why, not what.** The commit, spec and ADR cover *what* and *how*;
  an inline comment exists to record *why this approach over the alternative*, a workaround
  for a framework bug, or a business rule baked into a conditional.
- **"Done means" is defined below and is not negotiable.** A work item is not closed until
  every item in that checklist passes.

## Architecture

- [ADR-000: The Score](.orchestra/adr/ADR-000-the-score.md)
<!-- Add one index line per ADR as they are written. -->

## Commands

```sh
# the commands a contributor needs: install, build, test, lint, run
```

**Done means:** <!-- the checklist that must pass before a work item closes: tests pass,
builds clean, no lint errors, no warnings, nothing left running. -->

## Conventions

<!-- Identifiers, signing team, where secrets live and the rule that they're never committed,
language strictness/concurrency level, and any other standing rules. -->
