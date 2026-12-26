extends StaticBody2D
var win_hight
var ph
@onready var coll = $CollisionShape2D
func _ready() -> void:
	win_hight = get_viewport_rect().size.y
	ph = $ColorRect.get_size().y
	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("w"):
		position.y -= get_parent().paddle_speed * delta
	if Input.is_action_pressed("s"):
		position.y += get_parent().paddle_speed * delta
	position.y = clamp(position.y, ph / 2, win_hight - ph / 2)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is ball:
		body.bounce_from_paddle(position.y, 120 * 3)
		
