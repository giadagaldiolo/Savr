extends Node

var APPWRITE_URL = "https://cloud.appwrite.io/v1"
var PROJECT_ID = "67d2e47c001f094e24cc"
var DATABASE_ID = "67d2e502001d70e210d6"
var COLLECTION_ID = "67d2e5070024e43a4bb8"

var http_request
var pending_action = ""  # to know what request is pending
var pending_data = {}  # to save temporary data
var error_label : Label 

func _ready():
	await get_tree().process_frame  # Aspetta un frame per sicurezza
	http_request = get_node_or_null("HttpRequest")
	
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		print("Errore: HttpRequest non trovato nella scena!")
		

	error_label = get_node("LoginPanel/ErrorLabel") 
	if error_label:
		error_label.text = ""
		error_label.visible = false
		
func show_error_message(error_message: String):
	if error_label:
		error_label.text = error_message 
		error_label.visible = true  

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
		
		if pending_action == "get_account":
			Global.player_id = response.get("$id", "")
			Global.username = response.get("name", "")
			
			print("Player ID:", Global.player_id)
			print("Username:", Global.username)

			get_tree().change_scene_to_file("res://scenes/MainScreen.tscn")
			return

		if response_code == 201 or response_code == 200:
			# Salva cookie della sessione
			for header in headers:
				if header.begins_with("Set-Cookie:"):
					var cookie = header.replace("Set-Cookie: ", "").split(";")[0]
					Global.session_cookie = cookie
					break

			# Richiedi informazioni sull’account (per ottenere player_id e username)
			_get_account_info()

		else:  # Errore
			var error_code = response.get("type", "")
			print("Error HTTP:", response_code, "Details:", response)

			# Trova il tipo di errore
			var error_message = find_error_type(error_code, response)
			show_error_message(error_message)

	else:
		print("Error parsing JSON:", json.get_error_message())
		show_error_message("Error parsing JSON:")

func _get_account_info():
	var url = APPWRITE_URL + "/account"
	var headers = [
		"X-Appwrite-Project: " + PROJECT_ID,
		"Cookie: " + Global.session_cookie
	]

	pending_action = "get_account"
	http_request.request(url, headers, HTTPClient.METHOD_GET)


func find_error_type(error_code: String, response: Dictionary) -> String:
	match error_code:
		"general_argument_invalid":
			if response.get("message").find("password") != -1:
				return ("ERROR_INVALID_PASSWORD")
			else:
				return ("ERROR_INVALID_EMAIL")
		"user_invalid_credentials":
			return ("ERROR_INVALID_CREDENTIALS")
		"user_already_exists":
			return ("ERROR_USER_EXISTS")
		_:
			return ("ERROR_UNKNOWN")

# Funzione chiamata quando il bottone di login viene premuto
func _on_login_button_pressed():
	var email = $LoginPanel/VBoxContainer/EmailInput.text
	var password = $LoginPanel/VBoxContainer/PasswordInput.text
	login_user(email, password)
	
func _on_SignUpPage_button_pressed():
	get_tree().change_scene_to_file("res://scenes/signUp.tscn")
	


func _on_touch_screen_button_pressed() -> void:
	$LoginPanel/VBoxContainer/EmailInput.grab_focus()


func _on_touch_screen_button_2_pressed() -> void:
	$LoginPanel/VBoxContainer/PasswordInput.grab_focus()
