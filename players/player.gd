extends CharacterBody2D

class_name Player


@export var max_speed: float
@export var acceleration: float
@export var jump_speed: float

@export_group("FIXED")
@export var gravity_component: Gravity_Component
@export var animation: AnimatedSprite2D
@export var cursor: Cursor

func _ready() -> void:
	cursor.perform_swap.connect(_on_perform_swap)

func _physics_process(delta: float) -> void:
	var direction: float = Input.get_axis("left", "right")
	
	gravity_component.handle_gravity(self, delta)
	
	if direction != 0.0:
		velocity.x = move_toward(velocity.x, direction * max_speed, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_speed

	move_and_slide()

func _process(_delta: float) -> void:
	var direction: float = Input.get_axis("left", "right")
	
	if direction < 0.0:
		animation.flip_h = true
	else:
		animation.flip_h = false
	
	cursor.global_position = get_global_mouse_position()

func _on_perform_swap(swappable: Node2D) -> void:
	var temp_position: Vector2 = position
	position = swappable.position
	swappable.position = temp_position 
