#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=================================================="
echo "  [*] Building Flow Standalone APK"
echo "=================================================="

if ! command -v flutter >/dev/null 2>&1; then
  echo "[ERROR] Flutter SDK is required to build the APK." >&2
  exit 1
fi

if [ ! -f "web/icons/Icon-192.png" ]; then
  echo "[ERROR] Branding icon not found: web/icons/Icon-192.png" >&2
  exit 1
fi

PYTHON_BIN=""
if command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
elif command -v python >/dev/null 2>&1; then
  PYTHON_BIN="python"
else
  echo "[ERROR] Python is required to configure Android manifest permissions." >&2
  exit 1
fi

if [ ! -f "android/app/src/main/AndroidManifest.xml" ]; then
  echo "[*] Scaffolding local Android project skeleton..."
  flutter create . --org com.flow --project-name flow --platforms=android
  rm -f test/widget_test.dart
fi

echo "[*] Applying Flow launcher icon..."
for dir in android/app/src/main/res/mipmap-*; do
  [ -d "$dir" ] || continue
  cp web/icons/Icon-192.png "$dir/ic_launcher.png"
  cp web/icons/Icon-192.png "$dir/ic_launcher_round.png" 2>/dev/null || true
done
echo "[OK] Flow launcher icon applied."

echo "[*] Configuring Android permissions and speech recognition queries..."
"$PYTHON_BIN" - <<'PY'
from pathlib import Path

manifest_path = Path("android/app/src/main/AndroidManifest.xml")
content = manifest_path.read_text(encoding="utf-8")

permissions = """    <!-- Audio recording & internet permissions for speech recognition -->
    <uses-permission android:name="android.permission.RECORD_AUDIO" />
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    <uses-permission android:name="android.permission.BLUETOOTH" />
    <uses-permission android:name="android.permission.BLUETOOTH_ADMIN" />
    <uses-permission android:name="android.permission.BLUETOOTH_CONNECT" />

    <!-- Android 11+ query intents for SpeechRecognition services -->
    <queries>
        <intent>
            <action android:name="android.speech.RecognitionService" />
        </intent>
    </queries>
"""

if "RECORD_AUDIO" not in content:
    content = content.replace("<application", permissions + "    <application", 1)
    manifest_path.write_text(content, encoding="utf-8")
    print("[OK] Injected RECORD_AUDIO and SpeechRecognition queries into AndroidManifest.xml")
else:
    print("[OK] Permissions already present in AndroidManifest.xml")
PY

echo "[*] Resolving Flutter dependencies..."
flutter pub get

echo "[*] Building release APK..."
if ! flutter build apk --release --split-per-abi; then
  echo "[!] Split-per-ABI build failed; retrying universal release build..."
  flutter build apk --release --no-tree-shake-icons
fi

mkdir -p build-output
if [ -f "build/app/outputs/flutter-apk/app-arm64-v8a-release.apk" ]; then
  cp "build/app/outputs/flutter-apk/app-arm64-v8a-release.apk" build-output/flow.apk
else
  cp "build/app/outputs/flutter-apk/app-release.apk" build-output/flow.apk
fi

echo "[OK] APK created at: build-output/flow.apk"
