---
name: godot-mcp-filesystem
description: 'Godot-MCP FileSystem tools. List and reimport project files through the Godot editor filesystem.'
---

# Godot-MCP — FileSystem

List and reimport project files through the Godot editor filesystem.

## Tools

- `filesystem-list` — List files/folders under a `res://` path.
- `filesystem-reimport` — Trigger a reimport of project assets.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
