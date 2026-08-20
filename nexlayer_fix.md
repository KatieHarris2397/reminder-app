# Nexlayer working build fix

This file is the authoritative, pinned build solution for this repo. Nexlayer uses it verbatim on every run and will not override it. If a future build with this fix fails, Nexlayer appends/updates it rather than regenerating.

## Fixed Dockerfile

```dockerfile
FROM mirror.gcr.io/library/node:22-alpine AS frontend-build
WORKDIR /app
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ ./
RUN npm run build

FROM mirror.gcr.io/library/python:3.13-slim AS backend-build
WORKDIR /app
COPY backend/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/ ./

FROM mirror.gcr.io/library/node:22-alpine
WORKDIR /app
COPY --from=frontend-build /app/.next ./.next
COPY --from=frontend-build /app/package.json ./package.json
COPY --from=frontend-build /app/node_modules ./node_modules
COPY --from=backend-build /app /backend

ENV NODE_ENV=production
ENV PORT=3000
ENV NEXT_PUBLIC_APP_URL=https://placeholder.nexlayer.ai
ENV NEXT_PUBLIC_API_URL=https://placeholder.nexlayer.ai/api
ENV DATABASE_URL=postgresql://user:pass@postgres.pod:5432/reminder
EXPOSE 3000

CMD ["node", "node_modules/next/dist/bin/next", "start"]

```
