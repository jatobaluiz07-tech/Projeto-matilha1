class_name GameHUD
extends CanvasLayer

signal move_changed(value: Vector2)
signal jump_requested
signal interact_requested
signal eat_requested
signal drink_requested
signal craft_requested(recipe_id: String)
signal use_item_requested
signal save_requested

var inventory: InventorySystem
var survival: SurvivalSystem
var status_label: Label
var inventory_label: Label
var craft_panel: PanelContainer
var inventory_panel: PanelContainer
var toast_label: Label
var _toast_time := 0.0

const JOYSTICK_SCRIPT = preload("res://scripts/mobile_joystick.gd")

func _ready() -> void:
	_build_ui()

func _process(delta: float) -> void:
	if _toast_time > 0.0:
		_toast_time -= delta
		if _toast_time <= 0.0 and is_instance_valid(toast_label):
			toast_label.text = ""

func notify(message: String) -> void:
	if is_instance_valid(toast_label):
		toast_label.text = message
		_toast_time = 3.0

func setup(inventory_ref: InventorySystem, survival_ref: SurvivalSystem) -> void:
	inventory = inventory_ref
	survival = survival_ref
	if is_instance_valid(inventory):
		inventory.changed.connect(_refresh_inventory)
	if is_instance_valid(survival):
		survival.changed.connect(_refresh_status)
	_refresh_inventory()
	_refresh_status()

func _build_ui() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_PASS
	add_child(root)

	var status_panel := PanelContainer.new()
	status_panel.position = Vector2(18, 18)
	status_panel.custom_minimum_size = Vector2(280, 96)
	root.add_child(status_panel)
	status_label = Label.new()
	status_label.add_theme_font_size_override("font_size", 18)
	status_panel.add_child(status_label)

	var joystick: MobileJoystick = JOYSTICK_SCRIPT.new()
	joystick.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	joystick.offset_left = 24
	joystick.offset_top = -194
	joystick.offset_right = 196
	joystick.offset_bottom = -22
	joystick.vector_changed.connect(func(value: Vector2): move_changed.emit(value))
	root.add_child(joystick)

	var inventory_button := _make_button("MOCHILA", Vector2(-190, 18), Vector2(-18, 66), Control.PRESET_TOP_RIGHT)
	inventory_button.pressed.connect(_toggle_inventory)
	root.add_child(inventory_button)
	var craft_button := _make_button("CRAFT", Vector2(-190, 76), Vector2(-18, 124), Control.PRESET_TOP_RIGHT)
	craft_button.pressed.connect(_toggle_craft)
	root.add_child(craft_button)
	var save_button := _make_button("SALVAR", Vector2(-190, 134), Vector2(-18, 182), Control.PRESET_TOP_RIGHT)
	save_button.pressed.connect(func(): save_requested.emit())
	root.add_child(save_button)

	var jump_button := _make_button("PULAR", Vector2(-180, -224), Vector2(-24, -166), Control.PRESET_BOTTOM_RIGHT)
	jump_button.pressed.connect(func(): jump_requested.emit())
	root.add_child(jump_button)
	var interact_button := _make_button("COLHER", Vector2(-180, -158), Vector2(-24, -100), Control.PRESET_BOTTOM_RIGHT)
	interact_button.pressed.connect(func(): interact_requested.emit())
	root.add_child(interact_button)
	var eat_button := _make_button("COMER", Vector2(-180, -92), Vector2(-24, -34), Control.PRESET_BOTTOM_RIGHT)
	eat_button.pressed.connect(func(): eat_requested.emit())
	root.add_child(eat_button)
	var drink_button := _make_button("BEBER", Vector2(-350, -92), Vector2(-194, -34), Control.PRESET_BOTTOM_RIGHT)
	drink_button.pressed.connect(func(): drink_requested.emit())
	root.add_child(drink_button)
	var use_button := _make_button("FOGO", Vector2(-350, -158), Vector2(-194, -100), Control.PRESET_BOTTOM_RIGHT)
	use_button.pressed.connect(func(): use_item_requested.emit())
	root.add_child(use_button)

	toast_label = Label.new()
	toast_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	toast_label.offset_left = -260
	toast_label.offset_top = 128
	toast_label.offset_right = 260
	toast_label.offset_bottom = 170
	toast_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	toast_label.add_theme_font_size_override("font_size", 20)
	root.add_child(toast_label)

	_build_inventory_panel(root)
	_build_craft_panel(root)

func _make_button(text_value: String, offset_min: Vector2, offset_max: Vector2, preset: int) -> Button:
	var button := Button.new()
	button.text = text_value
	button.set_anchors_preset(preset)
	button.offset_left = offset_min.x
	button.offset_top = offset_min.y
	button.offset_right = offset_max.x
	button.offset_bottom = offset_max.y
	button.add_theme_font_size_override("font_size", 16)
	button.focus_mode = Control.FOCUS_NONE
	return button

func _build_inventory_panel(root: Control) -> void:
	inventory_panel = PanelContainer.new()
	inventory_panel.set_anchors_preset(Control.PRESET_CENTER)
	inventory_panel.offset_left = -190
	inventory_panel.offset_top = -150
	inventory_panel.offset_right = 190
	inventory_panel.offset_bottom = 150
	inventory_panel.visible = false
	root.add_child(inventory_panel)
	var column := VBoxContainer.new()
	inventory_panel.add_child(column)
	var title := Label.new()
	title.text = "MOCHILA"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 22)
	column.add_child(title)
	inventory_label = Label.new()
	inventory_label.custom_minimum_size = Vector2(330, 170)
	column.add_child(inventory_label)
	var close := Button.new()
	close.text = "FECHAR"
	close.pressed.connect(func(): inventory_panel.visible = false)
	column.add_child(close)

func _build_craft_panel(root: Control) -> void:
	craft_panel = PanelContainer.new()
	craft_panel.set_anchors_preset(Control.PRESET_CENTER)
	craft_panel.offset_left = -210
	craft_panel.offset_top = -170
	craft_panel.offset_right = 210
	craft_panel.offset_bottom = 170
	craft_panel.visible = false
	root.add_child(craft_panel)
	var column := VBoxContainer.new()
	craft_panel.add_child(column)
	var title := Label.new()
	title.text = "BANCADA DE CRAFTING"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 20)
	column.add_child(title)
	var axe := Button.new()
	axe.text = "Machado de pedra — 2 madeiras + 3 pedras"
	axe.pressed.connect(func(): craft_requested.emit("stone_axe"))
	column.add_child(axe)
	var fire := Button.new()
	fire.text = "Kit de fogueira — 3 madeiras + 2 pedras"
	fire.pressed.connect(func(): craft_requested.emit("campfire_kit"))
	column.add_child(fire)
	var close := Button.new()
	close.text = "FECHAR"
	close.pressed.connect(func(): craft_panel.visible = false)
	column.add_child(close)

func _toggle_inventory() -> void:
	inventory_panel.visible = not inventory_panel.visible
	if inventory_panel.visible:
		craft_panel.visible = false

func _toggle_craft() -> void:
	craft_panel.visible = not craft_panel.visible
	if craft_panel.visible:
		inventory_panel.visible = false

func _refresh_inventory() -> void:
	if is_instance_valid(inventory_label) and is_instance_valid(inventory):
		inventory_label.text = inventory.get_summary()

func _refresh_status() -> void:
	if not is_instance_valid(status_label) or not is_instance_valid(survival):
		return
	status_label.text = "VIDA  %3d\nFOME  %3d\nSEDE  %3d" % [roundi(survival.health), roundi(survival.hunger), roundi(survival.thirst)]
