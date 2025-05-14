extends Node2D

var http_request
var pending_action = ""  # Per sapere quale richiesta è in attesa
var signup_script : Node


func _ready() -> void:
	http_request = get_node_or_null("HttpRequest")
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		print("Errore: HttpRequest non trovato nella scena!")
		
		
func register_user(email, password):
	var url = AppwriteConst.APPWRITE_URL + "/account"
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + AppwriteConst.PROJECT_ID
	]
	var user_id = generate_unique_user_id()  # Genera un ID unico per l'utente
	var body = JSON.stringify({
		"userId": user_id, 
		"email": email,
		"password": password
	})

	http_request.request(url, headers, HTTPClient.METHOD_POST, body)
	pending_action = "register"

func create_progress(id):
	var url = "%s/databases/%s/collections/%s/documents" % [AppwriteConst.APPWRITE_URL, AppwriteConst.DATABASE_ID, AppwriteConst.COLLECTION_ID]
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + AppwriteConst.PROJECT_ID,
		"X-Appwrite-Key: " + AppwriteConst.API_KEY
	]
	var body = {
		"documentId": id,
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
	


func generate_unique_user_id() -> String:
	# Ottieni la stringa dell'ora attuale dal sistema usando Time
	var time_string = Time.get_datetime_string_from_system()
	# Ottieni il timestamp Unix da quella stringa usando Time
	var sys_time = Time.get_unix_time_from_datetime_string(time_string)
	# Genera un valore casuale
	var random_value = randi()
	# Combina il timestamp con il valore casuale per creare un ID univoco
	return str(sys_time) + "_" + str(random_value)
	


func _on_request_completed(_result, response_code, _headers, body):
	var body_str = body.get_string_from_utf8() # Converte il PackedByteArray in una stringa
	var json = JSON.new() # Crea un'istanza di JSON per il parsing
	var parse_result = json.parse(body_str)
	var response = json.get_data()

	if parse_result == OK and typeof(response) == TYPE_DICTIONARY:
		if response_code == 201 or response_code == 200: 
			if pending_action == "register":
				var id = response.get("$id", "")
				if id:
					pending_action = "create_progress"  # AGGIORNA il pending action
					create_progress(id)
				else:
					signup_script.show_error_message("Error: unable to get user ID")
			elif pending_action == "create_progress":
				SceneTransition.change_scene("res://scenes/authentication/login.tscn", "dissolve")
			
		else: 
			var error_code = response.get("type", "")
			var error_message = find_error_type(error_code, response)
			signup_script.show_error_message(error_message)
	else:
		var error_code = ""
		if typeof(response) == TYPE_DICTIONARY:
			error_code = response.get("type", "")
		var error_message = find_error_type(error_code, response if typeof(response) == TYPE_DICTIONARY else {})
		signup_script.show_error_message(error_message)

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
		"general_rate_limit_exceeded":
			return("ERROR_LIMIT_ENDOPOINT_REACHED")
		_:
			return ("ERROR_UNKNOWN")
