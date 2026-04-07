# OpenClaw Local Setup Guide

This guide walks you through running OpenClaw locally on your machine using Docker.

## Prerequisites

- **Docker Desktop** (or Docker Engine + Compose v2)
- **One model provider API key** (e.g., `OPENAI_API_KEY`)

## Quick Start

### 1. Configure Environment

Copy the example environment file:

```bash
cp .env.example .env
```

Edit `.env` and add at least one API key:

```bash
OPENAI_API_KEY=sk-your-api-key-here
```

### 2. Run the Hello World Flow

This script handles everything: onboarding, starting the gateway, and running a test prompt.

```bash
bash scripts/openclaw-hello.sh
```

You'll see:
1. Interactive onboarding (one-time setup)
2. Gateway startup on port **18789**
3. A hello-world agent response

### 3. Verify the Gateway

Check that the gateway is running:

```bash
docker compose ps
```

View logs:

```bash
docker compose logs -f openclaw-gateway
```

### 4. Access the Dashboard (Optional)

```bash
docker compose run --rm openclaw-cli dashboard --no-open
```

## Manual Commands

If you prefer to run steps individually:

```bash
# Run onboarding interactively
docker compose run --rm openclaw-cli onboard --mode local

# Start the gateway
docker compose up -d openclaw-gateway

# Run a test agent prompt
docker compose run --rm openclaw-cli agent --local -m "Say hello world in one short sentence." --json
```

## Stopping the Stack

```bash
# Stop all services
docker compose down

# Stop and remove volumes (warning: deletes config)
docker compose down -v
```

## Troubleshooting

### Docker daemon not running

If you see:
```
failed to connect to the docker API at unix:///Users/.../.docker/run/docker.sock
```

**Solution:** Start Docker Desktop:
```bash
open -a Docker
```

Then wait 30 seconds and retry.

### Port already in use

If port `18789` is taken, override it in `.env`:
```bash
OPENCLAW_PORT=18800
```

### Onboarding already completed

To re-run onboarding:
```bash
rm -rf .openclaw
docker compose run --rm openclaw-cli onboard --mode local
```

## Local Development Tips

- Config and workspace persist in `./.openclaw/` (mounted volume)
- Your project files are mounted at `/workspace` inside containers
- Changes to local files are immediately available to OpenClaw agents

## Exposing Localhost to Internet (Optional)

For Telegram bots or external webhooks, use a tunnel:

### ngrok (Easiest, Free)

```bash
brew install ngrok
ngrok http 18789
```

Copy the HTTPS URL (e.g., `https://xyz.ngrok.io`) → use as webhook URL.

### Cloudflare Tunnel (Free, Persistent URL)

```bash
# Install
brew install cloudflared

# Login (one-time)
cloudflared tunnel login

# Create tunnel
cloudflared tunnel create openclaw-local

# Configure and run (see Cloudflare docs for full steps)
cloudflared tunnel run openclaw-local
```

**Trade-off:**
- **ngrok**: 2 commands, new random URL each restart
- **Cloudflare**: 5-6 steps, permanent custom subdomain

## Next Steps

- Deploy to [Render](https://render.com), [Fly.io](https://fly.io), or [Railway](https://railway.app) for a public demo
- Check OpenClaw documentation for agent configuration and integrations
