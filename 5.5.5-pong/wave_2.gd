extends Timer
var time = 15
var e1 = 5
var e2 = 25
var e3 = 20
var e4 = 15
var boss1 = 10
var enmeyssence = preload("res://enmeys.gd")

@export var added = false
@export var added2 = false
func _ready() -> void:
	start()
#enmey spawning 
func _physics_process(_delta: float) -> void:
		if timeout:
			start()
			added = true
			Main.amout += 1
			added2 = true
	
