extends Area2D

class_name Cursor

@onready var swappable: Node2D = null
@export var hover: Sprite2D
@export var cooldown_animation: AnimationPlayer

signal perform_swap(swappable: Node2D)

func _ready() -> void:
	show()
	hover.hide()

func _on_body_entered(body: Node2D) -> void:
	if Interfaces.is_swappable(body):
		swappable = body
		hover.position = Vector2.ZERO
		hover.show()

func _on_body_exited(_body: Node2D) -> void:
	var bodies: Array[Node2D] = get_overlapping_bodies()
	
	hover.hide()
	swappable = null
	for body: Node2D in bodies:
		if Interfaces.is_swappable(body):
			swappable = body
			hover.position = Vector2.ZERO
			hover.show()
			return

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("mouse_click"):
		if cooldown_animation.is_playing():
			return
		cooldown_animation.play(&"play")
		if swappable != null:
			perform_swap.emit.call_deferred(swappable)
			
