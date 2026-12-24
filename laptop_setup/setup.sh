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

echo ""
echo "=== T3 Code ==="
bash "${ROOT}/apps/install-t3-code.sh"

echo ""
echo "=== Visual Studio Code ==="
bash "${ROOT}/ide/install-vscode.sh"

echo ""
echo "=== VS Code extensions ==="
bash "${ROOT}/ide/install-vscode-extensions.sh"

echo ""
echo "=== VS Code settings ==="
bash "${ROOT}/ide/install-vscode-settings.sh"

echo ""
echo "=== Rust (rustup + cargo) ==="
bash "${ROOT}/dev_tools/install-rust.sh"

echo ""
echo "=== Bun ==="
bash "${ROOT}/dev_tools/install-bun.sh"
