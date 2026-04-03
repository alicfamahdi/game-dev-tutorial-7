# Quick Start Guide - Pickup & Inventory System

## What's Been Implemented

A complete pickup and inventory system with the following components:

### Scripts Created:
1. **`inventory.gd`** - Core inventory management system
2. **`pickupable.gd`** - Makes objects pickupable and interactable
3. **`inventory_ui.gd`** - UI system to display inventory on screen
4. **Modified `player.gd`** - Added inventory support to player

### Scenes Created:
1. **`InventoryUI.tscn`** - Canvas layer for displaying inventory
2. **`Item_Golden_Key.tscn`** - Example pickupable item template

### Documentation:
- **`INVENTORY_SYSTEM.md`** - Complete system documentation

---

## Quick Setup Steps

### 1. Add InventoryUI to Your Level
Open any level scene (e.g., `Level.tscn`) and add the `InventoryUI.tscn`:
- Right-click in scene tree → "Instance Child Scene"
- Browse to `InventoryUI.tscn` → Select → Open

### 2. Add Pickupable Items to Level
Instance `Item_Golden_Key.tscn` in your level:
- Right-click in scene tree → "Instance Child Scene"
- Browse to `Item_Golden_Key.tscn` → Select → Open
- Position the item in your level
- You can duplicate it and move copies around

### 3. Test in Game
1. Run the scene
2. Navigate player to an item
3. Look at the item (RayCast3D should detect it)
4. Press **E** (interact key) to pick it up
5. Watch the inventory counter update in top-left corner

---

## Example Level Setup

Here's how to modify `Level.tscn` to use the system:

```
Level (Node3D)
├── Ground (MeshInstance3D)
├── Player (CharacterBody3D) - already has inventory
├── InventoryUI (CanvasLayer) ← ADD THIS
├── Item_Golden_Key (Node3D) ← ADD THIS @ position (5, 1, 5)
├── Item_Golden_Key (Node3D) ← DUPLICATE @ position (10, 1, 0)
└── Item_Golden_Key (Node3D) ← DUPLICATE @ position (-5, 1, 3)
```

---

## Creating Custom Item Templates

### Create a Red Gem
1. Duplicate `Item_Golden_Key.tscn` → right-click save as `Item_Red_Gem.tscn`
2. Open the new scene
3. Select MeshInstance3D
4. In Inspector, expand "Material Override" → StandardMaterial3D
5. Change albedo_color to red (Color 1, 0, 0, 1)
6. Select the root PickupableItem node
7. In Inspector, change item_name to "Red Gem"
8. Save the scene

### Create a Crystal
1. Duplicate `Item_Golden_Key.tscn` → right-click save as `Item_Crystal.tscn`
2. Open the new scene
3. Select the BoxMesh3D:
   - Set size to (0.4, 0.5, 0.4)
4. Select Material Override → StandardMaterial3D:
   - Change color to cyan (Color 0, 1, 1, 1)
5. Update item_name to "Crystal"
6. Save the scene

---

## Interaction Workflow

1. **Player looks at item** → RayCast3D from camera detects it
2. **Press E key** → Sends interact signal to Pickupable object
3. **Item added to inventory** → Inventory.add_item() called
4. **Item removed from level** → queue_free() called
5. **UI updates** → InventoryUI displays new item count

---

## Object Types

### Pickupable Items
- **Script:** `pickupable.gd`
- **Key Export Variables:**
  - `item_name`: Name to display in inventory
  - `pickup_sound`: Optional audio on pickup
- **Features:** Auto-removes from scene when picked up

### Inventory
- **Max capacity:** 10 items (customizable)
- **Features:** Track items, emit signals, check capacity
- **Access:** `player.inventory.get_items()`

### Interactable Base
- **Purpose:** Base class for any interactive object
- **Method:** `interact()` - called when player interacts

---

## Testing Checklist

- [ ] Level loads with Player and InventoryUI
- [ ] Pickupable items visible in level
- [ ] Player can move and look around
- [ ] RayCast3D points forward from camera
- [ ] Can look at item and see it highlighted (optional)
- [ ] Press E to pick up item
- [ ] Item disappears from level
- [ ] Inventory text updates in top-left
- [ ] Shows item name and count
- [ ] Can pick up multiple items
- [ ] Inventory counts duplicates (e.g., "x2")

---

## Troubleshooting

**Items not picking up:**
| Issue | Solution |
|-------|----------|
| Script not attached | Verify Node has `pickupable.gd` script |
| No collision | Ensure StaticBody3D has CollisionShape3D |
| RayCast not working | Check Player has RayCast3D with correct target_position |
| Inventory not showing | Ensure InventoryUI.tscn is in scene tree |

**Inventory not updating:**
- Check console for errors (F5 shows debug output)
- Verify InventoryUI label node exists
- Check player was created before inventory

---

## Next Steps

1. **Test with your level:** Add InventoryUI and Item_Golden_Key to Level.tscn
2. **Create more items:** Duplicate and customize item templates
3. **Add item effects:** Extend `pickupable.gd` with custom logic
4. **Save/Load:** Use signals to save inventory state
5. **Use items:** Create script to consume items from inventory

---

## File Locations

| File | Location |
|------|----------|
| Inventory System | `scenes/inventory.gd` |
| Pickupable Script | `scenes/pickupable.gd` |
| UI Display | `scenes/inventory_ui.gd` |
| UI Scene | `scenes/InventoryUI.tscn` |
| Item Template | `scenes/Item_Golden_Key.tscn` |
| Documentation | `INVENTORY_SYSTEM.md` |

---

**Ready to test? Add the InventoryUI.tscn and Item_Golden_Key.tscn to your level and run it!**
