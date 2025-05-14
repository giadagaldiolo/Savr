extends Node2D
class_name PlayerProgressManager

var http_request: HTTPRequest
var session_cookie := ""  # Ricevuto dal login
var pending_action := ""
var pending_data := {}


func _ready():
	await get_tree().process_frame
	http_request = get_node_or_null("HTTPRequest")
	if http_request:
		http_request.connect("request_completed", Callable(self, "_on_request_completed"))
	else:
		print("Errore: nodo HttpRequest mancante.")


func update_score_and_unlock_next_level():
	var url = AppwriteConst.APPWRITE_URL + "/databases/%s/collections/%s/documents/%s" % [AppwriteConst.DATABASE_ID, AppwriteConst.COLLECTION_ID, Global.player_id]
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + AppwriteConst.PROJECT_ID,
		"X-Appwrite-Key: " + AppwriteConst.API_KEY
	]

	var body = JSON.stringify({
		"data": {
			"score": Global.score,
			"level_locked": Global.level_locked,
			"discovered_recipes": Global.discovered_recipes
		}
	})

	http_request.request(url, headers, HTTPClient.METHOD_PATCH, body)


func _on_request_completed(_result, _response_code, _headers, body):
	#print("Status code: ", response_code)
	print("Response body: ", body.get_string_from_utf8())
