# n8n Docker Deployment

This repository contains a Dockerfile for deploying n8n on Coolify.

## Features

- Based on official n8n Docker image
- Production-ready configuration
- Optimized for 4GB RAM memory allocation
- Health checks enabled
- Data persistence with volumes
- Optimized for Coolify deployment

## System Requirements

- **RAM**: 4GB minimum (configured in the Dockerfile)
- **Storage**: Recommended 10GB+ for workflows and execution data

## Deployment on Coolify

1. Connect this repository to Coolify
2. Coolify will automatically detect the Dockerfile
3. Set the following environment variables in Coolify (optional):
   - `N8N_BASIC_AUTH_ACTIVE=true` - Enable basic authentication
   - `N8N_BASIC_AUTH_USER=<username>` - Set admin username
   - `N8N_BASIC_AUTH_PASSWORD=<password>` - Set admin password
   - `WEBHOOK_URL=https://your-domain.com` - Your n8n instance URL
   - `GENERIC_TIMEZONE=America/New_York` - Your timezone

4. Configure persistent volume in Coolify:
   - Mount path: `/home/node/.n8n`
   - This ensures your workflows and credentials persist across deployments

## Port

n8n runs on port **5678** by default.

## Access

After deployment, access n8n at: `http://your-coolify-url:5678` or configure a domain in Coolify.

## Environment Variables

You can customize n8n further by setting additional environment variables in Coolify:

- `N8N_ENCRYPTION_KEY` - Encryption key for credentials (highly recommended for production)
- `N8N_USER_MANAGEMENT_DISABLED=true` - Disable user management
- `EXECUTIONS_TIMEOUT` - Maximum execution time
- `EXECUTIONS_TIMEOUT_MAX` - Maximum execution timeout

For more configuration options, see: https://docs.n8n.io/hosting/configuration/
