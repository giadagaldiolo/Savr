extends TextureButton

func _on_login_button_startScreen_pressed():
	SceneTransition.change_scene("res://scenes/authentication/login.tscn", "dissolve")
