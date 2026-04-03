# Custom Pickupable Items - Extension Guide

## Overview

The base `Pickupable` class is designed to be extended. Here are examples of how to create specialized item types with custom behavior.

---

## Example 1: Special Item (General Purpose)

**Script:** `special_item.gd`  
**Scene:** `Item_Special_Orb.tscn`

Features:
- Spinning visual effect
- Glow/emission material
- Custom special effects (healing, unlock, quest)
- Extensible design

**Export Variables:**
- `glow_color` - Color of the glowing effect
- `spin_speed` - How fast the item spins
- `special_effect` - Type of effect ("healing", "unlock", "quest")

**Usage:**
```gdscript
# In your level
var special_item = preload("res://scenes/Item_Special_Orb.tscn")
var instance = special_item.instantiate()
instance.position = Vector3(5, 1, 0)
add_child(instance)
```

---

## Example 2: Health Potion

**Script:** `health_potion.gd`  
**Scene:** `Item_Health_Potion.tscn`

Features:
- Restores health when picked up
- Red capsule shape for quick identification
- Customizable health restore amount

**Export Variables:**
- `health_restore` - How much health this potion restores
- `bottle_color` - Color of the potion bottle

**Usage:**
```gdscript
# Pick up potion somewhere in the level
# When picked up, prints: "Picked up Health Potion! +25 HP"
```

**Extending for use:**
```gdscript
# In player.gd or health manager
func use_health_potion():
	if inventory.has_item("Health Potion"):
		inventory.remove_item("Health Potion")
		restore_health(25)
```

---

## Example 3: Key Item

**Script:** `key_item.gd`  
**Scene:** `Item_Brass_Key.tscn`

Features:
- Matches keys to locks by type
- Can check if key opens a specific lock
- Gold-colored key mesh

**Export Variables:**
- `key_type` - Type identifier ("brass", "silver", "gold")
- `key_icon` - Display icon for UI

**Custom Method:**
- `matches_lock(lock_key_type: String) -> bool` - Returns true if key matches lock

**Usage with Lock:**
```gdscript
# In a lock/door script
extends Interactable

@export var required_key_type: String = "brass"

func interact():
	var player = get_tree().root.get_node("Player")
	
	# Check if player has the right key
	for item in player.inventory.get_items():
		# Try to get the item as a KeyItem
		# This is pseudo-code - in practice you'd store metadata
		if item == "Brass Key":
			player.inventory.remove_item(item)
			print("Door unlocked!")
			_open_door()
			return
	
	print("You need a brass key!")
```

---

## Creating Your Own Extended Pickupable

### Template

```gdscript
extends Pickupable

class_name MyCustomItem

# Add custom export variables
@export var my_property: String = "value"
@export var my_value: int = 10

func _ready():
	super._ready()
	# Initialize custom logic here
	print("Custom item ready: ", item_name)

func interact():
	# Custom logic before pickup
	print("Player is picking up custom item!")
	
	# Optional: trigger effects
	_play_effect()
	
	# Call parent to handle actual pickup
	super.interact()

func _play_effect():
	"""Custom effect when picked up"""
	print("Effect played!")
```

### Step-by-Step Creation

1. **Create the script:**
   - Save file in `scenes/` folder
   - Name it descriptively (e.g., `treasure_chest_item.gd`)
   - Extend `Pickupable` class
   - Add `class_name` (e.g., `class_name TreasureItem`)

2. **Add export variables:**
   ```gdscript
   @export var gold_amount: int = 100
   @export var item_rarity: String = "rare"
   ```

3. **Override `interact()` if needed:**
   ```gdscript
   func interact():
       print("Found treasure worth %d gold!" % gold_amount)
       super.interact()  # Essential! Call parent
   ```

4. **Create a scene:**
   - New Scene → Node3D
   - Attach your custom script
   - Add MeshInstance3D child with visual
   - Add StaticBody3D child with CollisionShape3D
   - Set export properties in inspector
   - Save as `Item_MyItem.tscn`

---

## Advanced: Adding Visual Feedback

### Example: Rotating Item with Pulse

```gdscript
extends Pickupable

class_name PulsingItem

@export var rotation_speed: float = 2.0
@export var pulse_scale: float = 1.2
var base_scale: Vector3

func _ready():
	super._ready()
	base_scale = scale
	set_process(true)

func _process(delta):
	# Rotate
	rotation.y += rotation_speed * delta
	
	# Pulse effect
	scale = base_scale * lerp(1.0, pulse_scale, (sin(get_tree().get_frame()) / 2.0 + 0.5))
```

### Example: Item with Particle Effect

```gdscript
extends Pickupable

class_name GlitterItem

@export var particle_material: Material

func _ready():
	super._ready()
	_create_particles()

func _create_particles():
	var particles = GPUParticles3D.new()
	particles.emitting = true
	add_child(particles)

func interact():
	super.interact()
	# Particles disappear with item
```

---

## Common Patterns

### Pattern 1: Item with Counter
```gdscript
extends Pickupable

class_name CountedItem

@export var count: int = 1

func interact():
	print("Picked up %d %s" % [count, item_name])
	super.interact()
```

### Pattern 2: Item with Cooldown
```gdscript
extends Pickupable

class_name CooldownItem

var pickup_cooldown: float = 0.0

func interact():
	if pickup_cooldown > 0:
		print("Item is on cooldown!")
		return
	
	super.interact()
	pickup_cooldown = 5.0  # 5 second cooldown
```

### Pattern 3: Stackable Items
```gdscript
extends Pickupable

class_name StackableItem

@export var stack_size: int = 1

func interact():
	# Add multiple copies to inventory
	for i in range(stack_size):
		player.inventory.add_item(item_name)
	
	queue_free()
```

---

## File Structure

```
scenes/
├── pickupable.gd (base class)
├── special_item.gd
├── health_potion.gd
├── key_item.gd
├── Item_Golden_Key.tscn
├── Item_Special_Orb.tscn
├── Item_Health_Potion.tscn
└── Item_Brass_Key.tscn
```

---

## Quick Reference

| Component | File | Purpose |
|-----------|------|---------|
| Base Pickupable | `pickupable.gd` | Foundation class |
| General Item | `special_item.gd` | Spinning/glowing items |
| Health Item | `health_potion.gd` | Consumable potions |
| Key Item | `key_item.gd` | Lock & key system |

---

## Tips

✅ Always call `super.interact()` in custom implementations  
✅ Use export variables for designer-friendly customization  
✅ Add visual feedback (glow, spin, particles)  
✅ Test edge cases (full inventory, duplicate items)  
✅ Document key types and purposes  
✅ Duplicate existing scenes to create variations quickly  

---

See **INVENTORY_SYSTEM.md** and **ADVANCED_EXAMPLES.md** for more integration patterns.
