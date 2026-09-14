---
name: godot-mcp-screenshot
description: 'Godot-MCP Screenshot tools. Capture the editor viewport, a camera, or an isolated node as an image.'
---

# Godot-MCP — Screenshot

Capture the editor viewport, a camera, or an isolated node as an image.

## Tools

- `screenshot-viewport` — Capture the editor viewport.
- `screenshot-camera` — Capture from a specific camera.
- `screenshot-isolated` — Capture an isolated node/subtree.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
