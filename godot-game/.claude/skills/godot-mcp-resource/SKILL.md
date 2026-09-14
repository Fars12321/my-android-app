---
name: godot-mcp-resource
description: 'Godot-MCP Resource tools. Find, read, modify, create, move, and delete Godot resources (`.tres`/`.res` and assets).'
---

# Godot-MCP — Resource

Find, read, modify, create, move, and delete Godot resources (`.tres`/`.res` and assets).

## Tools

- `resource-find` — Find resource files under `res://` by path or type.
- `resource-get-data` — Read the structured data of a resource.
- `resource-modify` — Set properties on an existing resource.
- `resource-create` — Create a new resource of a given type.
- `resource-move` — Move/rename a resource within the project.
- `resource-delete` — Delete a resource file from the project.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
