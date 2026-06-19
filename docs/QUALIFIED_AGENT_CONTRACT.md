---
contract: qualified-agent-contract
version: 1
---

# Qualified Agent Contract

Every agent-facing rule must map to an automated check. If a rule cannot be automated yet, mark it as `manual:<reason>` and keep the list short.

| ID | Rule source | Contract | Enforcement |
|---|---|---|---|
| QAC-001 | `.cursor/rules/architecture.mdc` | Feature repositories return `Future<Result<T, Failure>>`. | `tool/lint_architecture.dart` |
| QAC-002 | `.cursor/rules/state-management.mdc` | Riverpod, GetX, GetIt, and Bloc imports are forbidden by default. | `tool/banned_imports.dart` |
| QAC-003 | `.cursor/rules/security.mdc` | App code must not use `print()`. | `tool/banned_imports.dart` |
| QAC-004 | `.cursor/rules/design-system.mdc` | Feature presentation code must not use raw hex colors. | `tool/lint_tokens.dart` |
| QAC-005 | `.cursor/rules/testing.mdc` | The verifier enforces format, analyze, codegen, coverage, Flutter tests, and integration smoke. | `tool/verify.dart` |
| QAC-006 | `AGENTS.md` | The root agent file stays a concise router. | `tool/lint_agent_docs.dart` |
| QAC-007 | `.cursor/skills/doubt-review/SKILL.md` | High-stakes changes require explicit adversarial review. | `.github/PULL_REQUEST_TEMPLATE.md` |

## Updating This Contract

When adding or changing rules, update this file and add or adjust enforcement in the same PR. `test/tool/qac_test.dart` fails if a contract row points at a missing enforcement artifact.
