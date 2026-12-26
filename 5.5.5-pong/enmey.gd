extends StaticBody2D
var ballpostion : Vector2
var dist: int
var moveby
var player_hight
var window_hight

func _ready() -> void:
	window_hight = get_viewport_rect().size.y
	player_hight = $"../player/charecterbody".get_size().y
	


func _physics_process(delta: float) -> void:
	ballpostion = $"../ball".position
	dist = position.y - ballpostion.y 
	
	if abs(dist) > Main.paddle_speed * delta:
		moveby = Main.paddle_speed * delta * (dist / abs(dist))
	else :
		moveby = dist
	
	position.y -= moveby
	position.y = clamp(position.y, player_hight / 2, window_hight - player_hight / 2)
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is ball:
		body.bounce_from_paddle(position.y, 100)
		$"../ball/enmey trail".emitting = true
