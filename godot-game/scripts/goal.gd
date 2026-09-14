extends Area2D
## منطقة الهدف النهائي — الوصول إليها يعني الفوز.

func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().call_group("game", "win")
