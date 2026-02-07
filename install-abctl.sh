#!/usr/bin/env bash
set -euo pipefail

echo "Checking abctl..."

if command -v abctl >/dev/null 2>&1; then
  echo "abctl already installed:"
  abctl version
  exit 0
fi

echo "Installing abctl..."
curl -LsfS https://get.airbyte.com | bash -

echo "abctl installed."
echo "If command not found, run:"
echo "export PATH=\$HOME/.local/bin:\$PATH"
