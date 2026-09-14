---
name: godot-mcp-skills
description: 'Godot-MCP Skills tools. Author new MCP tools for the project and regenerate the SKILL.md files from the tools the editor currently has registered.'
---

# Godot-MCP — Skills

Author new MCP tools for the project and regenerate the SKILL.md files from the tools the editor currently has registered.

## Tools

- `godot-skill-create` — Write a new C# (`.cs`) MCP tool file into the project under `res://`. The tool becomes callable after the project is rebuilt (Godot builds C# out-of-band). The file must declare an `[AiToolType]` partial class whose methods carry `[AiTool]`, and every Godot API call must be marshalled onto the editor main thread.
- `godot-skill-generate` — Regenerate every `SKILL.md` from the tools currently registered in the editor, into the selected AI agent's skills folder (or a project-relative `path` override).

## Notes

- All editor-driving tools run on the Godot editor main thread; effects are applied to the live editor state.
- Results are returned as structured data (ReflectorNet-serialized), not free-form text.
