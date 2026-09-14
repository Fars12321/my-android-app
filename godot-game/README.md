# Cloud Arena Game

لعبة منصات 2D مبنية بالكامل في السحابة (بيئة Arena sandbox) عبر Godot **4.7.2-stable** headless — دون أي محرر مرئي.

## التشغيل

```bash
# تشغيل اللعبة (يتطلب شاشة)
godot --path .

# اختبار دخاني شامل headless (19 فحصًا)
godot --headless --path . --script test.gd

# فحص الاستيراد فقط
godot --headless --path . --import

# تشغيل مؤطر ثم خروج (CI)
godot --headless --path . --quit-after 240
```

## التحكم

| مفتاح | إجراء |
|---|---|
| A/D أو الأسهم | حركة |
| Space/W/↑ | قفز (مع coyote time + jump buffer) |
| E | التحدث مع المرشد NPC |

## المحتوى

- **مشهد رئيسي** `scenes/main.tscn`: أرضية + 4 منصات + جدران.
- **لاعب** `player.tscn`: CharacterBody2D.
- **كاميرا** `GameCamera` (Camera2D + PhantomCameraHost) تتبع اللاعب عبر `PCam` (PhantomCamera2D, follow_mode=SIMPLE).
- **عدو 1 (Beehave)**: شجرة سلوك عقدية — `Selector( Sequence(IsPlayerNear, Chase), Patrol )`.
- **عدو 2 (LimboAI)**: `BTPlayer` مع شجرة تُبنى برمجيًا — `BTDynamicSelector( BTSequence(GuardSeesPlayer, GuardChase), GuardPatrol )`.
- **NPC + حوار**: ملف `dialogue/intro.dialogue` يعمل عبر Dialogue Manager.
- **3 عملات + هدف**: HUD يعرض العدّاد وشاشة الفوز.

## الإضافات المفعّلة (project.godot → editor_plugins)

| الإضافة | مصدرها | ملاحظة |
|---|---|---|
| Beehave | bitbrain/beehive (main) | رُقّعت: إعادة تسمية صنفها `Blackboard` → `BeehaveBlackboard` لتوافق صنف Godot 4.7 الأصلي |
| Dialogue Manager | nathanhoad/godot_dialogue_manager | autoload `DialogueManager` |
| godot_mcp | hybridindie/godot-mcp (v2026.09.10) | يجسّر المحرر إلى MCP (ws://127.0.0.1:9080) |
| Phantom Camera | ramokz/phantom-camera | autoload `PhantomCameraManager` |
| Popochiu | carenalgas/popochiu | autoloads + scaffold `game/gui` (أنشأه الوكيل) |
| LimboAI | limbonaut/limboai v1.8.1 GDExtension | ثنائيات Linux x86_64 فقط (الباقي موجود في الأرشيف الأصلي) |

## ملاحظات سحابية

- ثنائي المحرك يُثبَّت عبر `tools/setup-godot.sh` (السحابة تحجب GitHub Releases؛ الملف موجود في تاريخ git).
- Ziva غير قابل للتثبيت هنا (مستودعه توثيقي فقط؛ يتطلب مثبّتًا من ziva.sh).
