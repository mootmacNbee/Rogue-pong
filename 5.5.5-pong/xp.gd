extends HSlider



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	value = Main.xp
	if value > 99:
		value = max_value
