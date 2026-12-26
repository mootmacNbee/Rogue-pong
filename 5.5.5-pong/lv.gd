extends Label
#var level = 0
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#if Main.has_upgraded == true:
		#level = randi() % 2 + 1
		#if level == 1:
			##text = str(1)
			#$"../upgrade dg + 2".queue_free()
		#elif level == 2:
			#text = str(2)
			#$"../upgrade dg + 1".queue_free()
