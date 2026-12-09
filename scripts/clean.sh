#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "Cleaning temporary artifacts and dependencies..."
rm -rf node_modules dist build .cache coverage
find . -name ".DS_Store" -delete 2>/dev/null || true
find . -name "*.log" -maxdepth 2 -delete 2>/dev/null || true

echo "Workspace cleaned."
