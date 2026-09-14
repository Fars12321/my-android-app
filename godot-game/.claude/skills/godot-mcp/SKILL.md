---
name: godot-mcp
description: 'Drive the Godot editor through Godot-MCP. Use when creating/editing scenes, nodes, resources, scripts, or capturing screenshots in a Godot project connected to an MCP server.'
---

# Godot-MCP

Godot-MCP exposes the Godot editor to an MCP client via the `godot_mcp` addon. The addon connects to an MCP server (cloud `ai-game.dev` by default, or a custom local server) and surfaces the tool families below. Invoke tools by their MCP names (e.g. `node-create`, `scene-open`).

## When to use

- The project is a Godot project with the `godot_mcp` addon enabled and connected.
- You need to read or mutate the open scene, project resources, or scripts programmatically.
- You want to verify a change visually with a screenshot, or inspect the editor log.

## Tool families

| Family | Tools | Use for |
| --- | --- | --- |
| Node | `node-find`, `node-create`, `node-modify`, `node-set-parent`, `node-reorder`, `node-duplicate`, `node-delete` | Find, create, modify, reparent, reorder, duplicate, and delete nodes in the open scene tree. |
| Scene | `scene-open`, `scene-save`, `scene-create`, `scene-list-opened`, `scene-get-data` | Open, save, create, list, and inspect Godot scenes (`.tscn`). |
| Resource | `resource-find`, `resource-get-data`, `resource-modify`, `resource-create`, `resource-move`, `resource-delete` | Find, read, modify, create, move, and delete Godot resources (`.tres`/`.res` and assets). |
| FileSystem | `filesystem-list`, `filesystem-reimport` | List and reimport project files through the Godot editor filesystem. |
| Script | `script-read`, `script-create`, `script-update`, `script-validate`, `script-delete`, `script-attach-to-node` | Read, create, update, delete, and attach GDScript / C# scripts. |
| Screenshot | `screenshot-viewport`, `screenshot-camera`, `screenshot-isolated` | Capture the editor viewport, a camera, or an isolated node as an image. |
| Editor | `editor-application-get-state`, `editor-application-set-state`, `editor-selection-get`, `editor-selection-set` | Read/modify editor application state and the current node selection. |
| Console | `console-get-logs`, `console-clear-logs` | Read and clear the editor/runtime log buffer. |
| Reflection | `reflection-method-find`, `reflection-method-call` | Discover and invoke engine methods reflectively via ReflectorNet. |
| RuntimeErrors | `runtime-errors-get`, `runtime-errors-clear` | Poll errors raised inside the RUNNING game (NOT the editor) — GDScript runtime errors, push_error/push_warning, shader errors, and C# unhandled/unobserved-Task exceptions, with multi-frame GDScript backtraces on Godot 4.5+. |
| Ping | `ping` | Liveness check — confirm the MCP connection to the Godot editor is alive. |
| Skills | `godot-skill-create`, `godot-skill-generate` | Author new MCP tools for the project and regenerate the SKILL.md files from the tools the editor currently has registered. |

See the per-family skill files in this directory for the tool list and usage of each family.
