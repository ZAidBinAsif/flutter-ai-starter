---
name: doubt-review
description: Adversarial fresh-context review for high-stakes irreversible decisions
---

# Doubt review

Challenge non-trivial decisions **before** they ship. Complements `review-code` (post-hoc PR review).

See `AGENTS.md` — normal work is one agent; this skill allows **one** separate reviewer (fresh context), not a simulated team.

## When to use

- Auth, payments, migrations, data deletion
- Architectural or security decisions under uncertainty
- Irreversible blast radius (prod deploy, public API, RLS changes)

## When NOT to use

- Formatting, renames, obvious one-liners
- User asked for speed over verification

## Process

```
1. CLAIM    — state the decision + why it matters (2–3 lines)
2. EXTRACT  — smallest artifact (diff, function, proposal) + contract (what must hold)
3. DOUBT    — fresh-context adversarial review (see below)
4. RECONCILE — classify each finding: contract misread / actionable / trade-off / noise
5. STOP     — trivial findings only, 3 cycles max, or user says ship
```

### Step 3 — Cursor implementation

Spawn **one** Task subagent (`readonly: true`) with this prompt only — no session history, no CLAIM:

```
Adversarial review. Find what is wrong with this artifact.
Assume the author is overconfident. Look for:
- Unstated assumptions
- Edge cases not handled
- Hidden coupling or shared state
- Failure modes under unexpected input
- Violations of repo rules (AGENTS.md, architecture.mdc, security.mdc)

Do NOT validate. Find issues, or state explicitly that none found after thorough examination.

ARTIFACT: <paste>
CONTRACT: <paste constraints>
```

Do **not** pass your CLAIM or reasoning — that biases agreement.

If subagents are unavailable: ask the user to review, or run degraded self-questioning (flag as degraded — not fresh context).

### Reconcile

You remain the implementer. Classify findings; fix actionable items; document accepted trade-offs.

## Red flags

- Skipping doubt on migrations/auth then reviewing only at PR time
- Passing CLAIM to the reviewer
- More than 3 cycles without escalating to user
- Using doubt for trivial changes

## Related

- `review-code` — finished artifact checklist
- `implement-tdd` — failing test satisfies doubt for behavioral claims
- `.cursor/rules/security.mdc` — auth, tokens, RLS
