---
name: implement-tdd
description: Test-driven development with red-green-refactor vertical slices for Flutter/Dart
---

# Test-Driven Development

Follow `.cursor/rules/testing.mdc` for required coverage. All new/changed code needs tests.

## Philosophy

Tests verify **behavior through public interfaces**, not implementation details.

- **Good:** "ViewModel shows error when repository returns network failure"
- **Bad:** testing private methods, mocking internal collaborators, asserting private fields

See [tests.md](tests.md) for Flutter/Dart examples and [mocking.md](mocking.md) for fake vs Mockito guidance.

## Anti-pattern: horizontal slices

Do **not** write all tests then all implementation.

```
WRONG:  RED test1..5  →  GREEN impl1..5
RIGHT:  RED test1 → GREEN impl1 → RED test2 → GREEN impl2 → ...
```

## Workflow

### 1. Planning

Read `context/` and `docs/DECISIONS.md` for domain vocabulary and ADRs.

Before code:
- [ ] Confirm public interfaces and behaviors to test (prioritize with user if unclear)
- [ ] List behaviors — not implementation steps
- [ ] Get user approval on the plan when scope is large

### 2. Tracer bullet

```
RED:   one test, one behavior → fails
GREEN: minimal code → passes
```

### 3. Incremental loop

One test at a time. Only enough code to pass the current test. No speculative features.

### 4. Refactor

Only after GREEN. Extract duplication; run tests after each refactor step. **Never refactor while RED.**

## Per-cycle checklist

```
[ ] Test describes observable behavior
[ ] Test uses public API only
[ ] Test would survive internal refactor
[ ] Code is minimal for this test
[ ] Matching test type from testing.mdc table (unit / widget / golden)
```

## Flutter specifics

| Layer | TDD entry point |
|---|---|
| Repository | Unit test with Mockito dio/Supabase client |
| ViewModel | Unit test with fake repository |
| Widget / screen | Widget test; golden for design-system |
| Critical flow | `integration_test` after unit/widget green |

Chain `grind-until-green` when the slice is done.
