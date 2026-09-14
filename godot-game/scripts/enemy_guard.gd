extends CharacterBody2D
## الحارس البنفسجي — ذكاء اصطناعي عبر LimboAI (GDExtension).
## الشجرة تُبنى برمجيًا: منتقي ديناميكي (مطاردة إن رأى اللاعب / دورية).

@export var patrol_min_x: float = 950.0
@export var patrol_max_x: float = 1130.0
@export var patrol_speed: float = 55.0
@export var chase_speed: float = 130.0
@export var detect_range: float = 260.0

var dir: float = 1.0
var bt_player: BTPlayer


func _ready() -> void:
	var tree := BehaviorTree.new()

	var selector := BTDynamicSelector.new()
	var chase_seq := BTSequence.new()
	chase_seq.add_child(load("res://scripts/ai/guard_sees_player.gd").new())
	chase_seq.add_child(load("res://scripts/ai/guard_chase.gd").new())
	selector.add_child(chase_seq)
	selector.add_child(load("res://scripts/ai/guard_patrol.gd").new())

	tree.root_task = selector

	bt_player = BTPlayer.new()
	bt_player.name = "BTPlayer"
	bt_player.behavior_tree = tree
	bt_player.set_scene_root_hint(self)
	bt_player.active = true
	add_child(bt_player)


func can_see_player() -> bool:
	var p := _get_player()
	return p != null and global_position.distance_to(p.global_position) <= detect_range


func chase_step() -> void:
	var p := _get_player()
	if p == null:
		return
	dir = signf(p.global_position.x - global_position.x)
	if dir == 0.0:
		dir = 1.0
	_step(dir * chase_speed)


func patrol_step() -> void:
	if global_position.x <= patrol_min_x:
		dir = 1.0
	elif global_position.x >= patrol_max_x:
		dir = -1.0
	_step(dir * patrol_speed)


func _step(vx: float) -> void:
	velocity.x = vx
	velocity.y += ProjectSettings.get_setting("physics/2d/default_gravity") * get_physics_process_delta_time()
	move_and_slide()


func _get_player() -> Node2D:
	var nodes := get_tree().get_nodes_in_group("player")
	return nodes[0] if nodes.size() > 0 else null
