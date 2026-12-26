extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Main.hp == 1:
		$hp2.visible = false
		$hp3.visible = false
		texture = preload("res://2d sprites/borokenhart.png")
	if Main.hp >= 2:
		texture = preload("res://2d sprites/hart.png")
	if Main.hp >= 3:
		$hp2.visible = true
		$hp2.texture = preload("res://2d sprites/borokenhart.png")
	if Main.hp >= 4:
		$hp2.texture = preload("res://2d sprites/hart.png")
	if Main.hp  >= 5:
		$hp3.visible = true
		$hp3.texture = preload("res://2d sprites/borokenhart.png")
	if Main.hp == 6:
			$hp3.texture = preload("res://2d sprites/hart.png")
