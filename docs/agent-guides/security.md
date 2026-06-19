# Agent Guide: Security

Use this guide when touching config, logging, backend, auth, storage, or AI calls.

## Secrets

- Commit only `env/*.json.example` files.
- Never commit real `env/*.json`, API keys, service role keys, or signing credentials.
- Load app values with `--dart-define-from-file=env/<flavor>.json`.

## Logging

- Use `lib/core/logging/app_logger.dart`.
- Do not use `print()`.
- Never log tokens, emails, user content, prompts, completions, uploads, or raw PII.

## Backend

- The default app is backend-agnostic.
- Enable Supabase only through `docs/BACKEND.md` and a dated ADR.
- Client code must access Supabase through feature repositories and services.
- Service role keys belong only in backend functions, never in Flutter.

## AI

- Do not call OpenAI, Gemini, Anthropic, or other model SDKs from the client.
- Route AI work through a backend function with auth, rate limits, typed responses, and PII-safe logs.

## High-Stakes Changes

Use `doubt-review` before auth, payments, migrations, account deletion, or irreversible data changes.
