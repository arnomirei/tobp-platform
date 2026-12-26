#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
COMPOSE_FILE="${ROOT_DIR}/docker/pwd.yml"

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker CLI is not installed or is not on PATH." >&2
  exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "Docker Compose v2 is required (docker compose)." >&2
  exit 1
fi

echo "Starting the upstream Frappe/ERPNext disposable evaluation stack..."
docker compose -f "${COMPOSE_FILE}" up -d

echo
echo "Current service status:"
docker compose -f "${COMPOSE_FILE}" ps

echo
echo "When the frontend is ready, open forwarded port 8080 in Codespaces."
echo "Follow logs with: docker compose -f docker/pwd.yml logs -f"
