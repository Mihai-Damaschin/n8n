FROM n8nio/n8n:latest

# Set working directory
WORKDIR /home/node

# Create data directory
RUN mkdir -p /home/node/.n8n

# Set environment variables
ENV N8N_HOST=localhost
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=http
ENV NODE_ENV=production
ENV EXECUTIONS_DATA_SAVE_ON_ERROR=all
ENV EXECUTIONS_DATA_SAVE_ON_SUCCESS=all
ENV EXECUTIONS_DATA_SAVE_MANUAL_EXECUTIONS=true

# Configure Node.js memory limit to 4GB
ENV NODE_OPTIONS="--max-old-space-size=4096"

# Expose n8n port
EXPOSE 5678

# Volume for data persistence
VOLUME ["/home/node/.n8n"]

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost:5678/healthz || exit 1

# The base image's ENTRYPOINT handles n8n startup automatically
