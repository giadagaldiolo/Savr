extends Node

var APPWRITE_URL = "https://cloud.appwrite.io/v1"
var PROJECT_ID = "67d2e47c001f094e24cc"
var DATABASE_ID = "67d2e502001d70e210d6"
var COLLECTION_ID = "67d2e5070024e43a4bb8"
var API_KEY = "standard_897a4162e0fa623566d23603c6e8b9401638a931db43841390f701b2c3bd3162d0fa9c9294e15b88ec802cfd3b6cff060d96c8ff437ae0d0b87734ff82749afebe96475f9b87a04da1e6d5162ad43c0fe9b6bad539879b22b0b779136559c6d490206f1517a4e10ae4f14fc1e853a35cc043af8f3619cfaf02b122a9481df40c"
var http_request
var pending_action = ""  # Per sapere quale richiesta è in attesa
var error_label : Label 

func _ready():
	http_request = get_node_or_null("HttpRequest")
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		print("Errore: HttpRequest non trovato nella scena!")
		

	error_label = get_node("SignupPanel/ErrorLabel") 
	if error_label:
		error_label.text = ""
		error_label.visible = false
	
func show_error_message(error_message: String):
	if error_label:
		error_label.text = error_message 
		error_label.visible = true  

func generate_unique_user_id() -> String:
	# Ottieni la stringa dell'ora attuale dal sistema usando Time
	var time_string = Time.get_datetime_string_from_system()

	# Ottieni il timestamp Unix da quella stringa usando Time
	var sys_time = Time.get_unix_time_from_datetime_string(time_string)

	# Genera un valore casuale
	var random_value = randi()

	# Combina il timestamp con il valore casuale per creare un ID univoco
	return str(sys_time) + "_" + str(random_value)
	
# Funzione per registrare un utente
func register_user(email, password, level):
	var url = APPWRITE_URL + "/account"
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID
	]
	var user_id = generate_unique_user_id()  # Genera un ID unico per l'utente
	var body = JSON.stringify({
		"userId": user_id, 
		"email": email,
		"password": password
	})

	# send request to create account
	http_request.request(url, headers, HTTPClient.METHOD_POST, body)

	pending_action = "register"


# Gestisce la risposta HTTP
func _on_request_completed(result, response_code, headers, body):
	print("Codice risposta:", response_code)
	# Converte il PackedByteArray in una stringa
	var body_str = body.get_string_from_utf8()
	
	# Crea un'istanza di JSON per il parsing
	var json = JSON.new()
	var parse_result = json.parse(body_str)

	if parse_result == OK:
		var response = json.get_data()
		print(pending_action)
		print("Response Body: ", response) 
		
		if response_code == 201 or response_code == 200: 
			print("Response received:", response)
			if pending_action == "register":
				var id = response.get("$id", "")
				if id:
					print("User registered with ID:", id)
					pending_action = "create_progress"  # AGGIORNA il pending action
					create_progress(id)
				else:
					show_error_message("Error: unable to get user ID")
			elif pending_action == "create_progress":
				print("Progress created successfully.")
				get_tree().change_scene_to_file("res://scenes/login.tscn")
			
		else:  # Errore
			print("Error HTTP:", response_code, "Details:", response)
			var error_code = response.get("type", "")
			var error_message = find_error_type(error_code, response)
			show_error_message(error_message)
	else:
		print("Error parsing JSON:", json.get_error_message())
		show_error_message("Error parsing JSON:")

		
		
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


# Funzione per salvare il progresso dell'utente (livello)
func create_progress(id):
	var url = "%s/databases/%s/collections/%s/documents" % [APPWRITE_URL, DATABASE_ID, COLLECTION_ID]
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID,
		"X-Appwrite-Key: " + API_KEY
	]
	var body = {
		"documentId": "unique()",
		"data": {
			"id": id,
			"level_locked": [true, false, false, false, false, false, false, false, false, false],
			"score": [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
		}
	}
	var json_body = JSON.stringify(body)
	var err = http_request.request(url, headers, HTTPClient.METHOD_POST, json_body)
	if err != OK:
		print("Errore nella richiesta:", err)
	
	
func update_progress(document_id, new_score_array):
	var url = "%s/databases/%s/collections/%s/documents" % [APPWRITE_URL, DATABASE_ID, COLLECTION_ID]
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID,
		"X-Appwrite-Key: " + API_KEY
	]
	var body = JSON.stringify({
 		"data": {
			"score": new_score_array
		}
	})
	http_request.request(url, headers, HTTPClient.METHOD_PATCH, body)
	pending_action = "update_progress"



# Funzione chiamata quando il bottone di registrazione viene premuto
func _on_sign_up_button_pressed():
	print("Sign Up pressed")
	var email = $SignupPanel/VBoxContainer/EmailInput.text
	var password = $SignupPanel/VBoxContainer/PasswordInput.text
	var level = 1  # Livello iniziale dell'utente
	print("Email:", email, "Password:", password)
	register_user(email, password, level)
	
func _on_LoginPage_button_pressed():
	get_tree().change_scene_to_file("res://scenes/login.tscn")
	
func _on_Back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/startScreen.tscn")
	
	
func _on_touch_screen_button_pressed() -> void:
	$SignupPanel/VBoxContainer/EmailInput.grab_focus()

func _on_touch_screen_button_2_pressed() -> void:
	$SignupPanel/VBoxContainer/PasswordInput.grab_focus()
