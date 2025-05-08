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
	print("Sign Up pressed")
	var email = $SignupPanel/VBoxContainer/EmailInput.text
	var password = $SignupPanel/VBoxContainer/PasswordInput.text
	var level = 1  # Livello iniziale dell'utente
	print("Email:", email, "Password:", password)
	db_manager.register_user(email, password, level)
	
func _on_LoginPage_button_pressed():
	get_tree().change_scene_to_file("res://scenes/login.tscn")
	
func _on_Back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/startScreen.tscn")
	
	
func _on_touch_screen_button_pressed() -> void:
	$SignupPanel/VBoxContainer/EmailInput.grab_focus()

func _on_touch_screen_button_2_pressed() -> void:
	$SignupPanel/VBoxContainer/PasswordInput.grab_focus()
