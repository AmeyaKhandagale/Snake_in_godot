extends Control

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("play") :
		global.score = 0
		get_tree().change_scene_to_file("res://scenes/main_game.tscn")
	$Label3.text = "Score : " + str(global.score)
