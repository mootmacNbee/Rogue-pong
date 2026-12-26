extends Node2D
var level_dng1 = 0
var cost_dng1 = 1
var level_speed = 0
var cost_speed = 1
var level_score = 0
var cost_score = 1
var cost_hp = 1
@export var level_hp = 0
var curselevel = 0
var cursecost = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



#this is for permanet upgardes
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Main.hpp = level_hp
	Enmeys.curseenmey = curselevel
	SpikeHairDude.cursehair = curselevel
	Enmeys4.wormercurse = curselevel
	Pacdude.cursepac = curselevel
	$"dg button".text = "dng +" + str(level_dng1)
	$"ball speed".text = "speed +" + str(level_speed)
	
	
	
	
	if level_dng1 >= 1:
		$level.texture = preload("res://2d sprites/1780339376251.png")
	if level_dng1 >= 2:
		$level2.texture = preload("res://2d sprites/1780339376251.png")
	if level_dng1 >= 3:
		$level3.texture = preload("res://2d sprites/1780339376251.png")
	if level_dng1 >= 4:
		$level4.texture = preload("res://2d sprites/1780339376251.png")
	if level_dng1 >= 5:
		$level5.texture = preload("res://2d sprites/1780339376251.png")
	if level_speed >= 1:
		$level6.texture = preload("res://2d sprites/1780339376251.png")
	if level_speed >= 2:
		$level7.texture = preload("res://2d sprites/1780339376251.png")
	if level_speed >= 3:
		$level8.texture = preload("res://2d sprites/1780339376251.png")
	if level_speed >= 4:
		$level9.texture = preload("res://2d sprites/1780339376251.png")
	if level_speed >= 5:
		$level10.texture = preload("res://2d sprites/1780339376251.png")
	if level_score >=1:
		$level11.texture = preload("res://2d sprites/1780339376251.png")
	if level_score >=2:
		$level12.texture = preload("res://2d sprites/1780339376251.png")
	if level_score >=3:
		$level13.texture = preload("res://2d sprites/1780339376251.png")
	if level_score >=4:
		$level14.texture = preload("res://2d sprites/1780339376251.png")
	if level_score >=5:
		$level15.texture = preload("res://2d sprites/1780339376251.png")
	if level_hp >=1:
		$level16.texture = preload("res://2d sprites/1780339376251.png")
	if level_hp >=2:
		$level17.texture = preload("res://2d sprites/1780339376251.png")
	if level_hp >=3:
		$level18.texture = preload("res://2d sprites/1780339376251.png")
	if level_hp >=4:
		$level19.texture = preload("res://2d sprites/1780339376251.png")
	if level_hp >=5:
		$level20.texture = preload("res://2d sprites/1780339376251.png")
	if curselevel >=1:
		$level21.texture = preload("res://2d sprites/1780339376251.png")
	if curselevel  >=2:
		$level22.texture = preload("res://2d sprites/1780339376251.png")
	if curselevel  >=3:
		$level23.texture = preload("res://2d sprites/1780339376251.png")
	if curselevel  >=4:
		$level24.texture = preload("res://2d sprites/1780339376251.png")
	if curselevel >= 5:
		$level25.texture = preload("res://2d sprites/1780339376251.png")
func _on_dg_button_pressed() -> void:
	if Main.score >= cost_dng1 and level_dng1 < 5:
		$AudioStreamPlayer.play()
		level_dng1 += 1
		Main.score -= cost_dng1
		Ball.dgp += level_dng1
		cost_dng1 += 1
	else:
		$AudioStreamPlayer2.play()


func _on_ball_speed_pressed() -> void:
	if Main.score >= cost_speed and level_speed < 5:
		$AudioStreamPlayer.play()
		level_speed += 1
		Main.score -= cost_speed
		Ball.speed += level_speed
		cost_speed += 1
	else:
		$AudioStreamPlayer2.play()


func _on_back_2_pressed() -> void:
	$AudioStreamPlayer3.play()
	await $AudioStreamPlayer3.finished
	get_tree().change_scene_to_file("res://scence/levels/menu.tscn")


func _on_score_multiplyer_pressed() -> void:
	if Main.score >= cost_score and level_score < 5:
		$AudioStreamPlayer.play()
		level_score += 1
		Main.score -= cost_score
		cost_score += 1
		Main.score_multiplier += 0.5
	else:
		$AudioStreamPlayer2.play()


func _on_hp__pressed() -> void:
	if Main.score >= cost_hp and level_hp < 5:
		$AudioStreamPlayer.play()
		level_hp += 1
		Main.score -= cost_hp
		cost_hp += 1
		Main.hpp += level_hp
	else:
		$AudioStreamPlayer2.play()


func _on_curse_pressed() -> void:
	pass # Replace with function body.
