extends Resource
class_name ItemData

enum ItemSlot { WEAPON, ARMOR, RING, RELIC }

@export var item_name := "Reliquia Oscura"
@export var slot: ItemSlot = ItemSlot.RELIC
@export var stat_to_boost: CharacterStats.StatType = CharacterStats.StatType.DAMAGE
@export var flat_bonus := 0.0
@export var percent_bonus := 0.1
@export var max_stack := 99
