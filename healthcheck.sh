#!/usr/bin/env bash
# Universal Docker container health check
# Supports HTTP, TCP, and command-based checks.
set -euo pipefail

CHECK_TYPE="${HEALTH_CHECK_TYPE:-http}"
CHECK_URL="${HEALTH_CHECK_URL:-http://localhost:8080/health}"
CHECK_PORT="${HEALTH_CHECK_PORT:-8080}"
CHECK_CMD="${HEALTH_CHECK_CMD:-true}"
TIMEOUT="${HEALTH_CHECK_TIMEOUT:-5}"

case "$CHECK_TYPE" in
  http)
    curl -sf --max-time "$TIMEOUT" "$CHECK_URL" > /dev/null 2>&1
    ;;
  tcp)
    timeout "$TIMEOUT" bash -c "echo > /dev/tcp/localhost/$CHECK_PORT" 2>/dev/null
    ;;
  cmd)
    eval "$CHECK_CMD"
    ;;
  *)
    echo "Unknown CHECK_TYPE: $CHECK_TYPE" >&2
    exit 1
    ;;
esac
