extends Interactable

class_name PickupableItem

@export var item_name: String = "Item"
@export var pickup_sound: AudioStream = null

var player: Node

func _ready():
	# Try to find the player in the scene
	player = get_tree().root.get_node_or_null("Player")
	if not player:
		player = get_tree().get_first_node_in_group("player")

func interact():
	"""Called when the player interacts with this item"""
	if player:
		# Try to add item to player's inventory
		if player.has_method("add_to_inventory"):
			if player.add_to_inventory(item_name):
				# Play pickup sound if available
				if pickup_sound:
					# Create and play audio
					var audio_player = AudioStreamPlayer3D.new()
					audio_player.stream = pickup_sound
					add_child(audio_player)
					audio_player.play()
					await audio_player.finished
					audio_player.queue_free()
				
			# Remove the item from the scene
			queue_free()
			return
	
	print("Failed to pick up item: " + item_name)
