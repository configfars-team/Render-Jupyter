#!/bin/bash
set -euo pipefail

if [[ -z "${JUPYTER_TOKEN:-}" ]]; then
  echo "ERROR: Set JUPYTER_TOKEN in your hosting environment."
  exit 1
fi

PORT="${PORT:-10000}"
echo "Starting JupyterLab as $(whoami) on port ${PORT}"

exec jupyter lab \
  --allow-root \
  --ServerApp.ip=0.0.0.0 \
  --ServerApp.port="${PORT}" \
  --ServerApp.open_browser=False \
  --ServerApp.allow_remote_access=True
