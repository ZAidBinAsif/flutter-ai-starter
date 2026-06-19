---
name: flutter-component
description: Create a reusable design-system component in lib/design_system/components/. Covers tokens, variants, accessibility, widget tests, and golden tests (light + dark).
---

# Create a design-system component

Use when adding or promoting a reusable UI primitive (button, chip, card, modal, etc.).

Read an existing component in `lib/design_system/components/` first and match its patterns.

## Conventions

- **Imports:** relative from `../tokens/` and siblings — not package self-imports
- **Colors:** token classes (e.g. `AppColors.*`) — no raw hex in components
- **Text:** `Theme.of(context).textTheme` — wired by app theme
- **Spacing/radii/sizes/durations:** from token files only
- **Icons:** project icon set — not raw `Icons.*`
- **Variants:** separate `*_variant.dart` when needed
- **Tappable:** `Material` + `InkWell`; **static:** `DecoratedBox`; always `Semantics`

## File layout

```
lib/design_system/components/
  <prefix>_<name>.dart
  <prefix>_<name>_variant.dart          # if variants

test/design_system/components/
  <prefix>_<name>_test.dart
  <prefix>_<name>_golden_test.dart       # light + dark — required
```

Use the same `<prefix>` as existing components (e.g. `app_button.dart` → `AppButton`).

## Required behaviors

- All visual values from tokens
- Light + dark via shared `AppTheme` — no hardcoded brightness
- `semanticLabel` param with fallback to visible label
- Disabled state obvious visually + in semantics
- Touch targets ≥48dp (Material) / ≥44pt (Cupertino)
- Respect `MediaQuery.disableAnimationsOf(context)`

## Widget test minimum

- Renders label/content
- Calls `onTap` when tappable
- Semantics reflect selected/disabled/semanticLabel

## Golden test

- One golden per meaningful state × theme (light, dark)

## After creating

- Document in `docs/DESIGN.md` (component table)
- Features import the component — component must not know feature data

## Anti-patterns

- Inline hex, sizes, radii, durations
- Network or state access inside design-system widgets
- Missing golden test, semantics, or dark mode
- Touch target below ≥48dp (Material) / ≥44pt (Cupertino) minimum
