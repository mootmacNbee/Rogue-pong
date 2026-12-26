extends Sprite2D
class_name ballsprite
@export var isfire = false

func _physics_process(delta: float) -> void:
	if Upgrade.ability == "fire":
		texture = preload("res://fireball.png")
