---
name: godot-mcp-scene
description: 'Godot-MCP Scene tools. Open, save, create, list, and inspect Godot scenes (`.tscn`).'
---

# Godot-MCP — Scene

Open, save, create, list, and inspect Godot scenes (`.tscn`).

## Tools

- `scene-open` — Open a scene file in the editor.
- `scene-save` — Save the current (or a specified) scene.
- `scene-create` — Create a new scene with a given root node.
- `scene-list-opened` — List the scenes currently open in the editor.
- `scene-get-data` — Read the structured node tree / data of a scene.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
