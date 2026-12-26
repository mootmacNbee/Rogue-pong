extends Node2D




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Main.has_upgraded_mine == true:
		print("has upgraded mine")
		$"wait time".start()
		

func _on_wait_time_timeout() -> void:
	print("has placed")
	$"wait time".start()
