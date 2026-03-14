extends Node

func is_swappable(body: Node2D) -> bool:
	for child: Node in body.get_children():
		if child is Swappable_Component:
			return true
	return false
