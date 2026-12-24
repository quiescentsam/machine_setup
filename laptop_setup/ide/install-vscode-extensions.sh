#!/usr/bin/env bash
# Install or update the VS Code extensions listed in extensions.txt.
# Usage: bash laptop_setup/ide/install-vscode-extensions.sh
#
# Idempotent: `code --install-extension --force` installs if missing and
# updates to the latest version if already present.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
EXTENSIONS_FILE="${ROOT}/extensions.txt"

log() { echo "==> $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }

command -v code >/dev/null 2>&1 || die "'code' CLI not found. Run laptop_setup/ide/install-vscode.sh first, then open VS Code once so its CLI is on PATH."
[ -f "${EXTENSIONS_FILE}" ] || die "${EXTENSIONS_FILE} not found."

while IFS= read -r ext || [ -n "${ext}" ]; do
  [ -z "${ext}" ] && continue
  case "${ext}" in \#*) continue ;; esac
  log "Installing/updating ${ext}..."
  code --install-extension "${ext}" --force
done < "${EXTENSIONS_FILE}"

log "Done. Installed extensions:"
code --list-extensions
