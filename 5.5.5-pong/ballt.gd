extends CPUParticles2D

func _physics_process(_delta: float) -> void:
	if Upgrade.ability == "ice":
		color = Color(0.0, 0.0, 83.312, 1.0)
	if Upgrade.ability == "fire":
		color = Color(0.942, 0.39, 0.0, 1.0)
