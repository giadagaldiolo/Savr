extends Area2D


@onready var list_object_hovering: Node = $"../ListObjectHovering"
var manager: HoverManager


var mouseOver : bool

var mousePosition : Vector2 = Vector2.ZERO
var direction : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	manager = get_node("../ListObjectHovering")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = get_global_mouse_position() - mousePosition
	
	if Input.is_action_pressed("Click") and mouseOver and direction != Vector2.ZERO:
		if manager.get_top_object() == self:
			global_position += direction
		
		
	mousePosition = get_global_mouse_position()
	


func _on_mouse_entered() -> void:
	mouseOver = true
	print("mouse hover")
	
	manager.add_object(self)
	

func _on_mouse_exited() -> void:
	print("mouse stopped hovering")
	if not Input.is_action_pressed("Click"):
		mouseOver = false
		manager.remove_object(self)
	
	
