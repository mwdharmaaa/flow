#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=================================================="
echo "  [*] Launching Flow Flutter Application"
echo "=================================================="

if ! command -v flutter >/dev/null 2>&1; then
  echo "[ERROR] Flutter SDK is required to run Flow." >&2
  exit 1
fi

flutter pub get
if flutter devices 2>/dev/null | grep -qi chrome; then
  flutter run -d chrome
else
  flutter run
fi
