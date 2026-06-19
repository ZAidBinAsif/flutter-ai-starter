# Contributing

Thanks for improving this starter.

## Development

Run the full gate before opening a PR:

```bash
dart run tool/verify.dart
```

## Pull Requests

- Keep changes focused.
- Add or update tests for changed code.
- Update `docs/DECISIONS.md` for architecture, dependency, or backend changes.
- Update `docs/QUALIFIED_AGENT_CONTRACT.md` when changing rules or skills.
- Do not commit secrets, real `env/*.json`, signing keys, or service role keys.

## Agent Guidance Changes

Treat `.cursor/rules/`, `.cursor/skills/`, `AGENTS.md`, and `docs/agent-guides/` like production code. They must stay concise, scoped, and verified by `tool/lint_agent_docs.dart`.
