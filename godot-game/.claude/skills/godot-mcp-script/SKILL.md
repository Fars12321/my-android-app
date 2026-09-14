---
name: godot-mcp-script
description: 'Godot-MCP Script tools. Read, create, update, delete, and attach GDScript / C# scripts.'
---

# Godot-MCP — Script

Read, create, update, delete, and attach GDScript / C# scripts.

## Tools

- `script-read` — Read the source of a script file.
- `script-create` — Create a new script file.
- `script-update` — Replace or patch the contents of a script.
- `script-validate` — Validate GDScript (.gd) files and return structured parse/compile diagnostics.
- `script-delete` — Delete a script file.
- `script-attach-to-node` — Attach a script to a node in the scene.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
