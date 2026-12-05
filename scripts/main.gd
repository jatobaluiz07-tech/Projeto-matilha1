extends Node3D

const WORLD_SCRIPT = preload("res://scripts/world_generator.gd")
const PLAYER_SCRIPT = preload("res://scripts/player_character.gd")
const HUD_SCRIPT = preload("res://scripts/game_hud.gd")
const CAMPFIRE_SCRIPT = preload("res://scripts/campfire.gd")
const WATER_BODY_SCRIPT = preload("res://scripts/water_body.gd")
const PLAYER_SPAWN := Vector3(0.0, 0.05, 7.0)

var inventory: InventorySystem
var survival: SurvivalSystem
var world: WorldGenerator
var player: PlayerCharacter
var hud: GameHUD
var campfires: Array[Campfire] = []
var collected_resource_ids: Array[String] = []
var _exit_save_done := false

func _ready() -> void:
	inventory = InventorySystem.new()
	add_child(inventory)
	survival = SurvivalSystem.new()
	add_child(survival)
	world = WORLD_SCRIPT.new()
	add_child(world)
	world.build()
	_create_water_body()
	player = PLAYER_SCRIPT.new()
	add_child(player)
	player.global_position = PLAYER_SPAWN
	_ensure_active_camera()
	print("[MATILHA] Elementos do mundo criados: ", world.get_child_count())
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
	hud.save_requested.connect(_on_manual_save_requested)
	survival.player_died.connect(_on_player_died)
	_load_game()
	_show_message("Explore, colete recursos e sobreviva.")

func _create_water_body() -> void:
	# Remove o plano antigo e sem interação criado pelo gerador do mundo.
	var old_pond := world.get_node_or_null("PondVisual")
	if old_pond != null:
		world.remove_child(old_pond)
		old_pond.queue_free()
	var pond = WATER_BODY_SCRIPT.new()
	pond.name = "PondWater"
	pond.set("water_size", Vector2(7.0, 5.0))
	pond.position = Vector3(7.0, 0.035, -13.5)
	add_child(pond)

func _ensure_active_camera() -> void:
	if is_instance_valid(player.camera):
		player.camera.make_current()
		if player.camera.is_current():
			print("[MATILHA] Câmera do jogador ativa.")
			return
	push_warning("[MATILHA] Câmera do jogador indisponível; ativando câmera reserva.")
	var fallback_camera := Camera3D.new()
	fallback_camera.name = "StartupFallbackCamera"
	fallback_camera.position = Vector3(0.0, 4.2, 14.0)
	add_child(fallback_camera)
	fallback_camera.look_at(Vector3(0.0, 0.9, 7.0), Vector3.UP)
	fallback_camera.make_current()
	print("[MATILHA] Câmera reserva ativa: ", fallback_camera.is_current())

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
	var collected_amount := nearest.amount * multiplier
	var resource_key := nearest.resource_key
	var item_id := nearest.item_id
	if nearest.harvest(inventory, multiplier):
		if not resource_key.is_empty() and not collected_resource_ids.has(resource_key):
			collected_resource_ids.append(resource_key)
	var labels := {"wood": "Madeira", "stone": "Pedra", "berries": "Frutas", "water": "Água"}
	_show_message("Coletou %s x%d" % [labels.get(item_id, item_id), collected_amount])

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

func _spawn_campfire(at: Vector3) -> void:
	var fire: Campfire = CAMPFIRE_SCRIPT.new()
	add_child(fire)
	fire.global_position = Vector3(at.x, 0.0, at.z)
	campfires.append(fire)

func _on_use_item() -> void:
	if not inventory.consume_item("campfire_kit", 1):
		_show_message("Fabrique um kit de fogueira primeiro.")
		return
	var fire_position := player.global_position - player.global_basis.z * 2.2
	_spawn_campfire(fire_position)
	_show_message("Fogueira acesa. Fique perto para recuperar vida.")

func _on_player_died() -> void:
	_show_message("Você desmaiou. Recuperou-se perto do acampamento.")
	player.global_position = PLAYER_SPAWN
	player.velocity = Vector3.ZERO
	survival.restore_after_respawn()

func _show_message(message: String) -> void:
	if is_instance_valid(hud):
		hud.notify(message)
	print(message)

func _serialize_campfires() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for fire in campfires:
		if is_instance_valid(fire):
			result.append({"x": fire.global_position.x, "z": fire.global_position.z})
	return result

func _on_manual_save_requested() -> void:
	_save_game(true)

func _save_game(show_feedback: bool = true) -> bool:
	if not is_instance_valid(inventory) or not is_instance_valid(survival) or not is_instance_valid(player):
		return false
	var data := {
		"schema_version": 2,
		"inventory": inventory.items,
		"survival": survival.to_dict(),
		"player_position": {"x": player.global_position.x, "y": player.global_position.y, "z": player.global_position.z},
		"collected_resources": collected_resource_ids,
		"campfires": _serialize_campfires()
	}
	if SaveManager.save_game(data):
		if show_feedback:
			_show_message("Progresso salvo neste aparelho.")
		else:
			print("[MATILHA] Salvamento automático de saída concluído.")
		return true
	if show_feedback:
		_show_message("Falha ao salvar o progresso.")
	else:
		push_warning("[MATILHA] Não foi possível salvar ao sair ou pausar o aplicativo.")
	return false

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
		var saved_x := float(saved_position.get("x", PLAYER_SPAWN.x))
		var saved_y := float(saved_position.get("y", PLAYER_SPAWN.y))
		var saved_z := float(saved_position.get("z", PLAYER_SPAWN.z))
		if absf(saved_x) <= 45.0 and absf(saved_z) <= 45.0 and saved_y >= -2.0 and saved_y <= 100.0:
			player.global_position = Vector3(saved_x, maxf(saved_y, PLAYER_SPAWN.y), saved_z)

	var saved_resources: Variant = data.get("collected_resources", [])
	if saved_resources is Array:
		for resource_key in saved_resources:
			var key := str(resource_key)
			if not key.is_empty() and not collected_resource_ids.has(key):
				collected_resource_ids.append(key)
	for candidate in get_tree().get_nodes_in_group("interactable"):
		if candidate is ResourceNode and collected_resource_ids.has(candidate.resource_key):
			candidate.queue_free()

	var saved_campfires: Variant = data.get("campfires", [])
	if saved_campfires is Array:
		for saved_fire in saved_campfires:
			if saved_fire is Dictionary:
				var fire_x := float(saved_fire.get("x", 0.0))
				var fire_z := float(saved_fire.get("z", 0.0))
				if absf(fire_x) <= 45.0 and absf(fire_z) <= 45.0:
					_spawn_campfire(Vector3(fire_x, 0.0, fire_z))
	_show_message("Save carregado.")

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_RESUMED:
		_exit_save_done = false
		return
	var should_save_for_exit := (
		what == NOTIFICATION_APPLICATION_PAUSED
		or what == NOTIFICATION_WM_GO_BACK_REQUEST
		or what == NOTIFICATION_WM_CLOSE_REQUEST
	)
	if should_save_for_exit and not _exit_save_done:
		_exit_save_done = true
		_save_game(false)
