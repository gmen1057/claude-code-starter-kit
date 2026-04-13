# Project Agents

Place your project-specific agent definitions here as `.md` files.

## What Are Agents?

Agents are specialized Claude Code personas with deep knowledge of a specific
area of your project. When Claude encounters a task in that area, it delegates
to the agent — which has all the context pre-loaded.

## When to Create Agents

Create agents when:
- A part of your codebase has complex rules that are easy to violate
- You find yourself repeating the same context in every conversation
- A workflow has multiple steps that Claude keeps getting wrong

## Example Agent Structure

```markdown
# Backend Agent

## Scope
All code in `src/api/`, `src/services/`, `src/models/`.

## Tech Stack
- FastAPI 0.100+ with async endpoints
- PostgreSQL via asyncpg
- Pydantic v2 for validation

## Key Patterns
- All endpoints must have `response_model` parameter
- Database queries use parameterized queries only
- Auth via Bearer token, validated in middleware

## Common Tasks
- Adding a new API endpoint: [steps]
- Adding a new database table: [steps]
- Modifying auth logic: [steps and warnings]
```

## Recommended Agents by Project Type

**Web app (fullstack):**
- `backend.md` — API, database, auth, business logic
- `frontend.md` — components, state management, design system
- `deploy.md` — deployment, CI/CD, monitoring

**Mobile app:**
- `native.md` — platform-specific code, native APIs
- `shared.md` — shared business logic

**API service:**
- `api.md` — endpoints, validation, auth
- `data.md` — database, migrations, queries
