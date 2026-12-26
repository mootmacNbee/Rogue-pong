extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.play()
	$AnimationPlayer.play("fade in")
	await get_tree().create_timer(1.8).timeout
	$AnimationPlayer.play("fade out")
	await $AudioStreamPlayer.finished
	get_tree().change_scene_to_file("res://scence/levels/menu.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
