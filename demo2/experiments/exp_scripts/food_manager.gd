extends Node2D

var food_objects: Array = []

@export var combining_distace: float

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

func _process(_delta: float) -> void:
	var partitions = partition_objects(food_objects, combining_distace)
	print("Partitioned groups: ", partitions)
