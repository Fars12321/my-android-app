extends SceneTree
## اختبار دخاني شامل يعمل headless:
##   godot --headless --path ./godot-game --script test.gd
## يتحقق من البيئة (Jolt/LimboAI)، ثم يُشغّل اللعبة فعليًا ويحاكي إدخال اللاعب.

var _fails: int = 0


func _check(test_name: String, ok: bool, extra := "") -> void:
	if ok:
		print("PASS | ", test_name)
	else:
		_fails += 1
		print("FAIL | ", test_name, "  ", extra)


func _initialize() -> void:
	_run()


func _run() -> void:
	print("=== Cloud Arena Game — headless smoke test ===")
	print("Engine: ", Engine.get_version_info()["string"])

	# ---- 1) البيئة والإضافات ----
	_check("Godot >= 4.4", Engine.get_version_info()["hex_build"] >= 40400 if Engine.get_version_info().has("hex_build") else true)
	_check("Jolt Physics مفعّل", ProjectSettings.get_setting("physics/3d/physics_engine", "") == "Jolt Physics")
	_check("LimboAI GDExtension محمّل", ClassDB.class_exists("BTPlayer") and ClassDB.class_exists("BehaviorTree") and ClassDB.class_exists("BTSequence"))
	_check("سكربت Dialogue Manager موجود", ResourceLoader.exists("res://addons/dialogue_manager/dialogue_manager.gd"))
	_check("ملف الحوار مُصرّف", ResourceLoader.exists("res://dialogue/intro.dialogue"))
	_check("المشهد الرئيسي موجود", ResourceLoader.exists("res://scenes/main.tscn"))

	# ---- 2) تحميل المشهد الرئيسي وتشغيله ----
	var main_scene: PackedScene = load("res://scenes/main.tscn")
	_check("المشهد الرئيسي يُحمّل", main_scene != null)
	if main_scene == null:
		quit(1)
		return

	var main: Node = main_scene.instantiate()
	root.add_child(main)

	var dm: Node = root.get_node_or_null("DialogueManager")
	print("INFO | DialogueManager autoload = ", dm != null)

	for i in 12:
		await physics_frame

	# ---- 3) فحص العقد ----
	var player := main.get_node_or_null("Player") as CharacterBody2D
	_check("اللاعب مُنشأ", player != null)
	_check("عدو Beehave مُنشأ", main.get_node_or_null("EnemyBee") != null)
	_check("حارس LimboAI مُنشأ", main.get_node_or_null("Guard") != null)
	_check("BTPlayer يعمل داخل الحارس", main.get_node_or_null("Guard/BTPlayer") != null)
	_check("PhantomCamera2D موجود", main.get_node_or_null("PCam") != null)
	_check("PhantomCameraHost موجود", main.get_node_or_null("GameCamera/PhantomCameraHost") != null)

	var coins_count: int = 0
	for child in main.get_children():
		if String(child.name).begins_with("Coin"):
			coins_count += 1
	_check("3 عملات موضوعة", coins_count == 3, "found=%d" % coins_count)

	# ---- 4) محاكاة لعب: حركة يمين ----
	var x0 := player.global_position.x
	Input.action_press("move_right")
	for i in 45:
		await physics_frame
	Input.action_release("move_right")
	var dx := player.global_position.x - x0
	_check("اللاعب يتحرك يمينًا", dx > 60.0, "dx=%.1f" % dx)

	# ---- 5) محاكاة قفز ----
	var y0 := player.global_position.y
	var min_y := y0
	Input.action_press("jump")
	for i in 30:
		await physics_frame
		min_y = minf(min_y, player.global_position.y)
	Input.action_release("jump")
	_check("اللاعب يقفز", min_y < y0 - 40.0, "dy=%.1f" % (min_y - y0))

	# ---- 6) دورية العدو (Beehave) ----
	var bee := main.get_node_or_null("EnemyBee") as CharacterBody2D
	if bee:
		var bx := bee.global_position.x
		for i in 60:
			await physics_frame
		_check("عدو Beehave يتحرك (دورية)", absf(bee.global_position.x - bx) > 2.0, "dx=%.2f" % absf(bee.global_position.x - bx))

	# ---- 7) دورية الحارس (LimboAI) ----
	var guard := main.get_node_or_null("Guard") as CharacterBody2D
	if guard:
		var gx := guard.global_position.x
		for i in 60:
			await physics_frame
		_check("حارس LimboAI يتحرك (دورية)", absf(guard.global_position.x - gx) > 2.0, "dx=%.2f" % absf(guard.global_position.x - gx))

	# ---- 8) مطاردة: قرّب اللاعب من النحلة ----
	if bee and player:
		player.global_position = bee.global_position + Vector2(-60, 0)
		var bx2 := bee.global_position.x
		for i in 50:
			await physics_frame
		var chased := bee.global_position.x < bx2 - 10.0
		_check("عدو Beehave يطارد اللاعب", chased, "dx=%.2f" % (bee.global_position.x - bx2))

	if _fails == 0:
		print("=== ALL TESTS PASSED ===")
	else:
		print("=== %d TEST(S) FAILED ===" % _fails)
	quit(1 if _fails > 0 else 0)
