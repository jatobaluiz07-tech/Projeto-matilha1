class_name SurvivalSystem
extends Node

signal changed
signal player_died

var health: float = 100.0
var hunger: float = 100.0
var thirst: float = 100.0
var _tick: float = 0.0
var _death_reported := false
var near_fire := false

func _process(delta: float) -> void:
	_tick += delta
	if _tick < 1.0:
		return
	var steps := int(_tick)
	_tick -= float(steps)
	hunger = maxf(0.0, hunger - 0.13 * steps)
	thirst = maxf(0.0, thirst - 0.22 * steps)
	if hunger <= 0.0 or thirst <= 0.0:
		health = maxf(0.0, health - 1.5 * steps)
	elif near_fire:
		health = minf(100.0, health + 0.7 * steps)
	if health <= 0.0 and not _death_reported:
		_death_reported = true
		player_died.emit()
	changed.emit()

func eat(amount: float = 28.0) -> void:
	hunger = minf(100.0, hunger + amount)
	changed.emit()

func drink(amount: float = 32.0) -> void:
	thirst = minf(100.0, thirst + amount)
	changed.emit()


func restore_after_respawn() -> void:
	health = 70.0
	hunger = maxf(35.0, hunger)
	thirst = maxf(35.0, thirst)
	_death_reported = false
	changed.emit()

func load_values(data: Dictionary) -> void:
	health = clampf(float(data.get("health", 100.0)), 0.0, 100.0)
	hunger = clampf(float(data.get("hunger", 100.0)), 0.0, 100.0)
	thirst = clampf(float(data.get("thirst", 100.0)), 0.0, 100.0)
	changed.emit()

func to_dict() -> Dictionary:
	return {"health": health, "hunger": hunger, "thirst": thirst}
