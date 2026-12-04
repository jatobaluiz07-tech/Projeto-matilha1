extends Node3D

const WORLD_SCRIPT = preload("res://scripts/world_generator.gd")
const PLAYER_SCRIPT = preload("res://scripts/player_character.gd")
const HUD_SCRIPT = preload("res://scripts/game_hud.gd")
const CAMPFIRE_SCRIPT = preload("res://scripts/campfire.gd")

var inventory: InventorySystem
var survival: SurvivalSystem
var world: WorldGenerator
var player: PlayerCharacter
var hud: GameHUD
var campfires: Array[Campfire] = []

func _ready() -> void:
	inventory = InventorySystem.new()
	add_child(inventory)
	survival = SurvivalSystem.new()
	add_child(survival)
	world = WORLD_SCRIPT.new()
	add_child(world)
	world.build()
	player = PLAYER_SCRIPT.new()
	add_child(player)
	player.global_position = Vector3(0.0, 1.0, 7.0)
	hud = HUD_SCRIPT.new()
	add_child(hud)
	hud.setup(inventory, survival)
	hud.move_changed.connect(player.set_mobile_move)
	hud.jump_requested.connect(player.request_jump)
	hud.interact_requested.connect(_on_interact)
	hud.eat_requested.connect(_on_eat)
	hud.drink_requested.connect(_on_drink)
	hud.craft_requested.connect(_on_craft)
	hud.use_item_requested.connect(_on_use_item)
	hud.save_requested.connect(_save_game)
	survival.player_died.connect(_on_player_died)
	_load_game()
	_show_message("Explore, colete recursos e sobreviva.")

func _process(_delta: float) -> void:
	survival.near_fire = false
	for fire in campfires:
		if is_instance_valid(fire) and player.global_position.distance_to(fire.global_position) <= 4.5:
			survival.near_fire = true
			break

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		_on_interact()

func _on_interact() -> void:
	var nearest: ResourceNode = null
	var nearest_distance := 3.2
	for candidate in get_tree().get_nodes_in_group("interactable"):
		if not candidate is ResourceNode:
			continue
		var distance := player.global_position.distance_to(candidate.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = candidate
	if nearest == null:
		_show_message("Chegue mais perto de um recurso.")
		return
	var multiplier := 1
	if inventory.has_item("stone_axe") and nearest.item_id == "wood":
		multiplier = 2
	nearest.harvest(inventory, multiplier)
	var labels := {"wood": "Madeira", "stone": "Pedra", "berries": "Frutas", "water": "Água"}
	_show_message("Coletou %s x%d" % [labels.get(nearest.item_id, nearest.item_id), nearest.amount * multiplier])

func _on_eat() -> void:
	if inventory.consume_item("berries", 1):
		survival.eat(30.0)
		_show_message("Você comeu frutas.")
	else:
		_show_message("Você não tem frutas.")

func _on_drink() -> void:
	if inventory.consume_item("water", 1):
		survival.drink(38.0)
		_show_message("Você bebeu água.")
	else:
		_show_message("Colete água perto do lago.")

func _on_craft(recipe_id: String) -> void:
	var recipes := {
		"stone_axe": {"cost": {"wood": 2, "stone": 3}, "label": "Machado de pedra", "item": "stone_axe"},
		"campfire_kit": {"cost": {"wood": 3, "stone": 2}, "label": "Kit de fogueira", "item": "campfire_kit"}
	}
	if not recipes.has(recipe_id):
		return
	var recipe: Dictionary = recipes[recipe_id]
	if not inventory.consume_costs(recipe.cost):
		_show_message("Recursos insuficientes para fabricar %s." % recipe.label)
		return
	inventory.add_item(recipe.item, 1)
	_show_message("Fabricado: %s" % recipe.label)

func _on_use_item() -> void:
	if not inventory.consume_item("campfire_kit", 1):
		_show_message("Fabrique um kit de fogueira primeiro.")
		return
	var fire: Campfire = CAMPFIRE_SCRIPT.new()
	add_child(fire)
	fire.global_position = player.global_position - player.global_basis.z * 2.2
	fire.global_position.y = 0.0
	campfires.append(fire)
	_show_message("Fogueira acesa. Fique perto para recuperar vida.")

func _on_player_died() -> void:
	_show_message("Você desmaiou. Recuperou-se perto do acampamento.")
	player.global_position = Vector3(0.0, 1.0, 7.0)
	player.velocity = Vector3.ZERO
	survival.restore_after_respawn()

func _show_message(message: String) -> void:
	if is_instance_valid(hud):
		hud.notify(message)
	print(message)

func _save_game() -> void:
	var data := {
		"inventory": inventory.items,
		"survival": survival.to_dict(),
		"player_position": {"x": player.global_position.x, "y": player.global_position.y, "z": player.global_position.z}
	}
	if SaveManager.save_game(data):
		_show_message("Progresso salvo neste aparelho.")
	else:
		_show_message("Falha ao salvar o progresso.")

func _load_game() -> void:
	var data := SaveManager.load_game()
	if data.is_empty():
		return
	var saved_inventory: Variant = data.get("inventory", {})
	if saved_inventory is Dictionary:
		inventory.set_items(saved_inventory)
	var saved_survival: Variant = data.get("survival", {})
	if saved_survival is Dictionary:
		survival.load_values(saved_survival)
	var saved_position: Variant = data.get("player_position", {})
	if saved_position is Dictionary:
		player.global_position = Vector3(float(saved_position.get("x", 0.0)), float(saved_position.get("y", 1.0)), float(saved_position.get("z", 7.0)))
	_show_message("Save carregado.")

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST and is_instance_valid(inventory) and is_instance_valid(survival) and is_instance_valid(player):
		_save_game()
