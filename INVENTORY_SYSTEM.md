# Pickup Item & Inventory System

## Overview
This is a complete pickup and inventory system for a Godot 4 game. Players can interact with items to pick them up, and they will be stored in an inventory system with a maximum capacity.

## Components

### 1. **Inventory System** (`inventory.gd`)
The core inventory management class that handles storing, adding, and removing items.

**Key Methods:**
- `add_item(item_name: String) -> bool` - Add an item to inventory
- `remove_item(item_name: String) -> bool` - Remove an item from inventory
- `has_item(item_name: String) -> bool` - Check if inventory contains item
- `get_items() -> Array` - Get all items in inventory
- `is_full() -> bool` - Check if inventory is full
- `get_item_count(item_name: String) -> int` - Get count of a specific item
- `clear_inventory()` - Clear all items

**Signals:**
- `item_added(item_name: String)` - Emitted when item is added
- `item_removed(item_name: String)` - Emitted when item is removed
- `inventory_changed` - Emitted when inventory changes

**Properties:**
- `max_items: int` - Maximum items inventory can hold (default: 10)

### 2. **Pickupable Item Script** (`pickupable.gd`)
Extends the `Interactable` class to make objects pickupable.

**How to Use:**
1. Attach `pickupable.gd` script to any Node
2. Set the `item_name` export variable (e.g., "Golden Key")
3. Optional: Add a `pickup_sound` AudioStream for audio feedback

**Features:**
- Automatically finds the player in the scene
- When interacted, adds itself to player's inventory
- Removes itself from scene after pickup
- Supports optional pickup sound effect

### 3. **Player Modifications** (`player.gd`)
Updated to include inventory functionality.

**New Features:**
- `inventory: Inventory` - The player's inventory instance
- `add_to_inventory(item_name: String) -> bool` - Method to add items
- Automatically creates inventory on ready

### 4. **Inventory UI** (`inventory_ui.gd`)
Canvas layer that displays the current inventory on screen.

**Features:**
- Shows inventory count and items
- Auto-updates when inventory changes
- Groups items with counts (e.g., "Golden Key x3")
- Positioned at top-left corner

**Customization:**
You can modify the position and font size in the InventoryUI.tscn scene file.

## How to Use

### Adding Pickupable Items to a Level

#### Method 1: Using the Template Scene
1. Open or create a level scene
2. Instance the `Item_Golden_Key.tscn` scene in your level
3. Adjust position as needed
4. Optional: Duplicate and rename for different item types

#### Method 2: Create Custom Item
1. Create a new Node3D in your scene
2. Add a MeshInstance3D child for visuals
3. Add a StaticBody3D child with CollisionShape3D for interaction
4. Attach `pickupable.gd` script to the root node
5. Set `item_name` to your desired name

### Example Level Setup
```
Level (Node3D)
├── Ground (MeshInstance3D)
├── Player (CharacterBody3D)
├── InventoryUI (CanvasLayer)
└── Items
    ├── Item_Golden_Key (Node3D - pickupable.gd)
    ├── Item_Red_Gem (Node3D - pickupable.gd)
    └── Item_Crystal (Node3D - pickupable.gd)
```

### Creating Different Item Types

You can create template scenes for different items:

**For a Red Gem:**
1. Duplicate Item_Golden_Key.tscn
2. Rename to Item_Red_Gem.tscn
3. Update material color to red
4. Change item_name to "Red Gem"

**For a Crystal:**
1. Duplicate Item_Golden_Key.tscn
2. Rename to Item_Crystal.tscn
3. Change mesh to box with different dimensions
4. Update material color to cyan
5. Change item_name to "Crystal"

## Interaction Flow

1. Player looks at an item with RayCast3D
2. RayCast3D detects the Pickupable object
3. Player presses "interact" key (default: E)
4. The item's `interact()` method is called
5. Item is added to player's inventory
6. Item is removed from the scene
7. Inventory UI updates to show new item

## Key Features

✅ **Inventory Management** - Add/remove items, check capacity
✅ **Pickup System** - Seamless item collection
✅ **UI Display** - Real-time inventory counter
✅ **Sound Effects** - Optional audio on pickup
✅ **Expandable** - Easy to create new item types
✅ **Signals** - Integrate with other game systems

## Customization Guide

### Changing Inventory Capacity
In `player.gd` _ready() function:
```gdscript
inventory.max_items = 20  # Change from 10 to 20
```

### Adding Custom Item Logic
Extend `pickupable.gd`:
```gdscript
extends Pickupable

func interact():
	# Custom logic before pickup
	print("Picking up: " + item_name)
	super.interact()
```

### Integrating with Game Systems
Listen to inventory signals:
```gdscript
player.inventory.item_added.connect(_on_item_added)

func _on_item_added(item_name: String):
	print("Player picked up: " + item_name)
	# Trigger quest updates, achievements, etc.
```

## Testing Checklist

- [ ] Player can move and look around
- [ ] Player can approach an item
- [ ] RayCast looks at item and interaction available
- [ ] Pressing "interact" key picks up item
- [ ] Inventory UI updates with new item name
- [ ] Item disappears from scene after pickup
- [ ] Can pick up multiple items
- [ ] Inventory shows counts correctly (x2, x3, etc.)
- [ ] Pickup works until inventory is full
- [ ] Full inventory prevents pickup

## Troubleshooting

**Items not pickupable:**
- Ensure RayCast3D is active and pointing forward
- Check that item script is set to `pickupable.gd`
- Verify Interactable collision is enabled

**Inventory not updating:**
- Ensure InventoryUI.tscn is in the scene
- Check console for errors
- Verify player has inventory instance

**Player can't find inventory:**
- Ensure inventory is created in player._ready()
- Check that nodes are in scene tree correctly

## Future Extensions

Possible additions:
- Drop items back to ground
- Use items from inventory (consumables, keys)
- Item descriptions and rarity
- Inventory sorting/filters
- Save/load inventory state
- Item combination (crafting)
