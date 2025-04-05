extends Node2D

var food_objects: Array = []

@export var combining_distace: float
@export var recipes: Array[RecipeResource] = []  # Drag your recipe resources here
@export var food_scene: PackedScene  # Your Food scene (with a script that has an exported 'food_data' property)


func _process(_delta: float) -> void:
	#food_objects = get_tree().get_nodes_in_group("food")
	var partitions = partition_objects(food_objects, combining_distace)
	print(recipes[0].outputs[0], "Partitioned groups: ", partitions, get_cooked_foods_for_partition(partitions))
	process_partition_and_spawn_cooked_foods(partitions, 120)


func _ready() -> void:
	# Collect all Food nodes that are added to the "food" group.
	food_objects = get_tree().get_nodes_in_group("food")
	
	# Print the list of food objects to the debug output.
	print("Food objects found: ", food_objects)
	

func partition_objects(objects: Array, threshold: float) -> Array:
	# The result is an array of groups (each group is an array of objects)
	var groups: Array = []
	
	# Loop through each object in the input array
	for obj in objects:
		var matching_groups: Array = []
		
		# Check each existing group
		for group in groups:
			# Loop through the members of the group
			for member in group:
				# If the distance is within the threshold, mark this group as matching.
				if obj.global_position.distance_to(member.global_position) <= threshold:
					matching_groups.append(group)
					# We found a match in this group, no need to check further members.
					break
		# If the object is not near any existing group, create a new group.
		if matching_groups.is_empty():
			groups.append([obj])
		else:
			# Otherwise, merge all matching groups and add the current object.
			var merged_group: Array = []
			for group in matching_groups:
				merged_group += group  # Concatenate the group's objects.
			# Add the current object if not already included.
			if obj not in merged_group:
				merged_group.append(obj)
			
			# Remove the merged groups from the list of groups.
			for group in matching_groups:
				groups.erase(group)
			
			# Add the merged group back into groups.
			groups.append(merged_group)
	
	return groups


	
func get_cooked_food_for_group(foods: Array) -> Array:
	# Build an array of ingredient names from the group of Food nodes.
	var group_names: Array = []
	for food in foods:
		group_names.append(food.food_data.food_name)
	
	# Sort the group names so order doesn't matter.
	group_names.sort()
	
	# Check each recipe for an exact match.
	for recipe in recipes:
		var recipe_names: Array = []
		for ingredient in recipe.ingredients:
			recipe_names.append(ingredient.food_name)
		recipe_names.sort()
		
		# If the ingredient lists match exactly, return the recipe's output array.
		if group_names == recipe_names:
			return recipe.outputs
	
	# No matching recipe was found; return an empty array.
	return []
	
# Takes a partition (an array of arrays of Food nodes) and returns an array of cooked food outputs.
# Each element in the returned array is an Array of FoodResource (the outputs for that group).
func get_cooked_foods_for_partition(partition: Array) -> Array:
	var cooked_foods: Array = []
	for group in partition:
		var outputs: Array = get_cooked_food_for_group(group)
		# Always add the outputs array (even if it's empty)
		cooked_foods.append(outputs)
	return cooked_foods


# This function processes a partition of Food nodes (an array of groups) and returns an array of the newly spawned Food nodes.
# For each group in the partition that produces a recipe (i.e. get_cooked_foods_for_partition returns a non-empty array),
# the function calculates the average position of that group, spawns new Food nodes for each output,
# and then frees the original Food nodes in that group.
func process_partition_and_spawn_cooked_foods(partition: Array, separation: float = 100.0) -> Array:
	var cooked_results: Array = get_cooked_foods_for_partition(partition)
	var spawned_foods: Array = []
	
	# Loop over each group in the partition by index.
	for i in range(partition.size()):
		var outputs: Array = cooked_results[i]
		# If there is a valid recipe for this group (non-empty outputs)
		if outputs.size() > 0:
			# Compute the average position (center) of the ingredients.
			var group: Array = partition[i]
			var avg_pos: Vector2 = Vector2.ZERO
			for food in group:
				avg_pos += food.global_position
			avg_pos /= group.size()
			
			# Spawn new Food nodes using the outputs.
			var num_outputs = outputs.size()
			if num_outputs == 1:
				var new_food = food_scene.instantiate()
				new_food.food_data = outputs[0]
				new_food.global_position = avg_pos
				add_child(new_food)
				food_objects.append(new_food)
				spawned_foods.append(new_food)
			else:
				# Arrange multiple outputs in a circle around the center.
				for j in range(num_outputs):
					var angle = (2 * PI / num_outputs) * j
					var offset = Vector2(separation * cos(angle), separation * sin(angle))
					var new_food = food_scene.instantiate()
					new_food.food_data = outputs[j]
					new_food.global_position = avg_pos + offset
					add_child(new_food)
					food_objects.append(new_food)
					spawned_foods.append(new_food)
			
			# Free the original ingredients in this group.
			for food in group:
				food.queue_free()
				food_objects.erase(food)
				
		# Else: if the group doesn't match a recipe, do nothing (or you can decide to leave them as is).
	#food_objects = get_tree().get_nodes_in_group("food")
	return spawned_foods
