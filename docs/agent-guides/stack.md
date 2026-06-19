# Agent Guide: Stack

Use this guide when adding or changing app code.

## Architecture

- Organize code feature-first under `lib/features/<feature>/`.
- Use MVVM: screens/widgets observe `ChangeNotifier` ViewModels.
- Inject services and repositories with `Provider`; inject ViewModels with `ChangeNotifierProvider`.
- Keep screen-scoped ViewModels in route builders unless state is app-wide.
- Place cross-cutting app services in `lib/services/`; place feature data sources in `lib/features/<feature>/data/services/`.

## Data Boundary

- Services wrap one data source and do not own UI state.
- Repositories orchestrate services and return `Future<Result<T, Failure>>`.
- ViewModels map failures into UI state; widgets do not import `data/`.
- Repositories must not depend on other repositories.

## Routing

- Define routes in `lib/app/router.dart`.
- Use `context.go()` and `context.push()`, not raw `Navigator`.
- For auth, pass a `ChangeNotifier` or `Listenable` to `GoRouter.refreshListenable`.

## UI

- Use design tokens from `lib/design_system/tokens/`.
- User-facing strings come from `lib/l10n/*.arb`.
- Interactive widgets need semantics and at least a 48dp touch target.
