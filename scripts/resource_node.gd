class_name ResourceNode
extends Node3D

@export var item_id: String = "wood"
@export_range(1, 20, 1) var amount: int = 1

var _base_y: float = 0.0
var _phase: float = 0.0

func _ready() -> void:
	add_to_group("interactable")
	_base_y = position.y
	_phase = global_position.x * 0.71 + global_position.z * 0.29

func _process(_delta: float) -> void:
	position.y = _base_y + sin(Time.get_ticks_msec() * 0.0018 + _phase) * 0.08

func harvest(inventory: InventorySystem, multiplier: int = 1) -> void:
	if not is_instance_valid(inventory):
		return
	inventory.add_item(item_id, amount * maxi(1, multiplier))
	queue_free()
