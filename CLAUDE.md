# [Project Name]

> Brief description of what this project does and who it's for.

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Backend | [e.g. FastAPI / Django / Express / Go] |
| Frontend | [e.g. Next.js / React / Vue / Svelte] |
| Database | [e.g. PostgreSQL / MySQL / MongoDB] |
| Cache | [e.g. Redis / Memcached] |
| Storage | [e.g. S3 / GCS / local filesystem] |
| Deploy | [e.g. systemd / Docker / Kubernetes / Vercel] |

## Architecture

```
[Describe high-level architecture]
Client → Nginx → Frontend (port XXXX) → Backend API (port XXXX) → Database
```

## Project Structure

```
src/
├── api/          # API endpoints
├── services/     # Business logic
├── models/       # Data models / DB schema
├── components/   # UI components (frontend)
├── lib/          # Shared utilities
└── config/       # Configuration
```

## Key Patterns

> Document patterns that are critical and non-obvious. Things Claude needs
> to know BEFORE making changes, not things it can figure out by reading code.

### Pattern: [Example — Auth Flow]
- [How auth works in this project]
- [What NOT to do]

### Pattern: [Example — Database Migrations]
- [How to create and apply migrations]
- [Critical rules — e.g. "always use SET ROLE app_user"]

### Pattern: [Example — Deployment]
- [How to deploy safely]
- [Health check endpoints]
- [Rollback procedure]

## Development

```bash
# Start development
[your dev command here]

# Run tests
[your test command here]

# Build
[your build command here]

# Deploy
[your deploy command here]
```

## Git Workflow

```
main     → production (stable)
develop  → development / staging
feature/ → new features
fix/     → bug fixes
```

- Never commit directly to main
- Deploy only from main
- Test on develop before merging to main

## Agents

> List your project agents and when to use them.
> See `.claude/agents/README.md` for how to create agents.

| Agent | When to Use |
|-------|------------|
| [agent-name] | [description] |

## Known Issues / Technical Debt

> Every temporary solution gets documented here. Invisible debt is unmanageable debt.

- [ ] [Issue description — what, why, impact]
