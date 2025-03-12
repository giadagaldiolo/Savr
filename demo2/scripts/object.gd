extends Node2D

var draggable = false
var is_inside_dropable = false
var body_ref
var offset: Vector2
var initialPos : Vector2
var is_dragging = false 


func _ready():
	set_process_input(true) 
	
			
func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and draggable:
			print("Mouse clicked on ", name)
			initialPos = global_position
			offset = get_global_mouse_position() - global_position
			is_dragging = true
		elif not event.pressed:
			print("Mouse released!")
			is_dragging = false
			var tween = get_tree().create_tween()
			if is_inside_dropable and body_ref: 
				print("Dropped on platform:", body_ref.name)
				tween.tween_property(self, "global_position", body_ref.global_position, 0.2).set_ease(Tween.EASE_OUT)
				draggable = false 
				is_inside_dropable = false 
				body_ref = null
			else:
				print("Returning to original position")
				tween.tween_property(self, "global_position", initialPos, 0.2).set_ease(Tween.EASE_OUT)

func _process(_delta):
	if is_dragging:
		global_position = get_global_mouse_position() - offset

	
func _on_area_2d_mouse_entered():
	if not is_dragging:
		draggable = true
		scale = Vector2(1.05,1.05)
		
func _on_area_2d_mouse_exited():
	if not is_dragging:
		draggable = false
		scale = Vector2(1,1)
		
func _on_area_2d_body_entered(body):
	if body.is_in_group("dropable"):
		is_inside_dropable = true
		body.modulate = Color(Color.REBECCA_PURPLE,1)
		body_ref = body  # Memorizza la piattaforma corrente
		print("Entered platform:", body.name)

func _on_area_2d_body_exited(body):
	if body == body_ref:
		is_inside_dropable = false
		body.modulate = Color(Color.MEDIUM_PURPLE, 0.7)
		body_ref = null
		print("Exited platform:", body.name)
		
