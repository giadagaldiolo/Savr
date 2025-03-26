extends Node2D

var draggable = false
var is_inside_dropable = false
var body_ref
var offset: Vector2
var initialPos: Vector2
var is_dragging = false 

@export var ingredient_name: String = ""  # Name of ingredient
@export var image_path: String = ""  # Path for image of ingredient
@export var scale_factor: float = 0.03

var sprite: Sprite2D  # Nodo Sprite per l'immagine dell'ingredient


func _ready():
	add_to_group("ingredient")
	set_process_input(true)
	initialPos = global_position  
	
	sprite = Sprite2D.new()
	add_child(sprite)
	

	var texture = load("res://assets/" + image_path)  
	if texture:
		sprite.texture = texture  
		sprite.scale = Vector2(scale_factor, scale_factor)  # Ridimensiona l'immagine
	else:
		print("Immagine non trovata per l'ingrediente:", ingredient_name)


func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and draggable:
			print("Mouse clicked on", name)
			offset = get_global_mouse_position() - global_position
			is_dragging = true
			if is_inside_dropable and body_ref:
				print("Picking up from platform:", body_ref.name)
				is_inside_dropable = false
				body_ref.remove_ingredient(self) 
				body_ref.modulate = Color(Color.MEDIUM_PURPLE, 0.7)
				body_ref = null
		elif not event.pressed and is_dragging:
			print("Mouse released!")
			is_dragging = false
			var tween = get_tree().create_tween()
			if is_inside_dropable and body_ref:
				# Check if the body_ref already contains an ingredient
				if body_ref.has_ingredient():
					# If so, return the ingredient to its original position
					print("Platform already has an ingredient, returning to initial position")
					tween.tween_property(self, "global_position", initialPos, 0.2).set_ease(Tween.EASE_OUT)
				else:
					print("Dropped on platform:", body_ref.name)
					tween.tween_property(self, "global_position", body_ref.global_position, 0.2).set_ease(Tween.EASE_OUT)
					body_ref.add_ingredient(self) 
			else:
				print("Returning to original position")
				tween.tween_property(self, "global_position", initialPos, 0.2).set_ease(Tween.EASE_OUT)

func _process(_delta):
	if is_dragging:
		global_position = get_global_mouse_position() - offset

func _on_area_2d_mouse_entered():
	draggable = true
	scale = Vector2(1.05, 1.05)

func _on_area_2d_mouse_exited():
	draggable = false
	scale = Vector2(1, 1)

func _on_area_2d_body_entered(body):
	if body.is_in_group("dropable"):
		is_inside_dropable = true
		body.modulate = Color(Color.REBECCA_PURPLE, 1)
		body_ref = body
		print("Entered platform:", body.name)

func _on_area_2d_body_exited(body):
	if body == body_ref:
		#is_inside_dropable = false
		body.modulate = Color(Color.MEDIUM_PURPLE, 0.7)
		body_ref = null
		print("Exited platform:", body.name)
