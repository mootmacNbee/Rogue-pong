extends Node2D
var save_path = "user://varible.save"

func _physics_process(delta: float) -> void:
	if Time.get_date_dict_from_system().month == 12:
		$Path2D/PathFollow2D/CPUParticles2D3.emitting = true
	else:
		$Path2D/PathFollow2D/CPUParticles2D3.emitting = false
		
		

func _ready() -> void:
	if Time.get_datetime_dict_from_system().month == 12:
		$"random music player".stop()
		$"random music player2".play()
	else :
		$"random music player".play()
		$"random music player2".stop()
	$"intro player".play("intro")
	
#this is when you start
func _on_new_run_pressed() -> void:
	$AudioStreamPlayer2.play()
	$"intro player".play("outro")
	await $"intro player".animation_finished
	get_tree().change_scene_to_file("res://level_menu2.tscn")
	
	
#this is for permanet upgrades
func _on_upgrade_pressed() -> void:
	$AudioStreamPlayer2.play()
	await $AudioStreamPlayer2.finished
	get_tree().change_scene_to_file("res://p_upgrades.tscn")
	
#quit game
func _on_quit_pressed() -> void:
	$"intro player".play("outro")
	await $"intro player".animation_finished
	get_tree().quit()



#done
func _on_optins_pressed() -> void:
	$AudioStreamPlayer2.play()
	$"intro player".play("outro")
	await $"intro player".animation_finished
	get_tree().change_scene_to_file("res://options.tscn")


func _on_button_pressed() -> void:
	$AudioStreamPlayer2.play()
	$"intro player".play("outro")
	await $"intro player".animation_finished
	save_game()


func _on_button_2_pressed() -> void:
	loadgame()
func save_game(): 
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(Main.score)
	file.store_var(Player.hp)
	file.store_var(Ball.dgp)
	file.store_var(Ball.speed)
func loadgame():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		Main.score = file.get_var(Main.score)
		Player.hp = file.get_var(Player.hp)
		Ball.dgp = file.get_var(Ball.dgp)
		Ball.speed = file.get_var(Ball.speed)
	else:
		print("oh no")
	


func _on_new_run_mouse_entered() -> void:
	$CPUParticles2D.emitting = true
	$CPUParticles2D2.emitting = true
	$AudioStreamPlayer.play()

#Done!!
func _on_tutorial_pressed() -> void:
	$AudioStreamPlayer2.play()
	$"intro player".play("outro")
	await $"intro player".animation_finished
	get_tree().change_scene_to_file("res://tutorial_screen.tscn")
	


func _on_charecter_pressed() -> void:
	$AudioStreamPlayer2.play()
	$"intro player".play("outro")
	await $"intro player".animation_finished
	get_tree().change_scene_to_file("res://characters.tscn")


func _on_pv_p_pressed() -> void:
	$AudioStreamPlayer2.play()
	$"intro player".play("outro")
	await $"intro player".animation_finished
	get_tree().change_scene_to_file("res://pv_p_mode.tscn")


func _on_coop_pressed() -> void:
	$AudioStreamPlayer2.play()
	$"intro player".play("outro")
	await $"intro player".animation_finished
	get_tree().change_scene_to_file("res://co_op_mode.tscn")


func _on_upgrade_mouse_entered() -> void:
	$AudioStreamPlayer.play()



func _on_quit_mouse_entered() -> void:
	$AudioStreamPlayer.play()


func _on_new_run_mouse_exited() -> void:
	$CPUParticles2D.emitting = false
	$CPUParticles2D2.emitting = false
