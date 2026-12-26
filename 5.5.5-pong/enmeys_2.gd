extends StaticBody2D

class_name enmeys2
@export var dir: int = -1
@export var hp = 10
@onready var hit = $AnimationPlayer

func _ready() -> void:
	z_index = 10
	
func _physics_process(delta: float) -> void:
		if Main.has_upgraded == false and PauseMenu.is_paused == false:
			position.x -= 00.4
		Hp.hps = hp
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is ball:
		hp -= Ball.dgn
		hp -= Ball.dgp
		$dg.text = str(Ball.dgn + Ball.dgp) 
		
		
		hit.play("hit")
		body.bounce_from_paddle(position.y, 65)
		$dg.text = str(Ball.dg)
		$dg.show()
		await get_tree().create_timer(1).timeout
		$dg.hide()
		
			
	if hp < 1:
		hit.play("hit")
		queue_free()
		Main.xp += 40
		Main.score += 1
		$AudioStreamPlayer2D.play()
