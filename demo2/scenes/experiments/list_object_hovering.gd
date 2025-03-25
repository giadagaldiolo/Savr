extends Node
class_name HoverManager

@export_group("My Properties")
@export var hovered_objects: Array = [] # TODO: would be good to make it visible in the editor 

func add_object(obj: Node2D) -> void:
	if not hovered_objects.has(obj):
		hovered_objects.append(obj)
	else: printerr("oggetto aggiunto piu volte")

func remove_object(obj: Node2D) -> void:
	if hovered_objects.has(obj):
		hovered_objects.erase(obj)
	else: printerr("provato a rimuovere un oggetto non esistente")
	
func get_top_object() -> Node2D:
	if hovered_objects.is_empty(): return null
	var top_obj: Node2D = hovered_objects[0]
	for i in range(1, hovered_objects.size()):
		var obj: Node2D = hovered_objects[i]
		if obj.z_index > top_obj.z_index:
			top_obj = obj
	return top_obj
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#printerr("prova errore")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if not Input.is_action_pressed("Click"):
		hovered_objects.clear()
	
	#print(hovered_objects, "     top object: ", get_top_object())
	pass
	
	
