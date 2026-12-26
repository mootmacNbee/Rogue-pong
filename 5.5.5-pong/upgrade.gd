extends Node2D
var has_upgraded = false
@export var is_upgradeing = false
@export var wich_upgrade = "none"
@export var ability = ""
@export var slot1 = 0
@export var slot2 = 0
@export var slot3 = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if Main.has_upgraded == true:
		show()
		
			
		

	
func upgrade(wichs: String, speed: int, dg: int):
	
	hide()
	is_upgradeing = false
	Main.xp = 0
	$".".hide()
	wich_upgrade = wichs
	Ball.speed += speed
	Ball.dgn += dg
	Main.has_upgraded = false
	

	




func _on_upgrade_pressed() -> void:
	if $upgrade.wich == 1:
		upgrade("fire", 0, 2)
		
		ability = "fire"
		if slot1 == 0:
			slot1 = 1
		elif slot2 == 0:
			slot2 = 1
		elif slot3 == 0:
			slot3 = 1
	if $upgrade.wich == 2:
		upgrade("ice", 0, 2)
		ability = "ice"
		if slot1 == 0:
			slot1 = 2
		elif slot2 == 0:
			slot2 = 2
		elif slot3 == 0:
			slot3 = 2
	if $upgrade.wich == 3:
		upgrade("fire", 0, 1)
		if slot1 == 0:
			slot1 = 3
		elif slot2 == 0:
			slot2 = 3
		elif slot3 == 0:
			slot3 = 3
	if $upgrade.wich == 4:
		upgrade("ice", 0, 2)
		if slot1 == 0:
			slot1 = 4
		elif slot2 == 0:
			slot2 = 4
		elif slot3 == 0:
			slot3 = 4
	if $upgrade.wich == 5:
		upgrade("fire", 100, 0)
		if slot1 == 0:
			slot1 = 5
		elif slot2 == 0:
			slot2 = 5
		elif slot3 == 0:
			slot3 = 5
	if $upgrade.wich == 6:
		upgrade("ice", 200, 0)
		if slot1 == 0:
			slot1 = 6
		elif slot2 == 0:
			slot2 = 6
		elif slot3 == 0:
			slot3 = 6
	if $upgrade.wich == 7:
		Player.SPEED = 600
	$upgrade.wich = 0
	$upgrade.random_picker = randi_range(1, 6)
	$upgrade3.wich = 0
	$upgrade3.random_picker = randi_range(1, 6)
	$upgrade2.wich = 0
	$upgrade2.random_picker = randi_range(1, 6)
func _on_upgrade_2_pressed() -> void:
	if $upgrade2.wich == 1:
		upgrade("fire", 0, 2)
		if slot1 == 0:
			slot1 = 1
		elif slot2 == 0:
			slot2 = 1
		elif slot3 == 0:
			slot3 = 1
	if $upgrade2.wich == 2:
		upgrade("ice", 0, 2)
		if slot1 == 0:
			slot1 = 2
		elif slot2 == 0:
			slot2 = 2
		elif slot3 == 0:
			slot3 = 2
	if $upgrade2.wich == 3:
		upgrade("fire", 0, 1)
		if slot1 == 0:
			slot1 = 3
		elif slot2 == 0:
			slot2 = 3
		elif slot3 == 0:
			slot3 = 3
	if $upgrade2.wich == 4:
		upgrade("ice", 0, 2)
		if slot1 == 0:
			slot1 = 4
		elif slot2 == 0:
			slot2 = 4
		elif slot3 == 0:
			slot3 = 4
	if $upgrade2.wich == 5:
		upgrade("fire", 100, 0)
		if slot1 == 0:
			slot1 = 5
		elif slot2 == 0:
			slot2 = 5
		elif slot3 == 0:
			slot3 = 5
	if $upgrade2.wich == 6:
		upgrade("ice", 200, 0)
		if slot1 == 0:
			slot1 = 6
		elif slot2 == 0:
			slot2 = 6
		elif slot3 == 0:
			slot3 = 6
	if $upgrade2.wich == 7:
		Player.SPEED = 600
	$upgrade.wich = 0
	$upgrade.random_picker = randi_range(1, 6)
	$upgrade3.wich = 0
	$upgrade3.random_picker = randi_range(1, 6)
	$upgrade2.wich = 0
	$upgrade2.random_picker = randi_range(1, 6)


func _on_upgrade_3_pressed() -> void:
	if $upgrade3.wich == 1:
		upgrade("fire", 0, 2)
		if slot1 == 0:
			slot1 = 1
		elif slot2 == 0:
			slot2 = 1
		elif slot3 == 0:
			slot3 = 1
	if $upgrade3.wich == 2:
		upgrade("ice", 0, 2)
		if slot1 == 0:
			slot1 = 2
		elif slot2 == 0:
			slot2 = 2
		elif slot3 == 0:
			slot3 = 2
	if $upgrade3.wich == 3:
		upgrade("fire", 0, 1)
		if slot1 == 0:
			slot1 = 3
		elif slot2 == 0:
			slot2 = 3
		elif slot3 == 0:
			slot3 = 3
	if $upgrade3.wich == 4:
		upgrade("ice", 0, 2)
		if slot1 == 0:
			slot1 = 4
		elif slot2 == 0:
			slot2 = 4
		elif slot3 == 0:
			slot3 = 4
	if $upgrade3.wich == 5:
		upgrade("fire", 100, 0)
		if slot1 == 0:
			slot1 = 5
		elif slot2 == 0:
			slot2 = 5
		elif slot3 == 0:
			slot3 = 5
	if $upgrade3.wich == 6:
		upgrade("ice", 200, 0)
		if slot1 == 0:
			slot1 = 6
		elif slot2 == 0:
			slot2 = 6
		elif slot3 == 0:
			slot3 = 6
	if $upgrade3.wich == 7:
		Player.SPEED = 600
	$upgrade.wich = 0
	$upgrade.random_picker = randi_range(1, 6)
	$upgrade3.wich = 0
	$upgrade3.random_picker = randi_range(1, 6)
	$upgrade2.wich = 0
	$upgrade2.random_picker = randi_range(1, 6)
