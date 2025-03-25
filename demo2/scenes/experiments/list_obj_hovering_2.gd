extends Node2D

func get_hovered_objects() -> Array:
	var mouse_pos: Vector2 = get_viewport().get_mouse_position()
	
	var query = PhysicsPointQueryParameters2D.new()
	
	query.position = mouse_pos
	
	# Decide if it should collide with PhysicsBody2D, Area2D, or both:
	query.collide_with_bodies = true
	query.collide_with_areas = true
	
	# (Optional) Set collision layers or masks if needed:
	# query.collision_layer = 1
	# query.collision_mask = 1
	
	# Now call intersect_point with the query:
	var space_state = get_world_2d().direct_space_state
	var results: Array = space_state.intersect_point(query)
	
	var hovered_nodes: Array = []
	for i in results:
		# This is the actual node that was hit (Body2D or Area2D).
		hovered_nodes.append(i.collider)

	return hovered_nodes

func get_top_object() -> Node2D:
	var hovered_objects: Array = get_hovered_objects()
	if hovered_objects.is_empty(): return null
	var top_obj: Node2D = hovered_objects[0]
	for i in range(1, hovered_objects.size()):
		var obj: Node2D = hovered_objects[i]
		if obj.z_index > top_obj.z_index:
			top_obj = obj
	return top_obj



	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print("hovered objects: ", get_hovered_objects(), " with the topmost object being: ", get_top_object())
	pass
