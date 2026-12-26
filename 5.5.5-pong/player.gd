extends StaticBody2D
var win_hight
var ph
@export var hp = 1
@onready var coll = $Collision
var shot = false
@export var SPEED = 500
@export var movingu = false
@export var movingd = false
func _ready() -> void:
	hp = 1
func _physics_process(delta: float) -> void:
	
	if hp < 1:
		$AnimationPlayer.play("end")
		await get_tree().create_timer(1.2333).timeout
		get_tree().change_scene_to_file("res://scence/levels/menu.tscn")
		hp = 1
	
	if Input.is_action_pressed("paddleup"):
		position.y -= SPEED * delta
		movingd = true
	if Input.is_action_pressed("paddledown"):
		position.y += SPEED * delta
		movingu = true
	else:
		movingu = false
		movingd = false
func _on_ball_bounce_body_entered(body: Node2D) -> void:
	if body is ball:
		body.bounce_from_paddle(position.y, 100)
		$"../ball/movment trail".emitting = true


	




	


func _on_down_pressed() -> void:
	position.y += 50



func _on_up_pressed() -> void:
	position.y -= 50
