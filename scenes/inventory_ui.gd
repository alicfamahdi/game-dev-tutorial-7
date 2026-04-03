extends CanvasLayer

class_name InventoryUI

@onready var inventory_label: Label
var player_inventory: Inventory

func _ready():
	# Create the label for inventory display if it doesn't exist
	if not has_node("InventoryLabel"):
		inventory_label = Label.new()
		inventory_label.name = "InventoryLabel"
		add_child(inventory_label)
		inventory_label.position = Vector2(10, 10)
		inventory_label.text = "Inventory: Empty"
		inventory_label.add_theme_font_size_override("font_size", 20)
	else:
		inventory_label = $InventoryLabel
	
	# Find the player and connect to inventory changes
	await get_tree().process_frame
	var player = get_tree().root.get_node_or_null("Player")
	if player and player.has_method("get_inventory"):
		player_inventory = player.inventory
		player_inventory.inventory_changed.connect(_on_inventory_updated)
		_on_inventory_updated()
	elif player and hasattr(player, "inventory"):
		player_inventory = player.inventory
		player_inventory.inventory_changed.connect(_on_inventory_updated)
		_on_inventory_updated()

func _on_inventory_updated():
	"""Update the inventory display"""
	if player_inventory:
		var items = player_inventory.get_items()
		if items.is_empty():
			inventory_label.text = "Inventory: Empty"
		else:
			var item_counts = {}
			for item in items:
				if item not in item_counts:
					item_counts[item] = 0
				item_counts[item] += 1
			
			var display_text = "Inventory (%d/%d): " % [items.size(), player_inventory.max_items]
			var item_list = []
			for item_name in item_counts:
				if item_counts[item_name] > 1:
					item_list.append("%s x%d" % [item_name, item_counts[item_name]])
				else:
					item_list.append(item_name)
			
			display_text += ", ".join(item_list)
			inventory_label.text = display_text
