---
name: godot-mcp-console
description: 'Godot-MCP Console tools. Read and clear the editor/runtime log buffer.'
---

# Godot-MCP — Console

Read and clear the editor/runtime log buffer.

## Tools

- `console-get-logs` — Read collected editor/runtime log entries.
- `console-clear-logs` — Clear the collected log buffer.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
