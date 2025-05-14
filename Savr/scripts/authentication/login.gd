extends Node

var error_label : Label 
var db_manager : Node2D

func _ready():
	db_manager = get_node("DatabaseManager") 
	db_manager.login_script = self
	await get_tree().process_frame  # Aspetta un frame per sicurezza
	
	error_label = get_node("LoginPanel/ErrorLabel") 
	if error_label:
		error_label.text = ""
		error_label.visible = false
		
		
func show_error_message(error_message: String):
	if error_label:
		error_label.text = error_message 
		error_label.visible = true  



# Funzione chiamata quando il bottone di login viene premuto
func _on_login_button_pressed():
	var email = $LoginPanel/VBoxContainer/EmailInput.text.strip_edges()
	var password = $LoginPanel/VBoxContainer/PasswordInput.text.strip_edges()
	db_manager.login_user(email, password)
	
func _on_SignUpPage_button_pressed():
	SceneTransition.change_scene("res://scenes/authentication/signUp.tscn", "dissolve")
	


func _on_touch_screen_button_pressed() -> void:
	$LoginPanel/VBoxContainer/EmailInput.grab_focus()


func _on_touch_screen_button_2_pressed() -> void:
	$LoginPanel/VBoxContainer/PasswordInput.grab_focus()
