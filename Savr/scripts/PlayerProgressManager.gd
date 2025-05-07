extends Node2D
class_name PlayerProgressManager

var APPWRITE_URL := "https://cloud.appwrite.io/v1"
var PROJECT_ID := "67d2e47c001f094e24cc"
var DATABASE_ID := "67d2e502001d70e210d6"
var COLLECTION_ID := "67d2e5070024e43a4bb8"
var API_KEY = "standard_897a4162e0fa623566d23603c6e8b9401638a931db43841390f701b2c3bd3162d0fa9c9294e15b88ec802cfd3b6cff060d96c8ff437ae0d0b87734ff82749afebe96475f9b87a04da1e6d5162ad43c0fe9b6bad539879b22b0b779136559c6d490206f1517a4e10ae4f14fc1e853a35cc043af8f3619cfaf02b122a9481df40c"

var http_request: HTTPRequest
var session_cookie := ""  # Ricevuto dal login
var pending_action := ""
var pending_data := {}

signal progress_loaded(data)
signal progress_saved()
signal progress_updated()

func _ready():
	await get_tree().process_frame
	http_request = get_node_or_null("HTTPRequest")
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		push_error("Errore: nodo HttpRequest mancante.")


func update_score_and_unlock_next_level():
	var url = APPWRITE_URL + "/databases/%s/collections/%s/documents/%s" % [DATABASE_ID, COLLECTION_ID, Global.player_id]
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID,
		"X-Appwrite-Key: " + API_KEY
	]

	var body = JSON.stringify({
		"data": {
			"score": Global.score,
			"level_locked": Global.level_locked,
			"discovered_recipes": Global.discovered_recipes
		}
	})

	http_request.request(url, headers, HTTPClient.METHOD_PATCH, body)


func _on_request_completed(_result, response_code, _headers, body):
	print("Status code: ", response_code)
	print("Response body: ", body.get_string_from_utf8())
