extends TextureButton

func _on_login_button_startScreen_pressed():
	get_tree().change_scene_to_file("res://scenes/login.tscn")
