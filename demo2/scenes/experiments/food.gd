extends Area2D
class_name Food

@export var food_data: FoodResource
@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	# 1) Assign the sprite texture from the resource:
	if food_data and food_data.texture:
		sprite.texture = food_data.texture

	# 2) Make sure the sprite is centered (so it aligns with the collider).
	sprite.centered = true
	
	# 3) We already created a rectangle collider in the editor with a fixed size,
	#    e.g., extents = (32, 32) for a total 64×64 bounding box.
	if collision_shape.shape is RectangleShape2D:
		var shape_rect := collision_shape.shape as RectangleShape2D
		var shape_size: Vector2 = shape_rect.extents * 2.0  # total width & height

		# 4) Scale the sprite to match the collider's bounding box
		if sprite.texture:
			var tex_size: Vector2 = sprite.texture.get_size()

			# Avoid dividing by zero if texture is missing
			if tex_size.x > 0 and tex_size.y > 0:
				# You can choose uniform scaling (based on min dimension),
				# or fill the entire shape (stretched).
				
				# -- Stretched (exact shape_size):
				sprite.scale = shape_size / tex_size
				
				# OR -- Uniformly scale to the smaller dimension (maintain aspect ratio):
				# var scale_factor = min(shape_size.x / tex_size.x, shape_size.y / tex_size.y)
				# sprite.scale = Vector2(scale_factor, scale_factor)
				
				# Center everything so the shape & sprite overlap perfectly:
				collision_shape.position = Vector2.ZERO  # ensures shape is centered on the node
