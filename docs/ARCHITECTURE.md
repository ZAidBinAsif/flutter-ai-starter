# Architecture

Clone this repo, rename for your app, then fill in project-specific values below.

## Stack (Flutter official default)

| Layer | Choice | Notes |
|---|---|---|
| Mobile | Flutter stable | Pin SDK in `pubspec.yaml` per project |
| State & DI | **`provider`** + **`ChangeNotifier`** | [Flutter recommendation](https://docs.flutter.dev/app-architecture/recommendations) |
| Routing | go_router | Declarative routes |
| Models | freezed + json_serializable | Sealed classes for errors/states |
| Backend | Supabase + dio | Optional per project |
| Local | hive_ce, flutter_secure_storage | |

**We do not use Riverpod** in company projects. `build_runner` is for codegen only — freezed, json_serializable, and Mockito mocks.

## Pattern: feature-first MVVM

Aligned with [Flutter's app architecture guide](https://docs.flutter.dev/app-architecture):

```
features/<feature>/
  presentation/   screens, widgets, view_models (ChangeNotifier)
  domain/         use cases, entities          ← optional
  data/           repositories, services, models
```

- **ViewModels** extend `ChangeNotifier` — views call `context.watch` / `context.read`
- **DI** via `MultiProvider` in `app/dependencies.dart`
- **Services** — one data source each; **repositories** orchestrate above them

### When to use `domain/`

| Skip domain | Add domain |
|---|---|
| Single repository call per screen | Multi-step workflows |
| No shared business rules | Shared validation across features |
| Simple CRUD screens | Testable business logic without UI |

If you omit domain for the whole app, note it in `docs/DECISIONS.md`.

## Folder layout

```
lib/
  main.dart         entrypoint — calls bootstrap(), then runApp
  bootstrap.dart    binding init, zone/error handling, flavor setup
  app/              app.dart, router.dart, dependencies.dart, theme.dart
  core/             config, errors, network, logging
  design_system/    tokens, components
  features/<name>/  data, domain (optional), presentation
  services/         analytics, crash
  l10n/
```

Full rules: `.cursor/rules/architecture.mdc`, `state-management.mdc`

Feature `data/services/` wrap feature data sources such as local stores, REST resources, or Supabase tables. Root `lib/services/` is only for cross-cutting app services such as analytics, crash reporting, and push notifications.

## Repository results (`Result<T, Failure>`)

Repositories return **`Future<Result<T, Failure>>`** — never throw raw exceptions to presentation.

Implement in `lib/core/errors/`:

```dart
// lib/core/errors/result.dart
sealed class Result<T, F> {
  const Result();
}

final class Success<T, F> extends Result<T, F> {
  const Success(this.value);
  final T value;
}

final class Err<T, F> extends Result<T, F> {
  const Err(this.failure);
  final F failure;
}
```

```dart
// lib/core/errors/failure.dart — freezed sealed union
@freezed
sealed class Failure with _$Failure {
  const factory Failure.network({required String message}) = NetworkFailure;
  const factory Failure.notFound() = NotFoundFailure;
  // ...
}
```

ViewModels map `Failure` to user-facing messages (via l10n). See `.cursor/rules/api-integration.mdc`.

## Routing (go_router + provider)

- Inject repos/ViewModels in route builders with `context.read()`
- Auth redirect via `refreshListenable` on a `ChangeNotifier` (e.g. `AuthViewModel`)
- Use `context.go()` / `context.push()`

## Official Flutter vs our stack

| Flutter docs | Our repo |
|---|---|
| provider + ChangeNotifier | Same |
| Feature-first MVVM | Same |
| go_router (case study) | Same |
| freezed, Supabase | Company additions |

## Boundaries

- Widgets never call network/DB directly
- ViewModels never expose repositories to views
- Stack changes → `docs/DECISIONS.md`

Rationale: `docs/DECISIONS.md`
