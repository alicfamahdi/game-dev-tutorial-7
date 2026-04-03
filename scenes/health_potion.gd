extends PickupableItem

class_name HealthPotion

@export var health_restore: int = 25
@export var bottle_color: Color = Color.RED

func interact():
	"""Pick up the health potion"""
	print("Picked up Health Potion! +%d HP" % health_restore)
	super.interact()
