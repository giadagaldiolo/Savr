extends Node


var error_label : Label 
var db_manager : Node2D

func _ready():
	db_manager = get_node("DatabaseManager") 
	db_manager.signup_script = self
	error_label = get_node("SignupPanel/ErrorLabel") 
	if error_label:
		error_label.text = ""
		error_label.visible = false
	
func show_error_message(error_message: String):
	if error_label:
		error_label.text = error_message 
		error_label.visible = true  



# Funzione chiamata quando il bottone di registrazione viene premuto
func _on_sign_up_button_pressed():
	var email = $SignupPanel/VBoxContainer/EmailInput.text
	var password = $SignupPanel/VBoxContainer/PasswordInput.text
	db_manager.register_user(email, password)
	
func _on_LoginPage_button_pressed():
	SceneTransition.change_scene("res://scenes/authentication/login.tscn", "dissolve")
	
func _on_Back_button_pressed() -> void:
	SceneTransition.change_scene("res://scenes/startScreen.tscn", "dissolve")
	
	
func _on_touch_screen_button_pressed() -> void:
	$SignupPanel/VBoxContainer/EmailInput.grab_focus()

func _on_touch_screen_button_2_pressed() -> void:
	$SignupPanel/VBoxContainer/PasswordInput.grab_focus()
