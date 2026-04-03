extends PickupableItem

class_name SpecialItem

# You can add custom export variables here
@export var glow_color: Color = Color.YELLOW
@export var spin_speed: float = 2.0
@export var special_effect: String = ""  # e.g., "healing", "unlock", "quest"

var original_material: Material

func _ready():
	super._ready()
	
	# Add custom visual effects
	if glow_color != Color.BLACK:
		_apply_glow_effect()
	
	# Start rotating animation
	set_process(true)

func interact():
	"""Extended interact with custom effects"""
	print("Special Item '%s' interacted!" % item_name)
	
	# Execute custom effect based on type
	match special_effect:
		"healing":
			_apply_healing_effect()
		"unlock":
			_apply_unlock_effect()
		"quest":
			_apply_quest_effect()
	
	# Call parent pickup logic
	super.interact()

func _apply_glow_effect():
	"""Add a glowing material to the item"""
	if has_node("MeshInstance3D"):
		var mesh_instance = $MeshInstance3D
		if mesh_instance.material_override:
			original_material = mesh_instance.material_override
			var glow_material = original_material.duplicate()
			glow_material.emission = glow_color
			glow_material.emission_energy_multiplier = 1.5
			mesh_instance.material_override = glow_material

func _apply_healing_effect():
	"""Example: Healing effect"""
	print("✨ Health restored!")
	# You can trigger sound, particle effects, etc.

func _apply_unlock_effect():
	"""Example: Unlock effect"""
	print("🔓 Door unlocked!")

func _apply_quest_effect():
	"""Example: Quest marker"""
	print("📍 Quest item collected!")
