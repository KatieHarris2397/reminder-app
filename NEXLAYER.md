# Nexlayer — reminder-app

<!-- nexlayer:meta version=1 analyzed=2026-06-25T17:43:39Z repo=https://github.com/KatieHarris2397/reminder-app branch=main -->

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
A full-stack reminder application that schedules automated voice call reminders using the Vapi AI API, featuring a Next.js frontend and a FastAPI backend.
<!-- nexlayer:end -->

## Technology Stack
<!-- nexlayer:section agent-managed=tech_stack -->
| Name | Kind | Version | Detected From |
|------|------|---------|---------------|
| Next.js | framework | 14 | README.md |
| FastAPI | framework | 0.109 | README.md |
| Python | language | 3.13 | README.md |
| TypeScript | language | 5.4 | README.md |
| PostgreSQL | database | latest | backend/app/database.py |
| Tailwind CSS | framework | 3.4 | README.md |
<!-- nexlayer:end -->

## Repository Structure
<!-- nexlayer:section agent-managed=structure_map -->
- frontend/ — Next.js application for reminder management and dashboard
- backend/app/main.py — FastAPI application entry point
- backend/app/routers/ — API endpoints for reminders and call status
- backend/app/models.py — SQLAlchemy database models
- backend/app/database.py — Database connection and session management
<!-- nexlayer:end -->

## External Services Required
<!-- nexlayer:section agent-managed=external_deps -->
Services that must be configured separately (not deployed by Nexlayer):

- Vapi AI API (for voice call execution)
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
```

### Steps

1. `cd backend && pip install -r requirements.txt && uvicorn app.main:app --reload` — Start FastAPI backend
2. `cd frontend && npm install && npm run dev` — Start Next.js frontend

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
| `frontend` | `API_URL` | `"http://backend.pod:8000"` | plain |
| `frontend` | `NEXT_PUBLIC_API_URL` | `"http://backend.pod:8000"` | plain |
| `frontend` | `VITE_API_URL` | `"http://backend.pod:8000"` | plain |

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
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-backend:19effe0f13a"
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
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-frontend:19effe0f13a"
      path: /
      servicePorts:
        - 3000
      vars:
        API_URL: "http://backend.pod:8000"
        NEXT_PUBLIC_API_URL: "http://backend.pod:8000"
        VITE_API_URL: "http://backend.pod:8000"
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

### Deployment notes

- The frontend communicates with the backend via backend.pod:8000
- The backend communicates with the database via db.pod:5432
- All official images are mirrored via mirror.gcr.io/library to comply with Nexlayer rules

<!-- nexlayer:end -->

## Build Notes
<!-- nexlayer:section user-editable=build_notes -->
<!-- Add notes for future builds here — preserved across re-analysis -->
<!-- nexlayer:end -->

## Nexlayer Configuration
<!-- nexlayer:section agent-managed=nexlayer_config -->
**Last deployed:** 2026-06-25T17:45:30Z  
**Live URL:** https://kitbear-studio-warm-drift-reminder-app.cloud.nexlayer.ai  
**Runtime:** multi · **Port:** 3000  
**Deploy branch:** main  

```yaml
application:
  name: warm-drift-reminder-app
  pods:
    - name: backend
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-backend:19effe0f13a"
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
      image: "registry.nexlayer.io/user_01kna6j8vrcfj9q0wjtq5qsq3n/reminder-app-frontend:19effe0f13a"
      path: /
      servicePorts:
        - 3000
      vars:
        API_URL: "http://backend.pod:8000"
        NEXT_PUBLIC_API_URL: "http://backend.pod:8000"
        VITE_API_URL: "http://backend.pod:8000"
```
<!-- nexlayer:end -->

## Build History
<!-- nexlayer:section agent-managed=build_history -->
| Date | Status | Notes |
|------|--------|-------|
| 2026-06-25T17:43:39Z | analyzed | initial repo analysis |
| 2026-06-25T17:45:30Z | success | deployed https://kitbear-studio-warm-drift-reminder-app.cloud.nexlayer.ai |
<!-- nexlayer:end -->
