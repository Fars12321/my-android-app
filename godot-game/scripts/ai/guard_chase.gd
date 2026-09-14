extends BTAction
## مهمة LimboAI مخصصة: خطوة مطاردة.


func _tick(_delta: float) -> int:
	get_agent().chase_step()
	return RUNNING
