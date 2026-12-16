# Process Explorer

Every process of this computer with its CPU, memory and the ports it
listens on. Type to filter by name, PID or port (`:5173` matches ports only), sort by a
column, select a row, then terminate or force kill it.

Above the list, one line gives the load, swap and memory pressure, which the sidebar's Machine
Stats does not show. The gear's **Overview** setting switches it to the full CPU and memory card,
or off.

Runs `ps`, `lsof`, `vm_stat` and `sysctl` on macOS (the commands for Linux and Windows are in
`sources.js`), on this computer only. Place it in a layout as a block with id `processes`:

```json
{ "id": "processes", "type": "block", "content": { "mod": "process-explorer" } }
```

It also opens as a dialog with `mod.open {name: "process-explorer"}`. Apache-2.0.
