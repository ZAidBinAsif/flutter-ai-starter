# Conventions

## Git

- Conventional commits — use the `write-commit` skill when drafting messages
- One logical change per commit

## Code

- Match existing naming and import style in the repo
- Minimal diffs — no drive-by refactors
- Run format, analyze, and tests before marking work done:

```bash
dart format --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test
```

## Context

| Save here | When |
|---|---|
| `docs/DECISIONS.md` | Stack / architecture ADRs |
| `context/{topic}.md` | Research, spikes, domain notes |
| `context/project.md` | Project identity and constraints |

Load `context/` when relevant at session start.
