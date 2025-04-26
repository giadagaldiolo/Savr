# DragManager.gd
extends Node2D
class_name DragManager

@export var draggable_group: String = "food"    # only nodes in this group can be dragged

var max_z: int = 0
var dragged_object: Node2D = null
var drag_offset: Vector2 = Vector2.ZERO

func _ready() -> void:
	# ensure we receive _input events
	set_process_input(true)

func _input(event: InputEvent) -> void:
	# Mouse button
	if event is InputEventMouseButton and event.button_index == 1:
		if event.pressed:
			var top = _get_top_draggable()
			if top:
				# raise it above everything else
				max_z += 1
				top.z_index = max_z
				dragged_object = top
				drag_offset = top.global_position - event.position
		else:
			dragged_object = null

	# Mouse motion
	elif event is InputEventMouseMotion and dragged_object:
		dragged_object.global_position = event.position + drag_offset

# Returns all draggable nodes under the mouse
func _get_hovered_draggables() -> Array:
	var pos = get_viewport().get_mouse_position()
	var qp = PhysicsPointQueryParameters2D.new()
	qp.position = pos
	qp.collide_with_bodies = true
	qp.collide_with_areas  = true

	var hits = get_world_2d().direct_space_state.intersect_point(qp)
	var out = []
	for r in hits:
		var c = r.collider
		if c is Node2D and c.is_in_group(draggable_group):
			out.append(c)
	return out

# Returns the one with highest z_index
func _get_top_draggable() -> Node2D:
	var hits = _get_hovered_draggables()
	if hits.is_empty():           # <-- use is_empty(), not empty()
		return null

	var top = hits[0]
	for c in hits:
		if c.z_index > top.z_index:
			top = c
	return top
