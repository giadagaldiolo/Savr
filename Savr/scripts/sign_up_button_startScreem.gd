extends TextureButton

func _on_signup_button_startScreen_pressed():
	SceneTransition.change_scene("res://scenes/authentication/signUp.tscn", "dissolve")
