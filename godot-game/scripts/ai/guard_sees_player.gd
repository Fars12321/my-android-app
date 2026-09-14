extends BTCondition
## شرط LimboAI مخصص: هل يرى الحارس اللاعب؟


func _tick(_delta: float) -> int:
	return SUCCESS if get_agent().can_see_player() else FAILURE
