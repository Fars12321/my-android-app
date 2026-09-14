---
name: godot-mcp-node
description: 'Godot-MCP Node tools. Find, create, modify, reparent, reorder, duplicate, and delete nodes in the open scene tree.'
---

# Godot-MCP — Node

Find, create, modify, reparent, reorder, duplicate, and delete nodes in the open scene tree.

## Tools

- `node-find` — Find nodes in the open scene by path, name, or type.
- `node-create` — Create a new node (optionally instancing a sub-scene) under a parent, optionally at a specific sibling index.
- `node-modify` — Set properties on an existing node.
- `node-set-parent` — Reparent a node to a new parent in the scene tree.
- `node-reorder` — Move a node to a different position among its siblings (child order is layout order in a container).
- `node-duplicate` — Duplicate an existing node.
- `node-delete` — Delete a node from the scene tree.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
