extends AudioStreamPlayer2D




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if playing:
		pitch_scale = randi_range(0.10, 3)
