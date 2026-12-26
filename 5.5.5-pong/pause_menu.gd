extends ColorRect
@export var is_paused = false
#all of this is useless
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	is_paused = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("esc"):
		visible = true
		#this dos not work yet
		


func _on_exit_pressed() -> void:
	visible = false
	is_paused = false




func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
	
	


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scence/levels/menu.tscn")
