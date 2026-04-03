extends PickupableItem

class_name KeyItem

@export var key_type: String = "brass"  # Type of key for matching locks
@export var key_icon: String = "🔑"

func interact():
	"""Pick up the key"""
	print("%s Picked up %s Key!" % [key_icon, item_name])
	super.interact()

func matches_lock(lock_key_type: String) -> bool:
	"""Check if this key matches a lock"""
	return key_type.to_lower() == lock_key_type.to_lower()
