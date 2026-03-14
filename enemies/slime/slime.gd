extends Enemy

class_name Slime
@export var gravity_component: Gravity_Component

func _physics_process(delta: float) -> void:
	gravity_component.handle_gravity(self, delta)
	move_and_slide()
