extends RigidBody2D

class_name Trigger
@export var animation: AnimatedSprite2D
@export var button_area: Area2D

func _ready() -> void:
	button_area.body_entered.connect(_on_button_area_body_entered)
	animation.play(&"idle")

func _on_button_area_body_entered(body: Node2D) -> void:
	if body is Enemy:
		animation.play(&"triggered")
		await animation.animation_finished
		body.queue_free()
