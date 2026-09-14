---
name: godot-mcp-reflection
description: 'Godot-MCP Reflection tools. Discover and invoke engine methods reflectively via ReflectorNet.'
---

# Godot-MCP — Reflection

Discover and invoke engine methods reflectively via ReflectorNet.

## Tools

- `reflection-method-find` — Find methods on an engine type by name/signature.
- `reflection-method-call` — Invoke a method reflectively with serialized arguments.

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
