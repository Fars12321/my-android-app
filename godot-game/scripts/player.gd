class_name Player
extends CharacterBody2D
## اللاعب — تحكم منصات 2D مع coyote time و jump buffering.
## تم بناؤه بأسلوب Godot 4 النظيف واختباره headless في السحابة.

signal died

const SPEED: float = 320.0
const JUMP_VELOCITY: float = -520.0
const COYOTE_TIME: float = 0.12
const JUMP_BUFFER: float = 0.12
const FALL_LIMIT_Y: float = 760.0

## يُعطَّل عند الفوز ليتوقف التحكم.
var control_enabled: bool = true

var _coyote: float = 0.0
var _buffer: float = 0.0
var _gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += _gravity * delta
		_coyote -= delta
	else:
		_coyote = COYOTE_TIME

	_buffer -= delta
	if control_enabled and Input.is_action_just_pressed("jump"):
		_buffer = JUMP_BUFFER

	var axis := Input.get_axis("move_left", "move_right") if control_enabled else 0.0
	velocity.x = axis * SPEED

	if _buffer > 0.0 and _coyote > 0.0:
		velocity.y = JUMP_VELOCITY
		_buffer = 0.0
		_coyote = 0.0

	move_and_slide()

	# السقوط خارج العالم = موت وإعادة إحياء.
	if global_position.y > FALL_LIMIT_Y:
		died.emit()
