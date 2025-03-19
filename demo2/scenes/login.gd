extends Node

var APPWRITE_URL = "https://cloud.appwrite.io/v1"
var PROJECT_ID = "67d2e47c001f094e24cc"
var DATABASE_ID = "67d2e502001d70e210d6"

onready var http_request = $HttpRequest

# Funzione per registrare un utente
func register_user(email, password, livello):
	var url = APPWRITE_URL + "/account"
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID
	]
	var body = JSON.stringify({
		"email": email,
		"password": password
	})
	
	# Invia la richiesta per creare l'account
	http_request.request(url, headers, HTTPClient.METHOD_POST, body)
	
	# Dopo aver creato l'account, salva nel database il livello dell'utente
	var user_id = AppwriteUser.id  # Usa l'ID utente fornito da Appwrite
	save_progress(user_id, livello)

# Funzione per salvare il progresso dell'utente (livello)
func save_progress(user_id, livello):
	var url = APPWRITE_URL + "/databases/" + DATABASE_ID + "/collections/" + COLLECTION_ID + "/documents"
	var headers = [
		"Content-Type: application/json",
		"X-Appwrite-Project: " + PROJECT_ID
	]
	var body = JSON.stringify({
		"data": {
			"user_id": user_id,
			"livello": livello
		}
	})
	
	# Invia la richiesta per salvare il progresso
	http_request.request(url, headers, HTTPClient.METHOD_POST, body)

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
	
	# Invia la richiesta per il login
	http_request.request(url, headers, HTTPClient.METHOD_POST, body)

# Funzione chiamata quando il bottone di registrazione viene premuto
func _on_SignUp_pressed():
	var email = $EmailField.text
	var password = $PasswordField.text
	var livello = 1  # Livello iniziale dell'utente
	register_user(email, password, livello)

# Funzione chiamata quando il bottone di login viene premuto
func _on_Login_pressed():
	var email = $EmailField.text
	var password = $PasswordField.text
	login_user(email, password)
