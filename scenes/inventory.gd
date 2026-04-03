extends Node

class_name Inventory

signal item_added(item_name: String)
signal item_removed(item_name: String)
signal inventory_changed

@export var max_items: int = 10

var items: Array = []

func _ready():
	pass

func add_item(item_name: String) -> bool:
	"""Add an item to the inventory"""
	if items.size() < max_items:
		items.append(item_name)
		item_added.emit(item_name)
		inventory_changed.emit()
		return true
	else:
		print("Inventory is full!")
		return false

func remove_item(item_name: String) -> bool:
	"""Remove an item from the inventory"""
	var index = items.find(item_name)
	if index != -1:
		items.remove_at(index)
		item_removed.emit(item_name)
		inventory_changed.emit()
		return true
	else:
		print("Item not found in inventory: " + item_name)
		return false

func has_item(item_name: String) -> bool:
	"""Check if inventory contains an item"""
	return items.find(item_name) != -1

func get_item_count(item_name: String) -> int:
	"""Get count of a specific item"""
	var count = 0
	for item in items:
		if item == item_name:
			count += 1
	return count

func clear_inventory():
	"""Clear all items from inventory"""
	items.clear()
	inventory_changed.emit()

func get_items() -> Array:
	"""Get all items in inventory"""
	return items.duplicate()

func is_full() -> bool:
	"""Check if inventory is full"""
	return items.size() >= max_items

func get_space_left() -> int:
	"""Get remaining space in inventory"""
	return max_items - items.size()
