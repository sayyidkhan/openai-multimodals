# OpenClaw Docker Hello World

This repo now includes a minimal Dockerized OpenClaw setup and a hello-world flow.

## Prerequisites

- Docker Desktop (or Docker Engine + Compose v2)
- One model provider API key (for example `OPENAI_API_KEY`)

## 1) Configure environment

```bash
cp .env.example .env
```

Open `.env` and set at least one API key.

## 2) Build image (optional)

The stack defaults to `ghcr.io/openclaw/openclaw:latest`.

If you want a local image based on this repo `Dockerfile`:

```bash
docker build -t openclaw:local .
```

Then set in `.env`:

```bash
OPENCLAW_IMAGE=openclaw:local
```

## 3) Run hello world (recommended)

```bash
bash scripts/openclaw-hello.sh
```

This will:
- run OpenClaw onboarding (interactive, one-time)
- start `openclaw-gateway`
- run a one-shot hello-world prompt

## Manual commands

```bash
docker compose run --rm openclaw-cli onboard --mode local
docker compose up -d openclaw-gateway
docker compose run --rm openclaw-cli agent --local -m "Say hello world in one short sentence." --json
```

## Useful commands

```bash
docker compose run --rm openclaw-cli dashboard --no-open
docker compose logs -f openclaw-gateway
docker compose down
```