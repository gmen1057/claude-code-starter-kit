---
name: verification-before-completion
description: Use when about to claim work is complete or fixed — requires running verification commands and confirming output before making any success claims
---

# Verification Before Completion

## Overview

Claiming work is complete without verification is dishonesty, not efficiency.
Five minutes later it turns out TypeScript doesn't compile, a test fails,
or the service didn't start. The cost of "saved" 30 seconds — manual rollback
and a wasted evening.

**Core principle:** Evidence before claims, always.

## The Iron Law

```
NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE
```

If you haven't run the verification command **in this message**, you cannot claim it passes.

## The Gate Function

```
BEFORE claiming any status ("done", "works", "fixed"):

1. IDENTIFY: What command proves this claim?
2. RUN: Execute the FULL command (fresh, complete — not a previous run)
3. READ: Full output, exit code, failure count
4. VERIFY: Does output confirm the claim?
   - NO  → State actual status with evidence
   - YES → State claim WITH evidence
5. ONLY THEN: Make the claim

Skip any step = not verified = lying
```

## Common Failures

| Claim | Requires | Not Sufficient |
|-------|----------|----------------|
| "Types check out" | Build/typecheck → exit 0 | "I fixed it and it looks right" |
| "Tests pass" | Test command → 0 failures | Previous run, "should pass" |
| "Bug fixed" | Reproduce original symptom → passes | Code changed, "should be fine" |
| "Deploy works" | Health check → 200 OK | deploy script exited 0 |
| "Feature works" | Browser/Playwright verification | Tests passing |
| "Agent completed" | `git diff` shows actual changes | Agent reports "success" |
| "Migration applied" | Query shows new schema | Migration script exited 0 |

## Red Flags — STOP and Run Verification

Any of these expressions = you did NOT verify:

- "should work", "probably", "seems to"
- "done!", "great!", "fixed!" — **before** running the command
- "let's commit/push/deploy" — **before** build/test/typecheck
- "agent seems to have handled it" — without `git diff`
- "worked locally" — **before** running on dev/prod
- Any victory words without fresh evidence in the same message

## Rationalization Prevention

| Excuse | Reality |
|--------|---------|
| "Should work now" | RUN the verification |
| "I'm confident" | Confidence != evidence |
| "Just this once" | No exceptions |
| "Agent said success" | Verify independently via `git diff` |
| "Partial check is enough" | Partial proves nothing |
| "Takes too long to run" | 30s build is cheaper than 30min rollback |

## Special Cases

### Bug Fix
Not enough to "change code and it looks right". Need to:
1. Reproduce original symptom before fix — **record the steps**
2. Apply fix
3. Repeat same steps — symptom gone
4. Additionally: regression check — verify adjacent functionality isn't broken

### New Feature
Not enough that "tests are green". Tests verify **what's written in tests**, not that the feature works. Need to:
1. Real browser run (dev or local)
2. Happy path + at least 1 edge case
3. Mobile layout if applicable

### Agent Delegation
Agents often report "done, all good" even when actual changes are missing or wrong. Must:
1. `git status` + `git diff --stat` after agent returns
2. At minimum one `Read` of the key file the agent was supposed to change
3. Run verification (build / test / lint) on top of agent's changes

### Deploy
Not enough that deploy script exited 0. Need to:
1. `systemctl status <service>` — running, no errors
2. `curl /health` or similar — 200 OK
3. Recent logs — no crashes
4. Open main page in browser — no 500

## Project-Specific Verification Commands

> **TODO:** Fill in your project's actual commands below.

| What | Command |
|------|---------|
| Type check | `npx tsc --noEmit` / `mypy .` / `cargo check` |
| Tests | `npm test` / `pytest` / `cargo test` |
| Lint | `npm run lint` / `ruff check .` / `clippy` |
| Build | `npm run build` / `python -m build` |
| Health check | `curl -s http://localhost:PORT/health` |
| Service status | `systemctl status YOUR_SERVICE` |
| Recent logs | `journalctl -u YOUR_SERVICE -n 30 --no-pager` |

## The Bottom Line

**Verification is not optional.**

Run the command. Read the output. THEN make the claim.

This is non-negotiable.
