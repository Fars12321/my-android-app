extends ConditionLeaf
## ورقة شرطية (Beehave): نجاح إذا كان اللاعب ضمن مدى كشف العدو.


func tick(actor: Node, _blackboard: BeehaveBlackboard) -> int:
	return BeehaveTree.SUCCESS if actor.can_see_player() else BeehaveTree.FAILURE
