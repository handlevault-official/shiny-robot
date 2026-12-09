#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "Checking required static files..."
for required_file in index.html assets/shiny-robot.svg LICENSE README.md; do
  if [ ! -f "$required_file" ]; then
    echo "Missing required file: $required_file" >&2
    exit 1
  fi
done

if command -v node >/dev/null 2>&1 && [ -f "server.js" ]; then
  echo "Validating server.js syntax..."
  node --check server.js
fi

echo "Build & asset verification passed."
