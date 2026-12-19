#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=================================================="
echo "  [*] Deploying / Building Flow Flutter"
echo "=================================================="

if ! command -v flutter >/dev/null 2>&1; then
  echo "[ERROR] Flutter SDK is required to build Flow." >&2
  exit 1
fi

flutter pub get
if ! flutter build apk --release --split-per-abi; then
  echo "[!] Split-per-ABI build failed; retrying universal release build..."
  flutter build apk --release --no-tree-shake-icons
fi

echo "[OK] Deployment build completed successfully."
