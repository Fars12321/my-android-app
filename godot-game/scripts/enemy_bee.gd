extends CharacterBody2D
## عدو "النحلة الأحمر" — شجرة سلوك Beehave: مطاردة إن رأى اللاعب، وإلا دورية.

@export var patrol_min_x: float = 560.0
@export var patrol_max_x: float = 800.0
@export var patrol_speed: float = 70.0
@export var chase_speed: float = 150.0
@export var detect_range: float = 230.0

var dir: float = 1.0


## الشرط المستخدم في ورقة Beehave الشرطية.
func can_see_player() -> bool:
	var p := _get_player()
	return p != null and global_position.distance_to(p.global_position) <= detect_range


## أوراق Beehave تستدعي هذه الخطوات.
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
