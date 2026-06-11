# Nexlayer — reminder-app

<!-- nexlayer:meta version=1 analyzed=2026-06-11T18:03:31Z repo=https://github.com/KatieHarris2397/reminder-app branch=main -->

> **For AI agents (Claude Code, Cursor, Gemini CLI, Copilot):**
> This file is the **project context** for this Nexlayer deployment — tech stack, env vars, secrets, live URL.
> For full platform detail (nexlayer.yaml schema, Dockerfile rules, CI/CD, task recipes) read **`nexlayer.skills`** in this repo.
>
> **Critical rules (full detail in `nexlayer.skills`):**
> - Inter-pod refs: `${podName:port}` only — never `localhost` or bare hostnames
> - Docker Hub images: prefix with `mirror.gcr.io/library/` — bare tags fail on the cluster
> - Secrets: set in the Nexlayer dashboard — never commit to `nexlayer.yaml` or Dockerfile
>
> **This file:** `agent-managed` sections update automatically. `user-editable` sections (Local Development Setup, Nexlayer Deployment Plan, Build Notes) are yours — preserved across re-analysis.

## Project Summary
<!-- nexlayer:section agent-managed=project_summary -->
A full-stack reminder application that integrates with Vapi AI to provide automated voice call reminders. It features a Next.js frontend for reminder management and a FastAPI backend for scheduling and call orchestration.
<!-- nexlayer:end -->

## Technology Stack
<!-- nexlayer:section agent-managed=tech_stack -->
| Name | Kind | Version | Detected From |
|------|------|---------|---------------|
| Next.js | framework | 14 | README.md |
| FastAPI | framework | 0.109 | README.md |
| Python | language | 3.13 | README.md |
| TypeScript | language | 5.4 | README.md |
| SQLAlchemy | tool | unknown | README.md |
| Tailwind CSS | framework | 3.4 | README.md |
<!-- nexlayer:end -->

## Repository Structure
<!-- nexlayer:section agent-managed=structure_map -->
- frontend/ — Next.js application for reminder dashboard and management
- backend/app/main.py — FastAPI application entry point
- backend/app/database.py — SQLAlchemy configuration and session management
- backend/app/models.py — Database schema definitions
- backend/app/routers/ — API route handlers for reminder operations
<!-- nexlayer:end -->

## External Services Required
<!-- nexlayer:section agent-managed=external_deps -->
Services that must be configured separately (not deployed by Nexlayer):

- Vapi AI API (for voice call automation)
<!-- nexlayer:end -->

## Local Development Setup
<!-- nexlayer:section user-editable=local_setup -->
### Prerequisites

- Node.js >= 18
- Python >= 3.13
- PostgreSQL

### Environment variables

Copy `.env.example` to `.env.local` and fill in:

```
DATABASE_URL=postgresql://user:password@localhost:5432/reminders
VAPI_API_KEY=your_vapi_key
BACKEND_URL=http://localhost:8000
```

### Steps

1. `cd backend && pip install -r requirements.txt` — Install Python dependencies
2. `cd backend && uvicorn app.main:app --reload` — Start FastAPI backend on port 8000
3. `cd frontend && npm install` — Install Node dependencies
4. `cd frontend && npm run dev` — Start Next.js frontend on port 3000

<!-- nexlayer:end -->

## Nexlayer Setup
<!-- nexlayer:section agent-managed=nexlayer_setup -->
### nexlayer.yaml

```yaml
application:
  name: warm-drift-reminder-app
  pods:
    - name: app
      image: "# filled by pipeline"
      path: /
      servicePorts:
        - 80
      vars: {}
```

<!-- nexlayer:end -->

## Nexlayer Deployment Plan
<!-- nexlayer:section user-editable=deployment_plan -->
### Pod Topology

| Pod | Image | Port | Role |
|-----|-------|------|------|
| frontend | mirror.gcr.io/library/node:22-alpine | 3000 | web |
| backend | mirror.gcr.io/library/python:3.13-slim | 8000 | web |
| db | mirror.gcr.io/library/postgres:16-alpine | 5432 | database |

### Inter-pod environment variables

- `frontend` pod: `NEXT_PUBLIC_API_URL=http://${backend:8000}`
- `backend` pod: `DATABASE_URL=postgresql://user:pass@${db:5432}/reminders`

### Deployment notes

- Backend connects to database via ${db:5432}
- Frontend connects to backend via ${backend:8000}
- Ensured official GCR mirror images are used for Node, Python, and Postgres to comply with platform rules

<!-- nexlayer:end -->

## Build Notes
<!-- nexlayer:section user-editable=build_notes -->
<!-- Add notes for future builds here — preserved across re-analysis -->
<!-- nexlayer:end -->

## Nexlayer Configuration
<!-- nexlayer:section agent-managed=nexlayer_config -->
**Last deployed:** 2026-06-11T18:04:12Z  
**Live URL:** https://kitbear-studio-warm-drift-reminder-app.cloud.nexlayer.ai  
**Runtime:** docs · **Port:** 80  
**Deploy branch:** main  

```yaml
application:
  name: warm-drift-reminder-app
  pods:
    - name: app
      image: "# filled by pipeline"
      path: /
      servicePorts:
        - 80
      vars: {}
```
<!-- nexlayer:end -->

## Build History
<!-- nexlayer:section agent-managed=build_history -->
| Date | Status | Notes |
|------|--------|-------|
| 2026-06-11T18:03:31Z | analyzed | initial repo analysis |
| 2026-06-11T18:04:12Z | success | deployed https://kitbear-studio-warm-drift-reminder-app.cloud.nexlayer.ai |
<!-- nexlayer:end -->
