extends ActionLeaf
## ورقة فعل (Beehave): خطوة دورية بين الحدود.


func tick(actor: Node, _blackboard: BeehaveBlackboard) -> int:
	actor.patrol_step()
	return BeehaveTree.RUNNING
