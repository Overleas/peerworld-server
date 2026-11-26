FROM ubuntu:24.04

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    sqlite3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY swcore /app/swcore
RUN chmod +x /app/swcore

RUN mkdir -p /app/data/blobs

ENV PORT=7860
ENV SHAREDWORLD_PUBLIC_URL=https://peerworld-server.onrender.com
ENV SW_PUBLIC_BASE_URL=https://peerworld-server.onrender.com
ENV SHAREDWORLD_INTEGRATION_DB_FILE=/app/data/sharedworld.db
ENV SHAREDWORLD_INTEGRATION_BLOB_DIR=/app/data/blobs
# Configure SW_SIGNING_SECRET (and optionally SW_ALLOW_DEV_AUTH / SW_DEV_AUTH_SECRET
# for offline-mode servers) at runtime via container environment variables.
ENV SW_ALLOW_DEV_AUTH=false

EXPOSE 7860

CMD ["sh", "-c", "/app/swcore --listen 0.0.0.0:${PORT:-7860} --db /app/data/sharedworld.db"]
