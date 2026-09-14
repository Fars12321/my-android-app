extends Node2D
## الموجّه الرئيسي للعبة: العملات، التلميحات، الفوز، وإعادة الإحياء.

const TOTAL_COINS: int = 3
const SPAWN_POINT: Vector2 = Vector2(120, 480)

var coins: int = 0
var won: bool = false

@onready var player: Player = $Player
@onready var _coins_label: Label = $HUD/CoinsLabel
@onready var _hint_label: Label = $HUD/HintLabel
@onready var _win_label: Label = $HUD/WinLabel


func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("16213e"))
	add_to_group("game")
	player.died.connect(_on_player_died)
	_update_coins()
	_hint_label.text = ""


## تُستدعى من العملات عبر مجموعة "game".
func add_coin() -> void:
	coins += 1
	_update_coins()


## تُستدعى من NPC لإظهار تلميح.
func show_hint(text: String) -> void:
	_hint_label.text = text


## تُستدعى من منطقة الهدف.
func win() -> void:
	if won:
		return
	won = true
	_win_label.visible = true
	player.control_enabled = false
	show_hint("")


func _update_coins() -> void:
	_coins_label.text = "العملات: %d / %d" % [coins, TOTAL_COINS]


func _on_player_died() -> void:
	if won:
		return
	player.global_position = SPAWN_POINT
	player.velocity = Vector2.ZERO
