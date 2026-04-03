# Advanced Usage & Integration Examples

## Code Examples

### Example 1: Listen to Inventory Changes in Main Script

```gdscript
# In a main game manager or level script
extends Node3D

func _ready():
	var player = $Player
	player.inventory.item_added.connect(_on_item_picked_up)
	player.inventory.item_removed.connect(_on_item_used)
	player.inventory.inventory_changed.connect(_on_inventory_changed)

func _on_item_picked_up(item_name: String):
	print("Player picked up: ", item_name)
	# Trigger achievement, sound effect, or quest update
	match item_name:
		"Golden Key":
			_unlock_achievement("Key Master")
		"Red Gem":
			_play_sound("gem_pickup")

func _on_item_used(item_name: String):
	print("Item removed from inventory: ", item_name)

func _on_inventory_changed():
	var player = $Player
	print("Current inventory: ", player.inventory.get_items())
```

### Example 2: Check Inventory Before Entering Door

```gdscript
# In an interactable door or gate script
extends Interactable

class_name LockedDoor

@export var required_item: String = "Golden Key"

func interact():
	var player = get_tree().root.get_node("Player")
	
	if player.inventory.has_item(required_item):
		# Remove the key from inventory
		player.inventory.remove_item(required_item)
		print("Door unlocked!")
		# Open the door animation/logic
		_open_door()
	else:
		print("You need a ", required_item, " to open this door!")
```

### Example 3: Create Consumable Items

```gdscript
# Custom pickupable for health potions
extends Pickupable

class_name HealthPotion

@export var health_restore: int = 25

func interact():
	# Add item to inventory
	super.interact()
	# Don't remove from scene yet, allow multiple pickups
	queue_free()

func use_item(player):
	"""Called when player uses the potion"""
	if player.has_method("restore_health"):
		player.restore_health(health_restore)
	player.inventory.remove_item(item_name)
	print("Used health potion! Restored ", health_restore, " HP")
```

### Example 4: Create Collectibles for Quests

```gdscript
# Track collectibles for quest completion
extends Node3D

class_name QuestManager

var required_items = {
	"Artifact A": 1,
	"Artifact B": 2,
	"Artifact C": 1
}

var quest_complete = false

func _ready():
	var player = $Player
	player.inventory.item_added.connect(_check_quest_progress)

func _check_quest_progress(item_name: String):
	if item_name in required_items:
		var player = $Player
		var has_all = true
		
		for item_name in required_items:
			var count = player.inventory.get_item_count(item_name)
			if count < required_items[item_name]:
				has_all = false
				print("Need %d more %s" % [required_items[item_name] - count, item_name])
		
		if has_all and not quest_complete:
			_complete_quest()

func _complete_quest():
	quest_complete = true
	print("Quest completed!")
	# Reward player
```

### Example 5: Inventory Limit Feedback

```gdscript
# Give player feedback when trying to pick up full inventory
extends Pickupable

func interact():
	if not player:
		return
	
	if player.inventory.is_full():
		print("Inventory is full! Drop something to pick up this item.")
		# Optional: Play 'inventory full' sound
		if pickup_sound:
			var audio_player = AudioStreamPlayer3D.new()
			audio_player.stream = pickup_sound
			audio_player.pitch_scale = 0.5  # Lower pitch for error
			add_child(audio_player)
			audio_player.play()
			await audio_player.finished
			audio_player.queue_free()
		return
	
	super.interact()
```

### Example 6: Drop Item from Inventory

```gdscript
# Add to player.gd to support dropping items
extends CharacterBody3D

# ... existing code ...

@export var item_scene_template: PackedScene = preload("res://scenes/Item_Golden_Key.tscn")

func drop_item(item_name: String) -> bool:
	"""Drop first instance of item from inventory"""
	if inventory.remove_item(item_name):
		# Instantiate item at player position + forward Vector
		var item_instance = item_scene_template.instantiate()
		item_instance.position = global_position + -head.basis.z * 2
		get_parent().add_child(item_instance)
		
		# Optional: Apply velocity to dropped item
		if item_instance is RigidBody3D:
			item_instance.linear_velocity = -head.basis.z * 5
		
		return true
	return false

func _input(event):
	# Existing code...
	
	if Input.is_action_just_pressed("drop_item"):
		drop_item("Golden Key")
```

### Example 7: Save & Load Inventory

```gdscript
# SaveManager script
extends Node

const SAVE_FILE = "user://inventory_save.json"

func save_inventory(player):
	var save_data = {
		"items": player.inventory.get_items()
	}
	
	var file = FileAccess.open(SAVE_FILE, FileAccess.WRITE)
	file.store_var(save_data)
	print("Inventory saved!")

func load_inventory(player):
	if not FileAccess.file_exists(SAVE_FILE):
		print("No save file found")
		return
	
	var file = FileAccess.open(SAVE_FILE, FileAccess.READ)
	var save_data = file.get_var()
	
	player.inventory.clear_inventory()
	for item in save_data["items"]:
		player.inventory.add_item(item)
	
	print("Inventory loaded!")
```

---

## Integration Scenarios

### Scenario 1: Lock & Key System

1. Create `Item_Golden_Key.tscn` (already done)
2. Create `LockedDoor.tscn`:
   - Use LockedDoor script
   - Set required_item to "Golden Key"
3. Place both in level
4. Player must get key before opening door

### Scenario 2: Quest Collection System

1. Create multiple item templates: `Item_Artifact_A.tscn`, etc.
2. Attach QuestManager script to level
3. Set up required_items dictionary
4. Place items throughout level
5. Complete quest by collecting all items

### Scenario 3: Shop/Trade System

```gdscript
extends Interactable

class_name ShopKeeper

@export var trade_item: String = "Gold Coin"
@export var reward_item: String = "Health Potion"

func interact():
	var player = get_tree().root.get_node("Player")
	
	if player.inventory.has_item(trade_item):
		player.inventory.remove_item(trade_item)
		player.inventory.add_item(reward_item)
		print("Trade successful!")
```

---

## Performance Tips

1. **Limit inventory size** for console compatibility:
   ```gdscript
   inventory.max_items = 5  # Mobile friendly
   ```

2. **Cache inventory reference** in frequently accessed scripts:
   ```gdscript
   var player_inventory: Inventory
   
   func _ready():
       player_inventory = get_tree().root.get_node("Player").inventory
   ```

3. **Use item_count() instead of iterating items array:**
   ```gdscript
   # Good
   var count = inventory.get_item_count("Gold Coin")
   
   # Avoid in loop
   for item in inventory.get_items():
       if item == "Gold Coin":
           count += 1
   ```

---

## Advanced Customization

### Custom Item Types

```gdscript
# Create abstract classes for different item behaviors
extends Pickupable

class_name WeaponItem

@export var damage: int = 10
@export var fire_rate: float = 1.0

# Add weapon-specific properties
```

### Inventory Event System

```gdscript
# Create custom signals for game integration
inventory.item_added.connect(func(item):
	emit_custom_signal("on_item_collected", item)
)
```

---

For more information, see **INVENTORY_SYSTEM.md** and **QUICK_START.md**
