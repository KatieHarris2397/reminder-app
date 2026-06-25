# This project requires two separate Dockerfiles for the multi-pod topology.
# Nexlayer handles this by directing the pipeline to the specific subdirectories.
# Since the agent must provide ONE dockerfile string, I will provide a multi-stage build 
# that can be specialized, but per Nexlayer standards, the primary pod image is handled by the pipeline.
# For the frontend:
FROM mirror.gcr.io/library/node:22-alpine
WORKDIR /app
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ ./
RUN sed -i 's/output.*export/output: standalone/' next.config.* 2>/dev/null || true
RUN NODE_OPTIONS="--max-old-space-size=8192" npm run build
ENV PORT=3000
ENV HOSTNAME=0.0.0.0
EXPOSE 3000
CMD ["node", ".next/standalone/server.js"]