extends Area2D
class_name Food


@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

@export var expiration_time: float = 15.0
@export var food_data: FoodResource
@export var square_size: Vector2 = Vector2(64, 64)  # The fixed size for the square
@export var border_color: Color = Color(1, 0, 0)     # Red border
@export var border_thickness: float = 0.0
@export var cook_manager: Node
@export var ui_manager: Node



func _ready() -> void:
	add_to_group("food")
	
	# 1) Assign the sprite texture from the resource:
	if food_data and food_data.texture:
		sprite.texture = food_data.texture
		
		# Force the sprite to stretch exactly to the square_size.
		# This scales the texture so that it fills the entire 64×64 area,
		# even if that means distorting its original aspect ratio.
		var tex_size: Vector2 = sprite.texture.get_size()
		sprite.scale = square_size / tex_size
		sprite.centered = true
	
	# Optionally, update the collision shape extents if you're using a RectangleShape2D.
	if collision_shape.shape is RectangleShape2D:
		var shape := collision_shape.shape as RectangleShape2D
		# extents is half the total size
		shape.extents = square_size * 0.5
		
	queue_redraw()  # Trigger a redraw in the editor.
	
	# SOLO se è nel frigo, attiva la barra
	if food_data.spawn_location == FoodResource.SpawnLocation.FRIDGE:
		var bar = $ProgressBar
		bar.expiration_time = expiration_time
		bar.visible = true
		bar.connect("expired", Callable(self, "_on_food_expired"))
		bar.add_to_group("food_timer")
	else:
		$ProgressBar.visible = false
		

	
func _draw() -> void:
	# Draw a square border (not filled) centered at the node's origin.
	var rect = Rect2(-square_size * 0.5, square_size)
	draw_rect(rect, border_color, false, border_thickness)

func _on_food_expired():
	# Blocca tutte le progress bar
	get_tree().call_group("ProgressBars", "set_process", false)

	ui_manager.show_lose_popup()
	cook_manager.lose()
