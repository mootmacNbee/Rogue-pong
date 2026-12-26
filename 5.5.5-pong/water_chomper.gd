extends StaticBody2D
class_name chomper_water
@export var dir: int = -1
@export var hp = 3
@onready var hit = $AnimationPlayer
@export var curseenmey = 0
func _ready() -> void:
	z_index = 10
	hp += curseenmey
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
		if Main.has_upgraded == false and PauseMenu.is_paused == false:
			position.x -= 0.55345
			$AnimationPlayer.play("walk")
		
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is ball:
		
		$CPUParticles2D.emitting = true
		hp -= Ball.dgn
		hp -= Ball.dgp
		body.bounce_from_paddle(position.y, 420)
		$dg.text = str(Ball.dgn + Ball.dgp) 
		
		$dg.show()
		await get_tree().create_timer(1).timeout
		$dg.hide()
		
			
			
	if hp < 1:
		queue_free()
		Main.xp += 50
		Main.score += 1 * Main.score_multiplier 
	
		


func _on_area_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
