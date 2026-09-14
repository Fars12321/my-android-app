---
name: godot-mcp-editor
description: 'Godot-MCP Editor tools. Read/modify editor application state and the current node selection.'
---

# Godot-MCP — Editor

Read/modify editor application state and the current node selection.

## Tools

- `editor-application-get-state` — Read editor application state (play mode, focus, etc.).
- `editor-application-set-state` — Change editor application state.
- `editor-selection-get` — Read the current editor node selection.
- `editor-selection-set` — Set the current editor node selection.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
