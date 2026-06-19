# Backend

The starter is backend-agnostic by default. Use `supabase/` only when the cloned project needs hosted auth, database, storage, or Edge Functions.

## Enable Supabase

1. Add a dated ADR in `docs/DECISIONS.md`.
2. Add dependencies:

   ```bash
   flutter pub add supabase_flutter dio
   ```

3. Copy `supabase/config.toml.example` to `supabase/config.toml`.
4. Add public values to `env/dev.json`; never commit the real file.
5. Register `SupabaseClient` in `lib/app/dependencies.dart`.
6. Wrap each data source in `lib/features/<feature>/data/services/`.
7. Return `Future<Result<T, Failure>>` from repositories.
8. Run local migrations and pgTAP RLS tests before deploying.

## Client Boundary

Flutter code must not use `Supabase.instance.client` from widgets or ViewModels. Inject the client through provider and keep raw Supabase calls inside data services.

## AI Calls

Flutter must not call model vendors directly. Use `supabase/functions/ai-invoke/` as the pattern for JWT verification, request validation, rate limits, typed responses, and PII-safe logs.
