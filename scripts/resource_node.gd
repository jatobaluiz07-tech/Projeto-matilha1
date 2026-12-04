class_name ResourceNode
extends Area3D

@export var resource_key: String = ""
@export var item_id: String = "wood"
@export_range(1, 20, 1) var amount: int = 1

var _base_y: float = 0.0
var _phase: float = 0.0

func _ready() -> void:
	add_to_group("interactable")
	collision_layer = 2
	collision_mask = 1
	monitoring = true
	monitorable = true
	_base_y = position.y
	_phase = global_position.x * 0.71 + global_position.z * 0.29

func _process(_delta: float) -> void:
	position.y = _base_y + sin(Time.get_ticks_msec() * 0.0018 + _phase) * 0.06

func harvest(inventory: InventorySystem, multiplier: int = 1) -> bool:
	if not is_instance_valid(inventory) or amount <= 0:
		return false
	inventory.add_item(item_id, amount * maxi(1, multiplier))
	monitoring = false
	monitorable = false
	queue_free()
	return true
