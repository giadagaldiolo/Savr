extends TextureButton

func _on_login_button_startScreen_pressed():
	SceneTransition.change_scene("res://scenes/login.tscn", "dissolve")
	
	# get_tree().change_scene_to_file("res://scenes/login.tscn")
