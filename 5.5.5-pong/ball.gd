extends CharacterBody2D
class_name ball
@export var dgn = 3
@export var dgp = 0
@export var speed: int = 500

var move_dir: Vector2 = Vector2(-1, 0)
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if Main.has_upgraded == false and PauseMenu.is_paused == false:
		velocity = move_dir * speed
	
	else:
		velocity = Vector2(0, 0)
	
	
	
	
	var collided = move_and_slide()
	if collided:
		move_dir.y *= -1
		$hitsound.play()



func bounce_from_paddle(paddle_y_pos, paddle_hight):
	var new_move_dir_y = (global_position.y - paddle_y_pos) / (paddle_hight/2)
	move_dir.y = new_move_dir_y
	move_dir.x *= -1
	$hitsound.play()
	

	
	
	
