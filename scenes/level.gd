extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var special_item = preload("res://scenes/Item_Special_Orb.tscn")
	var instance = special_item.instantiate()
	instance.position = Vector3(5, 1, 0)
	add_child(instance) # Replace with function body.
