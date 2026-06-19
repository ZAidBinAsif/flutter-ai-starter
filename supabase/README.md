# Optional Supabase Module

The base app runs without a backend. Enable Supabase only when a project needs hosted auth, database, storage, or Edge Functions.

## Enable Supabase

1. Add a dated ADR in `docs/DECISIONS.md`.
2. Install dependencies:

   ```bash
   flutter pub add supabase_flutter dio
   ```

3. Copy `supabase/config.toml.example` to `supabase/config.toml`.
4. Add public client values to `env/dev.json`:

   ```json
   {
     "SUPABASE_URL": "https://project-ref.supabase.co",
     "SUPABASE_ANON_KEY": "public-anon-key"
   }
   ```

5. Inject `SupabaseClient` in `lib/app/dependencies.dart`.
6. Access Supabase only through feature `data/services/` and repositories.
7. Keep service role keys in Edge Functions only.
8. Run migrations and pgTAP tests locally before remote deploy.

## Security Defaults

- Enable RLS in the same migration that creates each table.
- Policies must bind rows to `auth.uid()`.
- Tests should cover owner allowed, other user denied, anon denied.
- Edge Functions must verify JWTs and avoid logging PII.
