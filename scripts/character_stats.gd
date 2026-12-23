extends Node
class_name CharacterStats

signal hp_changed(current: float, max_hp: float)
signal died

enum StatType {
	MAX_HP,
	MOVE_SPEED,
	DAMAGE,
	ATTACK_SPEED,
	CRIT_CHANCE,
	PICKUP_RADIUS,
	ARMOR,
}

@export var base_max_hp := 100.0
@export var base_move_speed := 6.0
@export var base_damage := 18.0
@export var base_attack_speed := 1.0
@export var base_crit_chance := 0.05
@export var base_pickup_radius := 2.5
@export var base_armor := 0.0

var current_hp := 100.0
var _modifiers: Dictionary = {}

func _ready() -> void:
	for stat in StatType.values():
		_modifiers[stat] = []
	current_hp = get_stat(StatType.MAX_HP)
	hp_changed.emit(current_hp, get_stat(StatType.MAX_HP))

func add_modifier(stat: StatType, flat_bonus: float, percent_bonus: float) -> void:
	_modifiers[stat].append({"flat": flat_bonus, "percent": percent_bonus})
	if stat == StatType.MAX_HP:
		var max_hp := get_stat(StatType.MAX_HP)
		current_hp = min(current_hp + flat_bonus, max_hp)
		hp_changed.emit(current_hp, max_hp)

func get_stat(stat: StatType) -> float:
	var base_val := 0.0
	match stat:
		StatType.MAX_HP: base_val = base_max_hp
		StatType.MOVE_SPEED: base_val = base_move_speed
		StatType.DAMAGE: base_val = base_damage
		StatType.ATTACK_SPEED: base_val = base_attack_speed
		StatType.CRIT_CHANCE: base_val = base_crit_chance
		StatType.PICKUP_RADIUS: base_val = base_pickup_radius
		StatType.ARMOR: base_val = base_armor

	var flat := 0.0
	var percent := 0.0
	for mod in _modifiers[stat]:
		flat += mod["flat"]
		percent += mod["percent"]

	return max(0.0, (base_val + flat) * (1.0 + percent))

func take_damage(raw_damage: float) -> void:
	var armor := get_stat(StatType.ARMOR)
	var mitigation := armor / (armor + 100.0)
	var final_damage := max(1.0, raw_damage * (1.0 - mitigation))

	current_hp = max(0.0, current_hp - final_damage)
	hp_changed.emit(current_hp, get_stat(StatType.MAX_HP))

	if current_hp <= 0.0:
		died.emit()

func heal(amount: float) -> void:
	var max_hp := get_stat(StatType.MAX_HP)
	current_hp = min(max_hp, current_hp + amount)
	hp_changed.emit(current_hp, max_hp)
