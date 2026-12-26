extends StaticBody2D
class_name pacdude
@export var dir: int = -1
@export var hp = 15
@onready var hit = $AnimationPlayer
@export var cursepac = 0
func _ready() -> void:
	z_index = 10
	hp += cursepac + Options.di
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
		if Main.has_upgraded == false:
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
		Main.score += 4
