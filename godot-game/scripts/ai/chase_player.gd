extends ActionLeaf
## ورقة فعل (Beehave): خطوة مطاردة نحو اللاعب.


func tick(actor: Node, _blackboard: BeehaveBlackboard) -> int:
	actor.chase_step()
	return BeehaveTree.RUNNING
