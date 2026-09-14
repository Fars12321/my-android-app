# AGENTS.md — دليل الوكيل لمستودع my-android-app

هذا المستودع يحوي الآن بيئة تطوير ألعاب Godot سحابية كاملة.

## البيئة

- **Godot**: 4.7.2-stable official على `/usr/local/bin/godot` (أو `~/.local/bin/godot`).
  - إن لم يوجد: `bash tools/setup-godot.sh` (يسحب الأرشيف من تاريخ git أو يُعيد تشغيل `tools/godot-trigger.txt` عبر Actions).
- **المشروع**: `godot-game/` — انظر `godot-game/README.md`.
- **الشبكة**: مضيفو GitHub Releases وai-game.dev وDocker **محجوبة**. المسموح: github.com، api.github.com، codeload، npm، pypi.
- لجلب أصول من GitHub Releases استخدم workflows الجاهزة:
  - `.github/workflows/fetch-godot.yml` → عدّل `tools/godot-trigger.txt`
  - `.github/workflows/fetch-asset.yml` → عدّل `tools/asset-trigger.txt` بصيغة `REPO=<owner/repo> TAG=<tag> ASSET=<name>`

## الاختبار

```bash
godot --headless --path ./godot-game --script test.gd   # 19 فحصًا — يجب أن ينتهي بـ ALL TESTS PASSED
godot --headless --path ./godot-game --import           # 0 أخطاء سكربت
```

## المهارات المثبتة (اعتمد عليها عند تطوير اللعبة)

1. **`/.claude/skills/`** — 259 مهارة:
   - GodotPrompter (55): `godot-project-setup`, `player-controller`, `state-machine`, `physics-system`, `camera-system`, `dialogue-system`, `beehave`, `limboai`, `phantom-camera`, `popochiu`, `dialogue-manager`…
   - Godot Game Dev Studio (189): `gamedev-*`, `godot-*`, `studio-*`
   - @modastar/godot-skills (15): `godot-character-body`…
2. **`godot-game/.claude/skills/`** — 13 مهارة godot-mcp (سيناريو/محرر/لقطة/أخطاء التشغيل).
3. **`~/.claude/plugins/libre-gamedev-*`** — 20 إضافة LibreGameDev + مرجع `docs/` في `/home/user/skill-repos/LibreGameDev-Claude-Code/docs`.

## MCP (godot-editor-mcp)

```bash
# طرفية 1: خادم MCP (وضع HTTP على 9090 + جسر للمحرر على 9080)
GODOT_MCP_TRANSPORT=http godot-editor-mcp
# طرفية 2: محرر headless تتصل إضافته بالجسر تلقائيًا
godot --headless --editor --path godot-game
```

- اضبط العميل على `http://127.0.0.1:9090/mcp`.
- فعّل المجموعات عبر أدوات `godot_list_toolsets` / `godot_enable_toolset` (المعامل اسمه `category`).
- الوضع الافتراضي: `core` + `inspection` فقط؛ الكتابة عبر `godot_scripts_write` (المعامل `script_path`).
