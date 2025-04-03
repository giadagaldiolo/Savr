extends Node

var APPWRITE_URL = "https://cloud.appwrite.io/v1"
var PROJECT_ID = "67d2e47c001f094e24cc"
var DATABASE_ID = "67d2e502001d70e210d6"
var COLLECTION_ID = "67d2e5070024e43a4bb8"

var http_request
var pending_action = ""  # to know what request is pending
var pending_data = {}  # to save temporary data
var settings_panel : PopupPanel

func _ready():
	await get_tree().process_frame  # Aspetta un frame per sicurezza
	http_request = get_node_or_null("HttpRequest")
	
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		print("Errore: HttpRequest non trovato nella scena!")
		
	settings_panel = get_node("SettingsPanel")

# Funzione di login
func login_user(email, password):
	var url = APPWRITE_URL + "/account/sessions/email"
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID
	]
	var body = JSON.stringify({
		"email": email,
		"password": password
	})

	pending_action = "login"

	# Invia la richiesta
	http_request.request(url, headers, HTTPClient.METHOD_POST, body)

# Gestisce la risposta HTTP
func _on_request_completed(result, response_code, headers, body):
	# Converte il PackedByteArray in una stringa
	var body_str = body.get_string_from_utf8()
	
	# Crea un'istanza di JSON per il parsing
	var json = JSON.new()
	var parse_result = json.parse(body_str)

	if parse_result == OK:
		var response = json.get_data()
		print("Response Body: ", response) 
		
		if response_code == 201 or response_code == 200: 
			print("Response received:", response)

			

		else:  # Errore
			print("Error HTTP:", response_code, "Details:", response)

	else:
		print("Error parsing JSON:", json.get_error_message())



# Funzione chiamata quando il bottone di login viene premuto
func _on_login_button_pressed():
	print("Login pressed")
	var email = $LoginPanel/VBoxContainer/EmailInput.text
	var password = $LoginPanel/VBoxContainer/PasswordInput.text
	login_user(email, password)
	get_tree().change_scene_to_file("res://scenes/MainScreen.tscn")
	
func _on_SignUpPage_button_pressed():
	get_tree().change_scene_to_file("res://scenes/signUp.tscn")
	

func _on_settings_button_pressed():
	settings_panel.popup()
