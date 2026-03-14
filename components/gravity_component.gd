extends Node
class_name Gravity_Component

func handle_gravity(body: CharacterBody2D, delta: float) -> void:
	if !body.is_on_floor():
		body.velocity.y = min(body.velocity.y + Constants.GRAVITY * delta, Constants.TERMINAL_SPEED)
