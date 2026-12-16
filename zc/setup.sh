#!/bin/sh
# Installs this fork into a Herdr home.
#   zc/setup.sh          every mod, both layouts, and the shortcuts you have free
#   zc/setup.sh --mine   the same, plus zc's own keys.json, settings.json and AGENTS.local.md
#                        in place of yours (yours are kept as *.bak-<time>)
set -eu
REPO="$(cd "$(dirname "$0")/.." && pwd)"
HOME_DIR="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
MINE=0
case "${1:-}" in
  "") ;;
  --mine) MINE=1 ;;
  *) echo "usage: $0 [--mine]" >&2; exit 2 ;;
esac
[ -d "$HOME_DIR" ] || { echo "No Herdr home at $HOME_DIR: start Herdr once first." >&2; exit 1; }
command -v python3 >/dev/null || { echo "python3 is needed." >&2; exit 1; }

# Every packaged mod and the original layout, with the author's own tool.
python3 "$REPO/docs/sync-mods.py" --home "$HOME_DIR"

mkdir -p "$HOME_DIR/layouts"
cp "$REPO/layouts/zc-powertool.json" "$HOME_DIR/layouts/zc-powertool.json.tmp-setup"
mv "$HOME_DIR/layouts/zc-powertool.json.tmp-setup" "$HOME_DIR/layouts/zc-powertool.json"
echo "Installed layouts/zc-powertool.json"

stamp=$(date +%Y%m%d-%H%M%S)
if [ "$MINE" = 1 ]; then
  for f in keys.json settings.json AGENTS.local.md; do
    if [ -e "$HOME_DIR/$f" ] && ! cmp -s "$REPO/zc/$f" "$HOME_DIR/$f"; then
      cp "$HOME_DIR/$f" "$HOME_DIR/$f.bak-$stamp"
      echo "Kept your $f as $f.bak-$stamp"
    fi
    cp "$REPO/zc/$f" "$HOME_DIR/$f"
  done
  echo "Installed zc's keys.json, settings.json and AGENTS.local.md"
else
  # Add only the shortcuts this home has free; never replace one.
  python3 - "$REPO/zc/keys.json" "$HOME_DIR/keys.json" "$stamp" <<'PY'
import json, shutil, sys
source, dest, stamp = sys.argv[1:4]
wanted = json.load(open(source, encoding="utf-8"))
try:
    mine = json.load(open(dest, encoding="utf-8"))
except FileNotFoundError:
    mine = {}
added, taken = 0, []
for section, keys in wanted.items():
    have = mine.setdefault(section, {})
    for key, action in keys.items():
        if key not in have:
            have[key] = action
            added += 1
        elif have[key] != action:
            taken.append(f"  {section}  {key}: yours {have[key]!r}, zc's {action!r}")
if added:
    try:
        shutil.copyfile(dest, f"{dest}.bak-{stamp}")
    except FileNotFoundError:
        pass
    with open(dest, "w", encoding="utf-8") as out:
        json.dump(mine, out, indent=2, ensure_ascii=False)
        out.write("\n")
print(f"Added {added} shortcuts to keys.json")
if taken:
    print("Left as you have them:")
    print("\n".join(taken))
PY
fi

echo
echo "Done. Show the layout with:"
echo "  herdr-app do layout.switch '{\"name\":\"zc-powertool\"}'"
