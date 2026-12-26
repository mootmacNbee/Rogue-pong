extends Node2D

var code1 = randi() % 9 + 1
var code2 = randi() % 9 + 1
var code3 = randi() % 9 + 1
var code4 = randi() % 9 + 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Code.text = str(code1) + str(code2) + str(code3) + str(code4)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_drop_pressed() -> void:
	get_tree().change_scene_to_file("res://co_op_mode.tscn")
