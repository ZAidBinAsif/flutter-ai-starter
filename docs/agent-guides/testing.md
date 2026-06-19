# Agent Guide: Testing

Use this guide when adding or changing code under `lib/`.

## Required Coverage

| Code unit | Test |
|---|---|
| Pure function / mapper / util | Unit test |
| Repository | Unit test with fake service or mocked external client |
| ViewModel | Unit test with fake repository |
| Design-system component | Widget test + light/dark golden |
| Screen | Widget happy path + one error path |
| Critical flow | `integration_test/` smoke or flow test |

## Rules

- Test behavior through public APIs, not private methods.
- Prefer hand-written fakes for code owned by this repo.
- Use Mockito only at external I/O boundaries.
- Do not use `skip: true` without documenting why.
- Never hit prod Supabase or external AI APIs in tests.

## Verification

Run:

```bash
dart run tool/verify.dart
```

The verifier enforces formatting, analyzer infos, codegen, coverage, Flutter tests, and integration smoke.
