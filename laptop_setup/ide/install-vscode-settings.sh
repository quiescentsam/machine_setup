#!/usr/bin/env bash
# Install or update the VS Code settings in settings.json into the current
# user's VS Code settings.json (the default profile).
# Usage: bash laptop_setup/ide/install-vscode-settings.sh
#
# Idempotent: sets every key from settings.json to the value in this repo,
# adding any key that's missing, and leaves every other existing setting
# untouched. Backs up the user's file before writing, next to it, as
# settings.json.bak-<timestamp>.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SOURCE_FILE="${ROOT}/settings.json"
TARGET_FILE="${HOME}/Library/Application Support/Code/User/settings.json"

log() { echo "==> $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }

command -v python3 >/dev/null 2>&1 || die "python3 not found (needed to merge JSON safely)."
[ -f "${SOURCE_FILE}" ] || die "${SOURCE_FILE} not found."

mkdir -p "$(dirname "${TARGET_FILE}")"

log "Merging ${SOURCE_FILE} into ${TARGET_FILE}..."
python3 - "${SOURCE_FILE}" "${TARGET_FILE}" <<'PY'
import json
import os
import re
import sys
import time

source_path, target_path = sys.argv[1], sys.argv[2]


def strip_jsonc(text):
    """Strip // and /* */ comments from JSONC, respecting string literals."""
    out = []
    in_str = in_line_comment = in_block_comment = escape = False
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if in_line_comment:
            if c == "\n":
                in_line_comment = False
                out.append(c)
            i += 1
            continue
        if in_block_comment:
            if c == "*" and nxt == "/":
                in_block_comment = False
                i += 2
                continue
            i += 1
            continue
        if in_str:
            out.append(c)
            if escape:
                escape = False
            elif c == "\\":
                escape = True
            elif c == '"':
                in_str = False
            i += 1
            continue
        if c == '"':
            in_str = True
            out.append(c)
            i += 1
            continue
        if c == "/" and nxt == "/":
            in_line_comment = True
            i += 2
            continue
        if c == "/" and nxt == "*":
            in_block_comment = True
            i += 2
            continue
        out.append(c)
        i += 1
    return "".join(out)


def load_jsonc(text):
    cleaned = strip_jsonc(text)
    cleaned = re.sub(r",(\s*[}\]])", r"\1", cleaned)  # tolerate trailing commas
    return json.loads(cleaned) if cleaned.strip() else {}


with open(source_path) as f:
    desired = load_jsonc(f.read())

if os.path.exists(target_path):
    with open(target_path) as f:
        raw = f.read()
    try:
        existing = load_jsonc(raw) if raw.strip() else {}
    except ValueError as exc:
        sys.exit(
            f"ERROR: could not parse {target_path} as JSON/JSONC ({exc}).\n"
            f"Apply these settings manually instead:\n{json.dumps(desired, indent=4)}"
        )
    if raw.strip():
        backup_path = f"{target_path}.bak-{int(time.time())}"
        with open(backup_path, "w") as f:
            f.write(raw)
        print(f"==> Backed up existing file to {backup_path}")
else:
    existing = {}

added, changed = [], []
for key, value in desired.items():
    if key not in existing:
        added.append(key)
    elif existing[key] != value:
        changed.append(key)
    existing[key] = value

with open(target_path, "w") as f:
    json.dump(existing, f, indent=4)
    f.write("\n")

if added or changed:
    if added:
        print(f"==> Added {len(added)} setting(s): {added}")
    if changed:
        print(f"==> Updated {len(changed)} setting(s): {changed}")
else:
    print("==> All settings already match; nothing to change.")
PY

log "Done."
