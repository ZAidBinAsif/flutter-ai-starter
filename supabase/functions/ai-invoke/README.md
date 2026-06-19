# `ai-invoke` Edge Function Pattern

Use an Edge Function for AI calls. Do not call model SDKs from Flutter.

## Contract

- Verify the user JWT before doing work.
- Validate request bodies with a schema.
- Rate limit per user.
- Return typed JSON:

  ```json
  { "ok": true, "data": {} }
  ```

  or

  ```json
  { "ok": false, "code": "rate_limited", "message": "Try again later." }
  ```

- Do not log user content, prompts, completions, uploads, emails, or tokens.
- Store provider API keys as function secrets only.
