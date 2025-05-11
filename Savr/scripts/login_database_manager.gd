extends Node2D

const APPWRITE_URL = "https://cloud.appwrite.io/v1"
const PROJECT_ID = "67d2e47c001f094e24cc"
const DATABASE_ID = "67d2e502001d70e210d6"
const COLLECTION_ID = "67d2e5070024e43a4bb8"

var http_request
var pending_action = ""  # to know what request is pending
var login_script : Node

func _ready() -> void:
	http_request = get_node_or_null("HttpRequest")
	
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		print("Errore: HttpRequest non trovato nella scena!")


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
	http_request.request(url, headers, HTTPClient.METHOD_POST, body)


func _on_request_completed(_result, response_code, _headers, body):
	var body_str = body.get_string_from_utf8() # Converte il PackedByteArray in una stringa
	var json = JSON.new() # Crea un'istanza di JSON per il parsing
	var parse_result = json.parse(body_str)
	var response = json.get_data()
	print(body_str)

	if parse_result == OK and typeof(response) == TYPE_DICTIONARY:
		
		if pending_action == "login" and (response_code == 201 or response_code == 200):
			Global.player_id = response.get("userId", "")
			pending_action = "load_user_data"
			load_user_data();
			return
			
		elif pending_action == "load_user_data" and response_code == 200:
			Global.score = response.get("score", [])
			Global.level_locked = response.get("level_locked", [])
			Global.discovered_recipes = response.get("discovered_recipes", [])
			get_tree().change_scene_to_file("res://scenes/MainScreen.tscn")

		else: 
			var error_code = response.get("type", "")
			var error_message = find_error_type(error_code, response)
			login_script.show_error_message(error_message)

	else:
		var error_code = ""
		if typeof(response) == TYPE_DICTIONARY:
			error_code = response.get("type", "")
		var error_message = find_error_type(error_code, response if typeof(response) == TYPE_DICTIONARY else {})
		login_script.show_error_message(error_message)


func load_user_data():
	var url = APPWRITE_URL + "/databases/%s/collections/%s/documents/%s" % [DATABASE_ID, COLLECTION_ID, Global.player_id]
	var headers = [
		"X-Appwrite-Project: " + PROJECT_ID
	]
	
	# GET Request to load user data 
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
		"general_rate_limit_exceeded":
			return("ERROR_LIMIT_ENDOPOINT_REACHED")
		_:
			return ("ERROR_UNKNOWN")
