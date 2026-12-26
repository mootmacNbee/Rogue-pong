extends Node2D
var level = 1
var dmg_level = 0
var speed_l = 0
var cruse_l = 0
var le_l = 0
var sm = 0
var ep = 0
var hpp = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func upgrades(dmg, speed, curse, lenght, scoremulti, enmeyspeed, hp):
	Main.hpp += hp
	Ball.dgp += dmg
	Main.score_multiplier = scoremulti
	Enmeys.curseenmey = curse
	


func _on_button_pressed() -> void:
	if Main.score >= level:
		Main.score -= level
		level += 1
		upgrades()
