---
name: godot-mcp-ping
description: 'Godot-MCP Ping tools. Liveness check — confirm the MCP connection to the Godot editor is alive.'
---

# Godot-MCP — Ping

Liveness check — confirm the MCP connection to the Godot editor is alive.

## Tools

- `ping` — Return `pong` (or the echoed message) to confirm connectivity.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
