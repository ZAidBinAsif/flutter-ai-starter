# Security Policy

## Reporting

Please report vulnerabilities privately via [GitHub Security Advisories](https://github.com/ZAidBinAsif/flutter-ai-starter/security/advisories/new). Do not open public issues for active vulnerabilities.

## Supported Scope

Security reports are in scope when they affect:

- secret handling
- generated Flutter client defaults
- Supabase RLS or Edge Function templates
- CI workflows
- agent rules that could cause insecure code generation

## Secrets

Never commit real `env/*.json`, signing credentials, API keys, service role keys, tokens, or production database URLs.

Only `.json.example` templates belong in source.
