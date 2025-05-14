extends Control

@onready var content = $HBoxContainer/MenuRight/MarginContainer/RichTextLabel

func _ready():
	# Assegna il segnale 'pressed' a ciascun pulsante
	for button in $HBoxContainer/MarginContainer/MenuLeft.get_children():
		button.pressed.connect(_on_botton_pressed.bind(button.name))
	# Mostra la prima sezione di default
	show_section("GameObjective")

func _on_botton_pressed(name_section):
	show_section(name_section)

func show_section(name_section):
	match name_section:
		"GameObjective":
			content.text = "TEXT1"
		"HowToPlay":
			content.text = "TEXT2"
		"SustainabilityImpact":
			content.text = "TEXT4"
		"Contributors":
			content.text = "TEXT3"
		"Tools":
			content.text = "TEXT5"
		_:
			content.text = "Not found"
