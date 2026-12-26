extends StaticBody2D
class_name wormer
@export var dir: float = -1.5
@export var hp = 8
@export var wormercurse = 0

func _ready() -> void:
	z_index = 10
	hp += wormercurse + Options.di
	
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
		if Main.has_upgraded == false and PauseMenu.is_paused == false:
			position.x -= 0.4
			
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is ball:
		$AudioStreamPlayer.play()
		$CPUParticles2D.emitting = true
		hp -= Ball.dgn
		hp -= Ball.dgp
		$dg.text = str(Ball.dgn + Ball.dgp) 
		
		
		body.bounce_from_paddle(position.y, 420)
		
		$dg.show()
		await get_tree().create_timer(1).timeout
		$dg.hide()
		
			
			
	if hp < 1:
		queue_free()
		Main.xp += 100
		Main.score += 5
	
