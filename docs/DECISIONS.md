# Decisions

ADR-lite log. Append dated entries when making architectural or stack choices.

## 2026-06-20 — Backend-agnostic base with optional Supabase

**Decision:** The open-source base app runs offline by default. Supabase lives in an optional `supabase/` module with templates for RLS migrations, pgTAP tests, and Edge Function guidance.

**Why:**
- Keeps the starter cloneable and runnable without external accounts or secrets.
- Preserves the company Supabase path for projects that need auth, database, storage, or AI Edge Functions.
- Makes backend adoption explicit through `docs/BACKEND.md` and a project-specific ADR.

**Alternatives considered:**
- Supabase wired by default — rejected for OSS reach and zero-secret quickstart.
- No backend guidance — rejected because company apps often need Supabase and RLS guardrails.

---

## 2026-06-20 — Default stack (provider + ChangeNotifier + go_router + feature MVVM)

**Decision:** Company Flutter apps use **`package:provider`** with **`ChangeNotifier` ViewModels**, go_router, freezed, and feature-first MVVM. Supabase + dio when backend is enabled. **No Riverpod.**

**Why:**
- Matches [Flutter's official app architecture](https://docs.flutter.dev/app-architecture) and [DI case study](https://docs.flutter.dev/app-architecture/case-study/dependency-injection).
- Provider + ChangeNotifier scales to large apps in Google's Compass reference architecture.
- ViewModels unit-test cleanly with fake repositories — no code generation required for state.
- Simpler onboarding: one state/DI package aligned with Flutter docs.

**Alternatives considered:**
- **Riverpod 3 + codegen** — rejected for company base repo to stay aligned with Flutter official guidance; less codegen surface (freezed only).
- **Bloc/Cubit** — valid for enterprise audit trails; adopt per project via new ADR if needed.
- **GetX / GetIt** — not for new company projects.

**Per-project overrides:** New dated entry here + update `docs/ARCHITECTURE.md`.

---

## Template

```markdown
## YYYY-MM-DD — Title

**Decision:** …
**Why:** …
**Alternatives considered:** …
```
