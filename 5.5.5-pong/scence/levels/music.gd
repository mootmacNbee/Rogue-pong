extends Button
var presseds = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_pressed() -> void:
	$"../random music player".playing = false
	presseds = true
	icon = preload("res://pixil-frame-0-36.png")
	if presseds == true:
		$"../random music player".playing = true
		presseds = false
		icon = preload("res://pixil-frame-0-35.png")
