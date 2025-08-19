#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ ! -f app/google-services.json ]; then
  echo "ERROR: Place your Firebase app config at app/google-services.json before building."
  exit 1
fi

chmod +x ./gradlew || true
./gradlew --no-daemon clean assembleDebug

echo
echo "✅ Done. APK:"
ls -lah app/build/outputs/apk/debug/*.apk
