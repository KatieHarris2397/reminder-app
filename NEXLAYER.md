# Nexlayer — reminder-app

<!-- nexlayer:meta version=1 analyzed=2026-06-25T17:20:35Z repo=https://github.com/KatieHarris2397/reminder-app branch=main -->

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
A full-stack reminder application that integrates with Vapi AI to deliver automated voice call reminders. It features a FastAPI backend for scheduling and a Next.js frontend for reminder management.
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
- backend/app/main.py — FastAPI entry point
- backend/app/database.py — SQLAlchemy configuration
- backend/app/models.py — DB schema definitions
- backend/app/routers/ — API endpoint handlers
- frontend/ — Next.js application source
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
DATABASE_URL=postgresql://user:pass@localhost:5432/reminder_db
VAPI_API_KEY=your_vapi_key
BACKEND_URL=http://localhost:8000
```

### Steps

1. `cd backend && pip install -r requirements.txt && uvicorn app.main:app --reload` — Start FastAPI backend on port 8000
2. `cd frontend && npm install && npm run dev` — Start Next.js frontend on port 3000

<!-- nexlayer:end -->

## Nexlayer Setup
<!-- nexlayer:section agent-managed=nexlayer_setup -->
### Pod Environment Variables

| Pod | Variable | Value | Kind |
|-----|----------|-------|------|
| `backend` | `APP_ENV` | `"development"` | plain |
| `backend` | `DATABASE_URL` | `"sqlite:///./reminders.db"` | plain |
| `backend` | `DEBUG` | `"true"` | plain |
| `backend` | `TWILIO_ACCOUNT_SID` | `"your_twilio_account_sid_here"` | plain |
| `backend` | `TWILIO_AUTH_TOKEN` | _(set via Nexlayer dashboard)_ | secret |
| `backend` | `TWILIO_PHONE_NUMBER` | `"your_twilio_phone_number_here"` | plain |
| `backend` | `VAPI_API_KEY` | _(set via Nexlayer dashboard)_ | secret |
| `backend` | `VAPI_PHONE_NUMBER_ID` | `"your_vapi_phone_number_id_here"` | plain |
| `frontend` | `API_URL` | `"http://${backend:8000}"` | inter-pod |
| `frontend` | `NEXT_PUBLIC_API_URL` | `"http://${backend:8000}"` | inter-pod |
| `frontend` | `VITE_API_URL` | `"http://${backend:8000}"` | inter-pod |

### Secrets Required

Set these in the Nexlayer dashboard before deploying:

- `TWILIO_AUTH_TOKEN` (`backend` pod)
- `VAPI_API_KEY` (`backend` pod)

### nexlayer.yaml

```yaml
application:
  name: warm-drift-reminder-app
  pods:
    - name: backend
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-backend:19effcbcd32"
      path: /api
      servicePorts:
        - 8000
      vars:
        APP_ENV: "development"
        DATABASE_URL: "sqlite:///./reminders.db"
        DEBUG: "true"
        TWILIO_ACCOUNT_SID: "your_twilio_account_sid_here"
        TWILIO_AUTH_TOKEN: "your_twilio_auth_token_here"
        TWILIO_PHONE_NUMBER: "your_twilio_phone_number_here"
        VAPI_API_KEY: "your_vapi_api_key_here"
        VAPI_PHONE_NUMBER_ID: "your_vapi_phone_number_id_here"
    - name: frontend
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-frontend:19effcbcd32"
      path: /
      servicePorts:
        - 3000
      vars:
        API_URL: "http://${backend:8000}"
        NEXT_PUBLIC_API_URL: "http://${backend:8000}"
        VITE_API_URL: "http://${backend:8000}"
```

<!-- nexlayer:end -->

## Nexlayer Deployment Plan
<!-- nexlayer:section user-editable=deployment_plan -->
### Pod Topology

| Pod | Image | Port | Role |
|-----|-------|------|------|
| db | mirror.gcr.io/library/postgres:16-alpine | 5432 | database |
| api | mirror.gcr.io/library/python:3.13-slim | 8000 | web |
| web | mirror.gcr.io/library/node:20-alpine | 3000 | web |

### Deployment notes

- The FastAPI backend connects to the database using db.pod:5432
- The Next.js frontend communicates with the backend via api.pod:8000
- Backend image uses python:3.13-slim as per requirements

<!-- nexlayer:end -->

## Build Notes
<!-- nexlayer:section user-editable=build_notes -->
<!-- Add notes for future builds here — preserved across re-analysis -->
<!-- nexlayer:end -->

## Nexlayer Configuration
<!-- nexlayer:section agent-managed=nexlayer_config -->
**Last deployed:** 2026-06-25T17:23:42Z  
**Live URL:** https://kitbear-studio-warm-drift-reminder-app.cloud.nexlayer.ai  
**Runtime:** multi · **Port:** 3000  
**Deploy branch:** main  

```yaml
application:
  name: warm-drift-reminder-app
  pods:
    - name: backend
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-backend:19effcbcd32"
      path: /api
      servicePorts:
        - 8000
      vars:
        APP_ENV: "development"
        DATABASE_URL: "sqlite:///./reminders.db"
        DEBUG: "true"
        TWILIO_ACCOUNT_SID: "your_twilio_account_sid_here"
        TWILIO_AUTH_TOKEN: "your_twilio_auth_token_here"
        TWILIO_PHONE_NUMBER: "your_twilio_phone_number_here"
        VAPI_API_KEY: "your_vapi_api_key_here"
        VAPI_PHONE_NUMBER_ID: "your_vapi_phone_number_id_here"
    - name: frontend
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-frontend:19effcbcd32"
      path: /
      servicePorts:
        - 3000
      vars:
        API_URL: "http://${backend:8000}"
        NEXT_PUBLIC_API_URL: "http://${backend:8000}"
        VITE_API_URL: "http://${backend:8000}"
```
<!-- nexlayer:end -->

## Build History
<!-- nexlayer:section agent-managed=build_history -->
| Date | Status | Notes |
|------|--------|-------|
| 2026-06-25T17:20:35Z | analyzed | initial repo analysis |
| 2026-06-25T17:23:42Z | success | deployed https://kitbear-studio-warm-drift-reminder-app.cloud.nexlayer.ai |
<!-- nexlayer:end -->
