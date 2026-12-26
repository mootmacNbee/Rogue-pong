extends Marker2D
@export var posy = position.y
@export var posx = position.x
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	posx = Player.position.x
	posy = Player.position.y
	
