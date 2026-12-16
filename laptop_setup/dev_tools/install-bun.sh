#!/usr/bin/env bash
# Install or update Bun (JS/TS runtime + package manager) on macOS via Homebrew.
# Usage: bash laptop_setup/dev_tools/install-bun.sh
#
# Idempotent: installs if missing, upgrades if outdated, and validates the result.
set -euo pipefail

FORMULA="bun"

log() { echo "==> $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }

command -v brew >/dev/null 2>&1 || die "Homebrew not found. Install it from https://brew.sh first."

if brew list "${FORMULA}" >/dev/null 2>&1; then
  log "Bun installed: $(brew list --versions "${FORMULA}")"
  if [ -n "$(brew outdated --quiet "${FORMULA}")" ]; then
    log "Upgrading Bun..."
    brew upgrade "${FORMULA}"
  else
    log "Bun is up to date."
  fi
else
  log "Installing Bun (formula: ${FORMULA})..."
  brew install "${FORMULA}"
fi

# Validate bun is on PATH and runs.
command -v bun >/dev/null 2>&1 || die "bun not found on PATH after install."
log "Validated Bun $(bun --version)."
