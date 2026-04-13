# Code Style Rules

> Customize this file for your project's stack and conventions.
> Delete sections that don't apply. Add your own.

## General

- Strict mode / strict typing enabled
- No `any` types (TypeScript) / no untyped functions (Python)
- No `console.log` / `print()` in production code — use structured logging
- No commented-out code — delete it, git remembers
- No magic numbers — use named constants

## Naming

| Entity | Convention | Example |
|--------|-----------|---------|
| Files (TS/JS) | kebab-case | `user-profile.ts` |
| Files (Python) | snake_case | `user_profile.py` |
| Components (React) | PascalCase | `UserProfile.tsx` |
| Functions | camelCase / snake_case | `getUserById` / `get_user_by_id` |
| Constants | UPPER_SNAKE_CASE | `MAX_RETRY_COUNT` |
| DB tables | snake_case, plural | `user_profiles` |
| DB columns | snake_case | `created_at` |

## Forbidden Patterns

- Inline styles in components (use CSS modules / Tailwind / design tokens)
- `setTimeout` / `sleep` without condition check (see `condition-based-waiting.md`)
- Catching exceptions and silently returning null on critical paths
- Nested ternaries beyond 1 level
- Functions longer than 40 lines — decompose

## Imports

- Group: stdlib -> external -> internal -> relative
- No circular imports
- No wildcard imports (`import *`)
