extends Node

signal level_up(new_level: int)

var level := 1
var xp := 0

func xp_to_next() -> int:
	return 25 + (level - 1) * 20

func add_xp(amount: int) -> void:
	xp += amount
	while xp >= xp_to_next():
		xp -= xp_to_next()
		level += 1
		level_up.emit(level)
		print("¡Subiste a nivel ", level, "!")
