extends Path2D
var wavenumber = 0
var time = 0
var amout_of_times = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$waves.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Main.has_upgraded == false:
		$time.text = "next wave:" + str(round($waves.time_left))
	
			
	
func spawn1():
	var enmeysblue = preload("res://water dude.tscn").instantiate() as StaticBody2D
	
	%PathFollow2D.progress_ratio = randf()
	enmeysblue.global_position.y = %PathFollow2D.global_position.y
	add_child(enmeysblue)
func spawn2():
	var enmeys9 = preload("res://underwater1.tscn").instantiate() as StaticBody2D
	
	%PathFollow2D.progress_ratio = randf()
	enmeys9.global_position.y = %PathFollow2D.global_position.y
	add_child(enmeys9)
func spawn3():
	var water_chomp = preload("res://water chomper.tscn").instantiate() as StaticBody2D
	%PathFollow2D3.progress_ratio = randf()
	water_chomp.global_position.y = %PathFollow2D3.global_position.y
	add_child(water_chomp)
	print("spawn")
func spawn4():
	var fishy = preload("res://fishy.tscn").instantiate() as StaticBody2D
	%PathFollow2D3.progress_ratio = randf()
	fishy.global_position.y = %PathFollow2D3.global_position.y
	add_child(fishy)
	print("spawn")
func _on_timer_timeout() -> void:
	spawn1()
	
	


func _on_timer_2_timeout() -> void:
	spawn2()
	

func _on_timer_3_timeout() -> void:
	spawn3()
	

func _on_timer_4_timeout() -> void:
	spawn4()
	


func _on_waves_timeout() -> void:
	
	$waves.start()
	
	await get_tree().create_timer(1.5).timeout
	$wave_end.hide()
	Main.xp = 100
	
