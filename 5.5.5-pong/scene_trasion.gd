extends CanvasLayer



func change(target: String) -> void:
	$AnimationPlayer.play("tran")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file(target)
	$AnimationPlayer.play_backwards("tran")
