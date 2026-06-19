# AGENTS.md

Agent-native Flutter starter. Keep changes minimal, verified, and aligned with the repository contract.

## First Read

1. `docs/ARCHITECTURE.md` for stack, folders, and boundaries.
2. `docs/CONVENTIONS.md` for style, commits, and context rules.
3. `docs/DECISIONS.md` before changing architecture or dependencies.
4. Relevant `context/` files before domain or project-specific work.

## Verify

Run the single gate before calling work done:

```bash
dart run tool/verify.dart
```

This runs format, analyze, build_runner, tests with coverage, coverage threshold, integration smoke, agent-doc lint, and evals when those tools exist.

## Stack Rules

- Flutter stable, Dart 3.x, feature-first MVVM.
- State and DI: `provider` + `ChangeNotifier` ViewModels.
- Routing: `go_router`.
- Models/errors: `freezed` + `json_serializable`; repositories return `Future<Result<T, Failure>>`.
- No Riverpod, GetX, GetIt, Bloc, or client AI SDKs without user approval and a dated ADR.

## Load Guides On Demand

- `docs/agent-guides/stack.md` for MVVM, provider, routing, and data boundaries.
- `docs/agent-guides/testing.md` for unit/widget/golden/integration expectations.
- `docs/agent-guides/security.md` for secrets, logging, Supabase, and AI calls.
- `docs/BACKEND.md` when enabling Supabase.
- `docs/QUALIFIED_AGENT_CONTRACT.md` when changing rules, skills, or enforcement.

## Skills

Load one primary skill from `.cursor/skills/<name>/SKILL.md` when it matches the task. Chain only when the primary skill says to.

- `plan-feature` for non-trivial features or refactors.
- `flutter-implement` for app code.
- `implement-tdd` for red-green-refactor slices.
- `flutter-component` for design-system components.
- `grind-until-green` for analyze/test/build failures.
- `review-code` for reviews.
- `doubt-review` for auth, payments, migrations, deletion, or irreversible choices.
- `fix-dependencies`, `generate-mocks`, `write-commit`, `write-readme`, `save-context`, `monitor-terminal`, `suggest-rule`, `repo-navigator` as needed.

## Operating Norms

- Do not edit unrelated files or revert user changes.
- Ask before adding new rules or skills.
- Save durable research in `context/`; save architecture decisions in `docs/DECISIONS.md`.
- After touching code, update tests required by `.cursor/rules/testing.mdc`.
