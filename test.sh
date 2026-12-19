#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=================================================="
echo "  [*] Running Flow Analyzer and Tests"
echo "=================================================="

if ! command -v flutter >/dev/null 2>&1; then
  echo "[ERROR] Flutter SDK is required to run tests." >&2
  exit 1
fi

flutter pub get
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test

echo "[OK] Flow analyzer and tests completed successfully."
