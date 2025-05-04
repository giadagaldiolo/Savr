extends Node2D
class_name PlayerProgressManager

var APPWRITE_URL := "https://cloud.appwrite.io/v1"
var PROJECT_ID := "67d2e47c001f094e24cc"
var DATABASE_ID := "67d2e502001d70e210d6"
var COLLECTION_ID := "67d2e5070024e43a4bb8"

var http_request: HTTPRequest
var session_cookie := ""  # Ricevuto dal login
var pending_action := ""
var pending_data := {}

signal progress_loaded(data)
signal progress_saved()
signal progress_updated()

func _ready():
	await get_tree().process_frame
	http_request = get_node_or_null("HttpRequest")
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		push_error("Errore: nodo HttpRequest mancante.")

# Funzione per impostare il cookie della sessione (da login)
func set_session_cookie(cookie: String):
	session_cookie = cookie

func get_auth_headers() -> Array:
	return [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID,
		"X-Fallback-Cookies: " + session_cookie
	]

func create_player_data(player_id: String, levels_locked: Array, level_scores: Array):
	var url = "%s/databases/%s/collections/%s/documents" % [APPWRITE_URL, DATABASE_ID, COLLECTION_ID]
	var body = JSON.stringify({
		"documentId": player_id,
		"data": {
			"levels_locked": levels_locked,
			"level_scores": level_scores
		}
	})
	pending_action = "create"
	http_request.request(url, get_auth_headers(), HTTPClient.METHOD_POST, body)

func load_player_data(player_id: String):
	var url = "%s/databases/%s/collections/%s/documents/%s" % [APPWRITE_URL, DATABASE_ID, COLLECTION_ID, player_id]
	pending_action = "load"
	http_request.request(url, get_auth_headers(), HTTPClient.METHOD_GET)

func update_player_data(player_id: String, levels_locked: Array, level_scores: Array):
	var url = "%s/databases/%s/collections/%s/documents/%s" % [APPWRITE_URL, DATABASE_ID, COLLECTION_ID, player_id]
	var body = JSON.stringify({
		"data": {
			"levels_locked": levels_locked,
			"level_scores": level_scores
		}
	})
	pending_action = "update"
	http_request.request(url, get_auth_headers(), HTTPClient.METHOD_PATCH, body)

func _on_request_completed(result, response_code, headers, body):
	var body_text = body.get_string_from_utf8()
	var json = JSON.new()

	if json.parse(body_text) == OK:
		var data = json.get_data()

		match pending_action:
			"load":
				emit_signal("progress_loaded", data)
			"create":
				emit_signal("progress_saved")
			"update":
				emit_signal("progress_updated")
		pending_action = ""
	else:
		push_error("Errore nel parsing JSON: " + json.get_error_message())
