extends Node


var APPWRITE_URL = "https://cloud.appwrite.io/v1"
var PROJECT_ID = "67d2e47c001f094e24cc"
	
onready var http_request = $HttpRequest

func _ready():
	http_request.connect("request_completed", self, "_on_request_completed")

# Funzione per inviare una richiesta HTTP
func send_request(url: String, headers: Array, method: int, body: String):
	# Invio della richiesta HTTP
	http_request.request(url, headers, method, body)

# Gestisce la risposta della richiesta HTTP
func _on_request_completed(result, response_code, headers, body):
	if response_code == 200:
		# Se la richiesta è stata completata con successo
		print("Richiesta completata con successo! Risposta:", body)
		# Puoi fare il parsing del body se è un JSON
		var response = JSON.parse(body)
		if response.error == OK:
			print("Risposta: ", response.result)
		else:
			print("Errore nel parsing del JSON:", response.error_string)
	else:
		print("Errore nella richiesta. Codice di risposta:", response_code, "Body:", body)
