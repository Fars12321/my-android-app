extends Area2D
## مرشد NPC يبدأ حوارًا عبر Dialogue Manager عند الضغط على "interact".

const DIALOGUE := preload("res://dialogue/intro.dialogue")

var _player_in_range: bool = false
var _talking: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		_player_in_range = true
		get_tree().call_group("game", "show_hint", "اضغط E للتحدث مع المرشد")


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		_player_in_range = false
		get_tree().call_group("game", "show_hint", "")


func _unhandled_input(event: InputEvent) -> void:
	if _player_in_range and not _talking and event.is_action_pressed("interact"):
		_talking = true
		DialogueManager.show_dialogue_balloon(DIALOGUE, &"guide")
		await DialogueManager.dialogue_ended
		_talking = false
