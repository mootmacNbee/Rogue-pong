extends Sprite2D
var max = Vector2(30, 60)

@export var hpp = 0
@export var amout = 1
@export var score = 0
@export var score_multiplier = 1
@export var hp = 3
const  paddle_speed = 500
@export var xp = 0
@export var has_upgraded = false
func _ready() -> void:
	
	xp = 0
	hp = 3
	score = 0
	Sdsdsdsdsdsd.visv = false

func _physics_process(delta: float) -> void:
	#this make it so if you die it play an animation
	
	if hp <= 0:
		$"end animationplayer".play("end")
		await get_tree().create_timer(1.2333).timeout
		get_tree().change_scene_to_file("res://scence/levels/menu.tscn")
		
	#sdsdsdsdsdsdsdsdsds is useless okay
	Sdsdsdsdsdsd.tex = str(round(TimerGlobal.timerleft))
		
	
		

	#this make it upgrade
	if xp > 99:
		has_upgraded = true
		Upgrade.is_upgradeing = true
	
# this is what happends when you take dng
func _on_lose_area_entered(area: Area2D) -> void:
	if area == enmeys:
		area.queue_free()
		
	Sdsdsdsdsdsd.visv = true
	hp -= 1
	$ball.position = $"ballspawn zone".position
	$ball.speed = 0
	
	TimerGlobal.start()
	await get_tree().create_timer(1).timeout
	$ball.position = $"ballspawn zone".position
	$timer.visible = false
	$ball.speed = 500
	
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is ball:
		body.bounce_from_paddle(position.y, 120)








func de_on_body_entered(body: Node2D) -> void:
	if body is ball:
		get_tree().change_scene_to_file("res://scence/levels/menu.tscn")

#this is when the ball passed the enmey
func _on_score_body_entered(body: Node2D) -> void:
	score += 1
	$ball.position = $"ball starting area".position
	print("score")
	

#this is useless
func _on_time_timeout() -> void:
	Player.shot = false


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scence/levels/menu.tscn")
	
	


func _on_pause_pressed() -> void:
	get_tree().change_scene_to_file("res://pause_menu.tscn")


func _on_progress_bar_value_changed(value: float) -> void:
	if value >= 100:
		print("hi")
	get_tree().change_scene_to_file("res://boss fight 1.tscn")


func _on_v_scroll_bar_scrolling() -> void:
	pass # Replace with function body.


func _on_background_music_finished() -> void:
	$"background music".play()
