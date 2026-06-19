---
name: save-context
description: Persist research and decisions to context/ across sessions
---

# Saving Workspace Context

Build institutional memory in this repo's paths only.

## At session start

1. Read `context/` — files relevant to the current task
2. Read `context/project.md` if it exists (project identity)
3. Read `docs/DECISIONS.md` for stack/architecture ADRs
4. Read `docs/ARCHITECTURE.md` when touching app structure

## Where to save

| Signal | Location |
|---|---|
| Stack / architecture decision | `docs/DECISIONS.md` (dated ADR) |
| Research, spikes, domain notes | `context/{topic-slug}.md` (dated entries) |
| Project identity (what/who/constraints) | `context/project.md` |
| New component catalog entry | `docs/DESIGN.md` |
| Repeatable workflow | New skill in `.cursor/skills/` (ask first) |
| Persistent code constraint | New rule in `.cursor/rules/` (ask first) |

Link from `context/` to ADRs — do not duplicate.

## How to save

- **Don't ask permission** for small `context/` appends — mention what you saved
- **Do ask permission** before new skills or rules
- **Append** with dated entries (newest first); don't overwrite history

## Context file format

```markdown
# {Topic}

## {Date} — {Brief title}

{What was learned or decided}
```

## End of session

Save anything painful to redo: research, discovered patterns, deferred decisions.

## Rules

- Keep files scannable; date entries that accumulate
- Don't save trivial re-derivable facts
- Check existing files before creating duplicates
