extends Node2D

var max_z: int = 0
var dragged_object: Node2D = null
var drag_offset: Vector2 = Vector2.ZERO

func get_hovered_objects() -> Array:
	var mouse_pos: Vector2 = get_viewport().get_mouse_position()
	var query = PhysicsPointQueryParameters2D.new()
	query.position = mouse_pos
	query.collide_with_bodies = true
	query.collide_with_areas = true
	
	var space_state = get_world_2d().direct_space_state
	var results: Array = space_state.intersect_point(query)
	
	var hovered_nodes: Array = []
	for item in results:
		hovered_nodes.append(item.collider)
		
	return hovered_nodes

func get_top_object() -> Node2D:
	var hovered_objects: Array = get_hovered_objects()
	if hovered_objects.is_empty():
		return null
	var top_obj: Node2D = hovered_objects[0]
	for i in range(1, hovered_objects.size()):
		var obj: Node2D = hovered_objects[i]
		if obj.z_index > top_obj.z_index:
			top_obj = obj
	return top_obj

# New helper function: raises an object by updating its z_index
func raise_object(obj: Node2D) -> void:
	max_z += 1
	obj.z_index = max_z

func _input(event: InputEvent) -> void:
	# Handle mouse button events
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			# MOUSE DOWN: pick the top object to drag
			var top_obj = get_top_object()
			if top_obj:
				raise_object(top_obj)  # Raise the object's z_index
				dragged_object = top_obj
				drag_offset = dragged_object.global_position - event.position
		else:
			# MOUSE UP: stop dragging
			dragged_object = null
			drag_offset = Vector2.ZERO
	
	# Handle mouse motion
	elif event is InputEventMouseMotion:
		if dragged_object:
			dragged_object.global_position = event.position + drag_offset
