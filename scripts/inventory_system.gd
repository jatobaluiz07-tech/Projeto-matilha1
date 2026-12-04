class_name InventorySystem
extends Node

signal changed

var items: Dictionary = {}

func add_item(item_id: String, amount: int = 1) -> void:
	if amount <= 0:
		return
	items[item_id] = int(items.get(item_id, 0)) + amount
	changed.emit()

func has_item(item_id: String, amount: int = 1) -> bool:
	return int(items.get(item_id, 0)) >= amount

func consume_item(item_id: String, amount: int = 1) -> bool:
	if amount <= 0 or not has_item(item_id, amount):
		return false
	var remaining := int(items.get(item_id, 0)) - amount
	if remaining <= 0:
		items.erase(item_id)
	else:
		items[item_id] = remaining
	changed.emit()
	return true

func consume_costs(costs: Dictionary) -> bool:
	for item_id in costs.keys():
		if not has_item(str(item_id), int(costs[item_id])):
			return false
	for item_id in costs.keys():
		consume_item(str(item_id), int(costs[item_id]))
	return true

func set_items(new_items: Dictionary) -> void:
	items.clear()
	for item_id in new_items.keys():
		var amount := int(new_items[item_id])
		if amount > 0:
			items[str(item_id)] = amount
	changed.emit()

func get_summary() -> String:
	var labels := {
		"wood": "Madeira", "stone": "Pedra", "berries": "Frutas",
		"water": "Água", "stone_axe": "Machado de pedra",
		"campfire_kit": "Kit de fogueira"
	}
	var lines: Array[String] = []
	for item_id in items.keys():
		lines.append("%s: %d" % [labels.get(item_id, str(item_id)), int(items[item_id])])
	lines.sort()
	if lines.is_empty():
		return "Mochila vazia"
	return "\n".join(lines)
