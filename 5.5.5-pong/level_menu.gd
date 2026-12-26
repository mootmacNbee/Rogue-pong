extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("reverse")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	$AnimationPlayer.play("tran")
	$AudioStreamPlayer.play()
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://main.tscn")
	Main.xp = 0
	Ball.dgn = 3


func _on_button_2_pressed() -> void:
	$AnimationPlayer.play("tran")
	$AudioStreamPlayer2.play()
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://main2.tscn")
	Main.xp = 0
	Ball.dgn = 3


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scence/levels/menu.tscn")


func _on_button_3_pressed() -> void:
	$AnimationPlayer.play("tran")
	$AudioStreamPlayer3.play()
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://main3.tscn")
	Main.xp = 0
	Ball.dgn = 3


func _on_button_4_pressed() -> void:
	$AnimationPlayer.play("tran")
	$AudioStreamPlayer4.play()
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://main4.tscn")
	Main.xp = 0
	Ball.dgn = 3


func _on_button_5_pressed() -> void:
	$AnimationPlayer.play("tran")
	$AudioStreamPlayer5.play()
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://main5.tscn")
	Main.xp = 0
	Ball.dgn = 3
