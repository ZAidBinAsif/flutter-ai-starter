# Agent Evals

These are structural regression tests for expected agent output. They do not call an LLM in CI.

Each scenario points at a fixture that represents acceptable output for a common agent task. The runner checks expected files and forbidden imports/tokens:

```bash
dart run tool/run_evals.dart
```
