#!/usr/bin/env bash
# Install or update the Rust toolchain (rustup + cargo + rustc) on macOS.
# Usage: bash laptop_setup/dev_tools/install-rust.sh
#
# Idempotent: installs via rustup if missing, updates via rustup if present,
# and validates the result. Needed to build Tauri-based tools (e.g. Handy).
set -euo pipefail

log() { echo "==> $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }

CARGO_ENV="${HOME}/.cargo/env"

if [ -f "${CARGO_ENV}" ]; then
  # shellcheck disable=SC1090
  source "${CARGO_ENV}"
fi

if command -v rustup >/dev/null 2>&1; then
  log "rustup installed: $(rustup --version)"
  log "Updating Rust toolchain..."
  rustup update stable
else
  log "Installing Rust via rustup..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  # shellcheck disable=SC1090
  source "${CARGO_ENV}"
fi

command -v cargo >/dev/null 2>&1 || die "cargo not found on PATH after install."
log "Validated $(rustc --version) / $(cargo --version)."
log "Open a new terminal (or run: source \"${CARGO_ENV}\") so cargo is on PATH in your current shell."
