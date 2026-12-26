extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_scoring_zone_area_entered(area: Area2D) -> void:
	Main.score += 1
	Ball.position = $"starting point".position
	print("score")
	


func _on_damage_zone_area_entered(area: Area2D) -> void:
	if area == enmeys:
		area.queue_free()
		
	Sdsdsdsdsdsd.visv = true
	Main.hp -= 1
	Ball.position = $"starting point".position
	Ball.speed = 0
	
	TimerGlobal.start()
	await get_tree().create_timer(1).timeout
	Ball.position = $"starting point".position
	Ball.speed = 500
