extends CPUParticles2D

func _physics_process(delta: float) -> void:
	if Balltype.isfire == true:
		emitting = true
