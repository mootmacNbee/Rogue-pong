extends ColorRect

#func play(target):
	#$"../AnimationPlayer".play("fade")
	#await $"../AnimationPlayer".animation_finished
	#get_tree().change_scene_to_file(target)
#func quit():
	#$"../AnimationPlayer".play("fade")
	#await $"../AnimationPlayer".animation_finished
	#get_tree().quit()
