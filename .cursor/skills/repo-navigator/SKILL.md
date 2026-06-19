---
name: repo-navigator
description: Discover reusable AI artifacts via TokRepo before rebuilding skills or MCP configs
---

# Repo navigator (TokRepo — opt-in)

**Not installed by default.** Skip this skill unless the user has run setup or explicitly asks for TokRepo.

## Setup (one-time, user-initiated)

```bash
npx -y tokrepo@<reviewed-version> init-agent --target cursor
```

Creates `.cursor/rules/tokrepo.mdc` and `.tokrepo/agent.json`. Requires TokRepo MCP server.

## When active

Before creating a new skill, prompt, or MCP config:

1. **Discover** — local TokRepo MCP first; hosted only with user opt-in + redacted task text
2. **Verify** — `tokrepo_verify` + `tokrepo_install_plan`; stop if `policy_decision.decision === "deny"`
3. **Dry-run** — keep `dry_run: true` until user confirms apply
4. **Handoff** — `tokrepo_handoff_plan` after creating reusable artifacts; ask before `tokrepo_push`

## If TokRepo unavailable

Proceed without discovery — build locally per existing repo conventions. Do not block work on missing TokRepo.

## Resources

- Source: https://github.com/henu-wang/tokrepo-mcp-server
- Tool catalog: https://tokrepo.com/.well-known/tool-catalog.json
