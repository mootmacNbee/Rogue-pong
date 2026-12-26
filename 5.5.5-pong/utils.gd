#class_name saveandload
#extends Resource
#const SAVE_GAME_FILE := "user://save.tres"
#@export var score = Main.score
#@export var hp = Main.hp
#@export var ballspeed = Ball.speed
#@export var balldg = Ball.dg
#
#func save():
	#ResourceSaver.save(self, SAVE_GAME_FILE)
#func loadgame():
	#ResourceLoader.load(SAVE_GAME_FILE, "")
