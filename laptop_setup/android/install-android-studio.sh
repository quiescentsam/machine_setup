#!/usr/bin/env bash
# Install or update Android Studio (includes the Android SDK and adb) on macOS.
# Usage: bash laptop_setup/android/install-android-studio.sh
#
# Idempotent: installs if missing, upgrades if outdated, and validates the result.
# Bash 3.2 compatible (macOS /bin/bash).
set -euo pipefail

APP_NAME="Android Studio"
APP_PATH="/Applications/${APP_NAME}.app"
CASK="android-studio"
SDK_DIR="${HOME}/Library/Android/sdk"
ZSHRC="${HOME}/.zshrc"
MARK_BEGIN="# >>> laptop_setup android sdk >>>"
MARK_END="# <<< laptop_setup android sdk <<<"
ADB="${SDK_DIR}/platform-tools/adb"
SDKMANAGER="${SDK_DIR}/cmdline-tools/latest/bin/sdkmanager"

log() { echo "==> $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }

# 1. Homebrew is required for the cask install and upgrade.
command -v brew >/dev/null 2>&1 || die "Homebrew not found. Install it from https://brew.sh first."

# 2. Install, or upgrade if outdated.
#    --greedy is needed because Android Studio auto-updates, which brew skips by default.
if brew list --cask "${CASK}" >/dev/null 2>&1; then
  log "${APP_NAME} installed: $(brew list --cask --versions "${CASK}")"
  if [ -n "$(brew outdated --cask --greedy --quiet "${CASK}")" ]; then
    log "Upgrading ${APP_NAME}..."
    brew upgrade --cask --greedy "${CASK}"
  else
    log "${APP_NAME} is up to date."
  fi
else
  log "Installing ${APP_NAME} (cask: ${CASK})..."
  brew install --cask "${CASK}"
fi

# 3. Validate the app and its installed version against Homebrew's record.
[ -d "${APP_PATH}" ] || die "${APP_PATH} not found after install."
INSTALLED_VER="$(brew list --cask --versions "${CASK}" | awk '{print $2}')"
[ -n "${INSTALLED_VER}" ] || die "Homebrew does not report ${CASK} as installed."
log "Validated ${APP_NAME} ${INSTALLED_VER} at ${APP_PATH}."

# 4. Persist ANDROID_HOME and tool paths in ~/.zshrc (once, between markers).
log "Configuring ${ZSHRC} for the Android SDK at ${SDK_DIR}..."
touch "${ZSHRC}"
if grep -qF "${MARK_BEGIN}" "${ZSHRC}"; then
  log "Shell config block already present; leaving it as is."
else
  {
    echo ""
    echo "${MARK_BEGIN}"
    echo 'export ANDROID_HOME="$HOME/Library/Android/sdk"'
    echo 'export ANDROID_SDK_ROOT="$ANDROID_HOME"'
    echo 'export PATH="$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"'
    echo "${MARK_END}"
  } >> "${ZSHRC}"
  log "Added Android SDK block to ${ZSHRC}."
fi

# 5. adb is installed by Android Studio's first-run setup wizard. The SDK folder
#    appears on the first launch, before the wizard has downloaded platform-tools,
#    so wait for adb itself rather than the folder.
if [ ! -x "${ADB}" ]; then
  if [ ! -d "${SDK_DIR}" ]; then
    log "Android SDK not found yet. Launching ${APP_NAME} for first-run setup..."
    open -a "${APP_NAME}"
  fi
  echo ""
  echo "Finish the Android Studio setup wizard (choose 'Standard' and accept the licenses)."
  echo "Waiting for ${ADB} (Ctrl-C to stop and rerun this script later)..."
  while [ ! -x "${ADB}" ]; do
    sleep 5
  done
  log "adb installed."
fi

# 6. Update platform-tools (adb) to the latest SDK release. sdkmanager installs
#    only what is missing or newer, so this is a no-op when current.
if [ -x "${SDKMANAGER}" ]; then
  log "Checking Android SDK platform-tools for updates..."
  yes | "${SDKMANAGER}" --licenses >/dev/null 2>&1 || true
  "${SDKMANAGER}" --install "platform-tools" >/dev/null
  log "platform-tools is current."
else
  log "sdkmanager not found; skipping platform-tools update. Update it in Android Studio > SDK Manager."
fi

# 7. Validate adb runs.
log "Verifying adb..."
"${ADB}" version
echo ""
echo "Done. Open a new terminal (or run: source ~/.zshrc) so adb is on your PATH."
