# Flutter AI Starter

[![CI](https://github.com/ZAidBinAsif/flutter-ai-starter/actions/workflows/ci.yml/badge.svg)](https://github.com/ZAidBinAsif/flutter-ai-starter/actions/workflows/ci.yml)

**Flutter starter template for AI coding agents** — a runnable app, Cursor rules, task-specific skills, and CI that verifies both code and agent guidance.

Clone once, point Cursor or Claude at `AGENTS.md`, and ship features with **provider**, **go_router**, and feature-first **MVVM** aligned to [Flutter's official app architecture](https://docs.flutter.dev/app-architecture).

> **Keywords:** flutter template · flutter boilerplate · cursor rules · AI agents · MVVM · provider · go_router · agent-native · qualified agent contract

## Why This Exists

Most Flutter starters ship code. Most agent repos ship instructions. This repo ships **both**, plus a [**Qualified Agent Contract**](docs/QUALIFIED_AGENT_CONTRACT.md) that maps rules to automated checks — so agents and humans stay aligned.

| You get | Typical Flutter starter | Rules-only repo (e.g. [flutter-ai-rules](https://github.com/evanca/flutter-ai-rules)) |
|---|---|---|
| Runnable app + tests | Yes | No |
| Cursor rules + skills | Sometimes | Yes |
| CI-enforced agent contract | No | No |
| Structural agent evals | No | No |
| Opinionated stack (provider, not Riverpod) | Varies | N/A |

## Quick Start

```bash
git clone https://github.com/ZAidBinAsif/flutter-ai-starter.git my_app
cd my_app
flutter pub get
dart run tool/verify.dart
flutter run
```

After cloning, rename for your product: update `pubspec.yaml` (`name`), platform bundle IDs, and replace `context/project.md` with your product brief.

## Stack

- Flutter stable and Dart 3.x
- [`provider`](https://pub.dev/packages/provider) + `ChangeNotifier` ViewModels ([Flutter recommended](https://docs.flutter.dev/app-architecture/case-study))
- [`go_router`](https://pub.dev/packages/go_router)
- [`freezed`](https://pub.dev/packages/freezed) + `json_serializable`
- Feature-first MVVM
- Optional Supabase module with RLS and pgTAP templates

## What's Included

| Layer | Path |
|---|---|
| Runnable app | `lib/`, `test/`, `integration_test/` |
| Agent router | `AGENTS.md` |
| Cursor rules | `.cursor/rules/` |
| Cursor skills | `.cursor/skills/` |
| Qualified Agent Contract | `docs/QUALIFIED_AGENT_CONTRACT.md` |
| Agent evals | `evals/` |
| Feature Mason brick | `bricks/feature/` |
| Optional backend | `supabase/`, `docs/BACKEND.md` |

## Verification

`dart run tool/verify.dart` runs:

- format check
- analyzer with fatal infos
- `build_runner`
- widget, unit, and golden tests with coverage floor
- desktop integration smoke
- agent-doc lint
- structural agent evals

## Related Projects

Helpful repos in the same space — pick what fits your workflow:

| Project | Stars | Best for |
|---|---:|---|
| [**evanca/flutter-ai-rules**](https://github.com/evanca/flutter-ai-rules) | 500+ | Modular Cursor/Windsurf rules and skills to copy into any project |
| [**Arjun544/flutter_init**](https://github.com/Arjun544/flutter_init) | 180+ | Web wizard that generates a zipped Flutter app (Riverpod, Bloc, Clean, etc.) |
| [**Flutter official AI rules**](https://docs.flutter.dev/ai/ai-rules) | — | Generic `AGENTS.md` / rules template from the Flutter team |
| [**abhinav503/flutter-agentic**](https://github.com/abhinav503/flutter-agentic) | — | Full sample app with agent rules (BLoC stack) |
| **This repo** | — | **Clone-and-build** base with runnable app, skills, QAC, evals, and CI gate |

**Use this repo when** you want one opinionated, agent-native Flutter base with enforcement — not a rules snippet pack or a codegen wizard.

### Suggested GitHub topics

When forking or starring, these topics help others discover agent-native Flutter templates:

`flutter` · `flutter-template` · `flutter-starter` · `dart` · `mvvm` · `provider` · `go-router` · `cursor` · `cursor-rules` · `cursor-ai` · `ai-agents` · `ai-coding` · `agentic-coding` · `boilerplate`

## Documentation

- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md)
- [`docs/CONVENTIONS.md`](docs/CONVENTIONS.md)
- [`docs/DECISIONS.md`](docs/DECISIONS.md)
- [`docs/DESIGN.md`](docs/DESIGN.md)
- [`docs/BACKEND.md`](docs/BACKEND.md)
- [`docs/agent-guides/`](docs/agent-guides/)

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md). Issues and PRs welcome.

## License

MIT — see [`LICENSE`](LICENSE).
