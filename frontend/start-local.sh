#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PLATFORM_DIR=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
WORKSPACE_DIR=$(CDPATH= cd -- "$PLATFORM_DIR/.." && pwd)

FRONTEND_DIR=${FRONTEND_DIR:-"$WORKSPACE_DIR/nutricore-frontend"}
GATEWAY_URL=${GATEWAY_URL:-"http://localhost:8080"}
FRONTEND_HOST=${FRONTEND_HOST:-"localhost"}
FRONTEND_PORT=${FRONTEND_PORT:-"5173"}
VITE_API_BASE_URL=${VITE_API_BASE_URL:-"$GATEWAY_URL"}
export VITE_API_BASE_URL

fail() {
  printf 'Error: %s\n' "$1" >&2
  exit 1
}

require_command() {
  command -v "$1" >/dev/null 2>&1 || fail "$1 is required but was not found in PATH."
}

run_pnpm() {
  if command -v pnpm >/dev/null 2>&1; then
    pnpm "$@"
  elif command -v pnpm.cmd >/dev/null 2>&1; then
    pnpm.cmd "$@"
  elif command -v corepack >/dev/null 2>&1; then
    corepack pnpm "$@"
  else
    fail "pnpm 10+ is required. Install pnpm or enable it with Corepack."
  fi
}

require_command docker
require_command curl
require_command node

node_major=$(node -p "process.versions.node.split('.')[0]")
[ "$node_major" -ge 20 ] || fail "Node.js 20+ is required. Found $(node --version)."

pnpm_version=$(run_pnpm --version)
pnpm_major=${pnpm_version%%.*}
[ "$pnpm_major" -ge 10 ] || fail "pnpm 10+ is required. Found $pnpm_version."

docker compose version >/dev/null 2>&1 || fail "Docker Compose is required."
docker info >/dev/null 2>&1 || fail "Docker is not running. Start Docker Desktop and retry."

[ -f "$FRONTEND_DIR/package.json" ] || fail "Frontend repository not found at $FRONTEND_DIR. Clone it next to nutricore-platform or set FRONTEND_DIR."
[ -f "$WORKSPACE_DIR/nutricore-api-gateway/pom.xml" ] || fail "nutricore-api-gateway must be cloned next to nutricore-platform."
[ -f "$WORKSPACE_DIR/nutricore-auth-service/pom.xml" ] || fail "nutricore-auth-service must be cloned next to nutricore-platform."
[ -f "$WORKSPACE_DIR/nutricore-user-service/pom.xml" ] || fail "nutricore-user-service must be cloned next to nutricore-platform."

cd "$PLATFORM_DIR"

if [ ! -f .env ]; then
  cp .env.example .env
  printf 'Created %s/.env from .env.example.\n' "$PLATFORM_DIR"
fi

printf 'Starting the minimal NutriCore backend stack...\n'
docker compose up -d --build postgres auth-service user-service api-gateway

printf 'Waiting for API Gateway at %s...\n' "$GATEWAY_URL"
attempt=1
max_attempts=60
until curl -fsS "$GATEWAY_URL/internal/health/services" >/dev/null 2>&1; do
  if [ "$attempt" -ge "$max_attempts" ]; then
    docker compose ps
    fail "API Gateway did not become ready within 60 seconds. Check docker compose logs."
  fi
  attempt=$((attempt + 1))
  sleep 1
done

printf 'Backend is ready: %s\n' "$GATEWAY_URL"
printf 'API status: %s/internal/health/services\n' "$GATEWAY_URL"

cd "$FRONTEND_DIR"

if [ ! -d node_modules ]; then
  printf 'Installing frontend dependencies...\n'
  run_pnpm install --frozen-lockfile
fi

printf '\nStarting frontend...\n'
printf 'Frontend: http://%s:%s\n' "$FRONTEND_HOST" "$FRONTEND_PORT"
printf 'Gateway:  %s\n' "$GATEWAY_URL"
printf 'Press Ctrl+C to stop Vite. Backend containers will keep running.\n'
printf 'Stop them later from nutricore-platform with: docker compose down\n\n'

run_pnpm dev --host "$FRONTEND_HOST" --port "$FRONTEND_PORT" --strictPort
