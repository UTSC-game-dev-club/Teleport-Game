extends Area2D

class_name Cursor

@onready var entity: Entity = null
@export var hover: Sprite2D

signal perform_swap(entity: Entity)

func _ready() -> void:
	show()
	hover.hide()

func _on_body_entered(body: Node2D) -> void:
	if body is Entity:
		entity = body
		hover.position = Vector2.ZERO
		hover.show()

func _on_body_exited(_body: Node2D) -> void:
	var bodies: Array[Node2D] = get_overlapping_bodies()
	
	hover.hide()
	entity = null
	for body: Node2D in bodies:
		if body is Entity:
			entity = body
			hover.position = Vector2.ZERO
			hover.show()
			return
	

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("mouse_click"):
		if entity != null:
			perform_swap.emit.call_deferred(entity)
