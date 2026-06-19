---
name: review-code
description: Structured code review before merge or when user asks for review
---

# Code review

Review against repo rules. Verify claims with evidence — do not speculate.

## Checklist

### Architecture & layering
- [ ] Feature-first layout; no cross-feature imports
- [ ] Views observe ViewModels only — no direct repository/network calls
- [ ] Repositories return `Result<T, Failure>`; errors mapped, not leaked raw
- [ ] DI via `MultiProvider` / route providers — no globals or static singletons
- [ ] go_router + `refreshListenable` for auth if applicable

### State & UI
- [ ] `ChangeNotifier` ViewModels; `notifyListeners` after state changes
- [ ] `_disposed` guard after async in ViewModels (not `mounted`)
- [ ] No business logic in `build`; `setState` only for ephemeral local UI
- [ ] Design tokens used; l10n for user strings; touch ≥48dp / ≥44pt

### Security & privacy
- [ ] No secrets in source; tokens in secure storage
- [ ] No client AI SDK calls; RLS on new Supabase tables
- [ ] No PII in logs/analytics

### Tests (required)
- [ ] Every changed code unit has matching tests per `testing.mdc`
- [ ] Fakes for ViewModels; Mockito only at I/O boundaries
- [ ] Design-system: widget + golden (light + dark) if touched

### Quality
- [ ] Minimal diff; no drive-by refactors
- [ ] `flutter analyze --fatal-infos` and `flutter test` would pass
- [ ] Stack changes documented in `docs/DECISIONS.md`

## Output format

```markdown
## Summary
<1–2 sentences>

## Blockers
- ...

## Suggestions
- ...

## Verified OK
- ...
```

## High-stakes changes

Auth, payments, migrations: recommend `doubt-review` before merge.
