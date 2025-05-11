extends AudioStreamPlayer

var music_enabled : bool = true

func _ready():
	stream.loop = true
	if music_enabled:
		play()
	else:
		stop()

# Function to toggle music
func toggle_music():
	music_enabled = !music_enabled
	if music_enabled:
		play()  # Play music
	else:
		stop()  # Stop music
