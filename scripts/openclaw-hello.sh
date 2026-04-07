#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f .env ]]; then
  echo "Missing .env. Create it first: cp .env.example .env"
  exit 1
fi

mkdir -p .openclaw

HELLO_MODEL="${OPENCLAW_HELLO_MODEL:-openai/gpt-4.1-mini}"

if [[ ! -f .openclaw/openclaw.json ]]; then
  echo "[1/4] Running one-time onboarding (interactive)"
  docker compose run --rm openclaw-cli onboard --mode local
else
  echo "[1/4] Skipping onboarding (existing .openclaw/openclaw.json found)"
fi

echo "[2/4] Setting hello-world model to ${HELLO_MODEL}"
docker compose run --rm openclaw-cli models set "${HELLO_MODEL}"

echo "[3/4] Starting OpenClaw gateway"
docker compose up -d openclaw-gateway

echo "[4/4] Running hello-world prompt"
docker compose run --rm openclaw-cli agent --local --agent main --thinking minimal -m "Say hello world in one short sentence." --json

echo "Done. Optional dashboard: docker compose run --rm openclaw-cli dashboard --no-open"
