extends BTAction
## مهمة LimboAI مخصصة: خطوة دورية.


func _tick(_delta: float) -> int:
	get_agent().patrol_step()
	return RUNNING
