extends Node
class_name InventorySystem

@export var stats_path: NodePath
@export var max_relic_slots := 12

var _stats: CharacterStats
var _equipped_gear: Dictionary = {}
var _relics: Dictionary = {}

func _ready() -> void:
	if stats_path != NodePath():
		_stats = get_node(stats_path) as CharacterStats
	elif get_parent() is CharacterStats:
		_stats = get_parent() as CharacterStats

func try_add_item(item: ItemData) -> bool:
	if item == null or _stats == null:
		return false

	if item.slot != ItemData.ItemSlot.RELIC:
		_equipped_gear[item.slot] = item
		_stats.add_modifier(item.stat_to_boost, item.flat_bonus, item.percent_bonus)
		return true

	if not _relics.has(item) and _relics.size() >= max_relic_slots:
		return false

	var count: int = _relics.get(item, 0)
	if count >= item.max_stack:
		return false

	_relics[item] = count + 1
	_stats.add_modifier(item.stat_to_boost, item.flat_bonus, item.percent_bonus)
	return true
