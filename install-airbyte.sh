#!/usr/bin/env bash
set -euo pipefail

echo "Checking if Airbyte is already installed..."

# If status command succeeds AND reports deployed, skip install
if abctl local status >/dev/null 2>&1; then
  if abctl local status 2>/dev/null | grep -q "deployed"; then
    echo "Airbyte is already installed and running."
    echo "Skipping installation."
    exit 0
  fi
fi

echo "Airbyte not installed. Proceeding with installation..."
echo "This may take 10–40 minutes on first run."

abctl local install --low-resource-mode

echo "Airbyte installation completed."


