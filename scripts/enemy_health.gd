extends CharacterBody3D

@export var max_hp := 40.0
@export var contact_damage := 12.0
@export var move_speed := 3.5
@export var xp_reward := 10

var _hp := 40.0
var _player: Node3D

func _ready() -> void:
	_hp = max_hp
	add_to_group("enemy")
	_player = get_tree().get_first_node_in_group("player") as Node3D

func _physics_process(delta: float) -> void:
	if _player == null:
		return
	var dir := _player.global_position - global_position
	dir.y = 0.0
	if dir.length_squared() > 0.25:
		velocity = dir.normalized() * move_speed
		move_and_slide()

	# Daño de contacto simple si está muy cerca
	if dir.length() < 1.3 and _player.has_method("take_damage"):
		_player.take_damage(contact_damage * delta)

func take_damage(amount: float) -> void:
	_hp -= amount
	if _hp <= 0.0:
		var prog := get_node_or_null("/root/RunProgression")
		if prog != null and prog.has_method("add_xp"):
			prog.add_xp(xp_reward)
		queue_free()
