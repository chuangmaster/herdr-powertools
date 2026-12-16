# This machine's Herdr setup

Installed from the `zc` branch of a fork of Herdr Power Tools
(github.com/stefanoginella/herdr-powertools) with `zc/setup.sh --mine`.
The checkout is the source of truth; this home holds copies.

## Layouts

- `zc-powertool` ("ZC Power Tool") is the layout in daily use: `herdr-powertools`
  plus a `processes` child in the right panel stack `panel-body`, showing the
  `process-explorer` mod (CPU, memory, processes, ports, kill).
- `herdr-powertools` is the author's layout, unchanged.

## Changing things

- Change mods in the checkout's `packages/`, then run `python3 docs/sync-mods.py`.
  Edits made to a Power Tools mod in this home are overwritten by the next sync.
- The zc layout, `process-explorer`, `keys.json`, `settings.json` and this file can be
  edited here; `zc/backup.sh` copies them back to the checkout to commit.
- The Processes button on the tab bar is one entry (`id: "processes"`) in
  `packages/hide-names/mods/tabs-names/panels.js`.

## Keys

- `cmd-p` opens Power Tools' Go To (Herdr's own `picker` is still in the palette).
