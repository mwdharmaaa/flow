#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=================================================="
echo "  [*] Clean Rebuilding Flow Flutter"
echo "=================================================="

rm -rf build
bash deploy.sh

echo "[OK] Redeployment completed successfully."
