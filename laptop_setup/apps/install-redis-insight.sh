#!/usr/bin/env bash
# Install or update Redis Insight (Redis GUI) on macOS via Homebrew.
# Usage: bash laptop_setup/apps/install-redis-insight.sh
#
# Idempotent: installs if missing, upgrades if outdated, and validates the result.
set -euo pipefail

APP_NAME="Redis Insight"
APP_PATH="/Applications/${APP_NAME}.app"
CASK="redis-insight"

log() { echo "==> $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }

command -v brew >/dev/null 2>&1 || die "Homebrew not found. Install it from https://brew.sh first."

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

# Validate the app and its installed version against Homebrew's record.
[ -d "${APP_PATH}" ] || die "${APP_PATH} not found after install."
INSTALLED_VER="$(brew list --cask --versions "${CASK}" | awk '{print $2}')"
[ -n "${INSTALLED_VER}" ] || die "Homebrew does not report ${CASK} as installed."
log "Validated ${APP_NAME} ${INSTALLED_VER} at ${APP_PATH}."
