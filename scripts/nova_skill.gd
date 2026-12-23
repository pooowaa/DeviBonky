extends Node3D

@export var stats: CharacterStats
@export var base_cooldown := 2.5
@export var damage_multiplier := 1.4
@export var nova_area: Area3D

var _timer := 0.0

func _ready() -> void:
	if stats == null:
		stats = get_parent().get_node_or_null("CharacterStats")
	if nova_area == null:
		nova_area = get_node_or_null("NovaArea")

func _process(delta: float) -> void:
	var atk_speed := max(0.2, stats.get_stat(CharacterStats.StatType.ATTACK_SPEED)) if stats != null else 1.0
	_timer += delta * atk_speed
	if _timer >= base_cooldown:
		_timer = 0.0
		_cast_nova()

func _cast_nova() -> void:
	if nova_area == null:
		return

	var base_dmg := stats.get_stat(CharacterStats.StatType.DAMAGE) if stats != null else 15.0
	var crit_chance := stats.get_stat(CharacterStats.StatType.CRIT_CHANCE) if stats != null else 0.0

	for body in nova_area.get_overlapping_bodies():
		if body.has_method("take_damage"):
			var is_crit := randf() < crit_chance
			var dmg := base_dmg * damage_multiplier * (2.0 if is_crit else 1.0)
			body.take_damage(dmg)
