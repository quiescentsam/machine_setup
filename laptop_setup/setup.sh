#!/usr/bin/env bash
# Run every laptop install step in order.
# Usage: bash laptop_setup/setup.sh
#
# Add a new step by creating a script under laptop_setup/<area>/ and
# adding one line for it below.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "=== Android Studio (SDK + adb) ==="
bash "${ROOT}/android/install-android-studio.sh"

echo ""
echo "=== Redis Insight ==="
bash "${ROOT}/apps/install-redis-insight.sh"
