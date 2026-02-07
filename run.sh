#!/usr/bin/env bash
set -euo pipefail

echo "=== Airbyte Local Setup ==="

# Check Docker
if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed or not in PATH."
  echo "Please install Docker before running this setup."
  exit 1
fi

docker ps >/dev/null 2>&1 || {
  echo "Docker is installed but not running."
  echo "Please start Docker and retry."
  exit 1
}

./install-abctl.sh
./install-airbyte.sh

echo "Setup completed."
echo "Open http://localhost:8000"
