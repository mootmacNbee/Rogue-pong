extends Button
var random_picker = randi_range(1, 7)
var wich = 0

#1 = fire, 2 = ice, 3 = dg1, 4 = dg2, 5 = sp1, 6 = sp2,
func _physics_process(delta: float) -> void:
	if random_picker == 1:
		
		text = "fireball"
		icon = preload("res://fireball.png")
		tooltip_text = "plus 2 damage"
		wich = 1
	if random_picker == 2:
		text = "iceball"
		icon = preload("res://normal.png")
		tooltip_text = "plus 2 damage"
		wich = 2
	if random_picker == 3:
		text = "damage plus 1"
		icon = preload("res://ball.png")
		tooltip_text = "plus 1 damage"
		wich = 3
	if random_picker == 4:
		text = "damage plus 2"
		icon = preload("res://ball.png")
		tooltip_text = "plus 2 damage"
		wich = 4
	if random_picker == 5:
		text = "speed plus 1"
		icon = preload("res://ball.png")
		tooltip_text = "plus 1 speed"
		wich = 5
	if random_picker == 6:
		text = "speed plus 2"
		icon = preload("res://ball.png")
		tooltip_text = "plus 2 speed"
		wich = 6
	if random_picker == 7:
		text = "player speed plus"
		icon = preload("res://2d sprites/1777491435035.png")
		tooltip_text = "player speed = 600"
