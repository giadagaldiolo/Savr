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
	http_request = get_node_or_null("HTTPRequest")
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		push_error("Errore: nodo HttpRequest mancante.")


func update_score_in_appwrite():
	var url = APPWRITE_URL + "/databases/%s/collections/%s/documents/%s" % [DATABASE_ID, COLLECTION_ID, Global.player_id]
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID
	]

	var body = JSON.stringify({
		"data": {
			"score": Global.score,  # Aggiorna l'array completo dei punteggi
			"level_locked": Global.level_locked  # Aggiorna l'array dei livelli sbloccati
		}
	})

	http_request.request(url, headers, HTTPClient.METHOD_PATCH, body)
	

func unlock_next_level_in_appwrite():
	var url = APPWRITE_URL + "/databases/%s/collections/%s/documents/%s" % [DATABASE_ID, COLLECTION_ID, Global.player_id]
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID
	]

	var body = JSON.stringify({
		"data": {
			"level_locked": Global.level_locked  # Aggiorna l'array dei livelli sbloccati
		}
	})

	http_request.request(url, headers, HTTPClient.METHOD_PATCH, body)
