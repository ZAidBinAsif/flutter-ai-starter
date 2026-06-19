# Design system

Component catalog and design decisions for this project. Tokens and rules live in `.cursor/rules/design-system.mdc`.

## Components

| Component | File | Notes |
|---|---|---|
| `AppButton` | `lib/design_system/components/app_button.dart` | Filled button with semantics, disabled state, widget test, and light/dark golden |

## Tokens

Defined in `lib/design_system/tokens/` — `colors`, `typography`, `spacing`, `radii`, `sizes`, `durations`.

Features must not use raw hex, sizes, or durations — always import tokens.

## Adding a component

Use the `flutter-component` skill. Document new components in the table above.
