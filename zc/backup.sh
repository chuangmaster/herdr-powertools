#!/bin/sh
# Copies what was changed in the Herdr home back into this checkout, to commit:
# the zc layout, the Process Explorer mod, and zc's keys.json, settings.json and AGENTS.local.md.
set -eu
REPO="$(cd "$(dirname "$0")/.." && pwd)"
HOME_DIR="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
cp "$HOME_DIR/layouts/zc-powertool.json" "$REPO/layouts/zc-powertool.json"
rsync -a --delete --exclude '.*' --exclude '*.d.ts' --exclude jsconfig.json \
  "$HOME_DIR/mods/process-explorer/" "$REPO/packages/process-explorer/mods/process-explorer/"
for f in keys.json settings.json AGENTS.local.md; do cp "$HOME_DIR/$f" "$REPO/zc/$f"; done
echo "Copied. Review with: git -C \"$REPO\" status"
echo "Other mods are edited in packages/ and synced with: python3 docs/sync-mods.py"
