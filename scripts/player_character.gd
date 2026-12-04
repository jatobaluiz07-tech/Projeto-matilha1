class_name PlayerCharacter
extends CharacterBody3D

signal landed_hard(impact_speed: float)

@export_category("Movement")
@export var move_speed: float = 5.2
@export var ground_acceleration: float = 24.0
@export var ground_deceleration: float = 30.0
@export var air_acceleration: float = 7.5
@export var jump_strength: float = 6.2
@export var gravity_scale: float = 1.0
@export_range(0.0, 0.3, 0.01) var coyote_time: float = 0.12
@export_range(0.0, 0.3, 0.01) var jump_buffer_time: float = 0.14

@export_category("Camera")
@export var look_sensitivity: float = 0.006
@export var vertical_look_sensitivity: float = 0.004

var mobile_move: Vector2 = Vector2.ZERO
var camera_pivot: Node3D
var camera: Camera3D
var _mouse_look_active := false
var _jump_buffer_timer := 0.0
var _coyote_timer := 0.0

func _ready() -> void:
	motion_mode = CharacterBody3D.MOTION_MODE_GROUNDED
	floor_snap_length = 0.28
	floor_max_angle = deg_to_rad(48.0)
	safe_margin = 0.03
	max_slides = 6
	collision_layer = 1
	collision_mask = 1
	_configure_input()
	_build_character()

func _configure_input() -> void:
	_add_key_action("move_forward", KEY_W)
	_add_key_action("move_back", KEY_S)
	_add_key_action("move_left", KEY_A)
	_add_key_action("move_right", KEY_D)
	_add_key_action("jump", KEY_SPACE)
	_add_key_action("interact", KEY_E)

func _add_key_action(action_name: String, keycode: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	var event := InputEventKey.new()
	event.keycode = keycode
	if not InputMap.action_has_event(action_name, event):
		InputMap.action_add_event(action_name, event)

func _build_character() -> void:
	var collider := CollisionShape3D.new()
	collider.name = "BodyCollision"
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.38
	capsule.height = 1.72
	collider.shape = capsule
	collider.position.y = 0.86
	add_child(collider)

	var body_mesh := MeshInstance3D.new()
	body_mesh.name = "PlaceholderBody"
	var capsule_mesh := CapsuleMesh.new()
	capsule_mesh.radius = 0.36
	capsule_mesh.height = 1.68
	body_mesh.mesh = capsule_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.78, 0.62, 0.40)
	material.roughness = 0.92
	body_mesh.material_override = material
	body_mesh.position.y = 0.86
	add_child(body_mesh)

	# Câmera direta: evita que o SpringArm encurte a distância até quase zero
	# por colisões inesperadas durante a inicialização em dispositivos móveis.
	camera_pivot = Node3D.new()
	camera_pivot.name = "CameraPivot"
	camera_pivot.position = Vector3(0.0, 1.42, 0.0)
	camera_pivot.rotation.x = deg_to_rad(-16.0)
	add_child(camera_pivot)

	camera = Camera3D.new()
	camera.name = "PlayerCamera"
	camera.position = Vector3(0.0, 0.0, 5.2)
	camera.fov = 72.0
	camera.near = 0.05
	camera.far = 500.0
	camera_pivot.add_child(camera)
	# A câmera só é definida como ativa depois de entrar na árvore da cena.
	camera.make_current()
	print("[MATILHA] PlayerCamera criada. Atual: ", camera.is_current())

func set_mobile_move(value: Vector2) -> void:
	mobile_move = value.limit_length(1.0)

func request_jump() -> void:
	_jump_buffer_timer = jump_buffer_time

func _physics_process(delta: float) -> void:
	var was_on_floor := is_on_floor()
	if was_on_floor:
		_coyote_timer = coyote_time
	else:
		_coyote_timer = maxf(0.0, _coyote_timer - delta)

	if Input.is_action_just_pressed("jump"):
		_jump_buffer_timer = jump_buffer_time
	else:
		_jump_buffer_timer = maxf(0.0, _jump_buffer_timer - delta)

	var input_vector := mobile_move
	var keyboard_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if keyboard_vector.length_squared() > input_vector.length_squared():
		input_vector = keyboard_vector

	var forward := -camera_pivot.global_basis.z
	forward.y = 0.0
	forward = forward.normalized()
	var right := camera_pivot.global_basis.x
	right.y = 0.0
	right = right.normalized()
	var direction := (right * input_vector.x - forward * input_vector.y).limit_length(1.0)
	if direction.length_squared() > 0.001:
		var target_yaw := atan2(-direction.x, -direction.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, minf(1.0, delta * 10.0))
	var target_velocity := direction * move_speed
	var acceleration := ground_acceleration if was_on_floor else air_acceleration
	if direction.length_squared() < 0.001 and was_on_floor:
		acceleration = ground_deceleration
	velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)

	if not was_on_floor:
		var gravity := float(ProjectSettings.get_setting("physics/3d/default_gravity")) * gravity_scale
		velocity.y -= gravity * delta
	elif velocity.y < 0.0:
		velocity.y = 0.0

	if _jump_buffer_timer > 0.0 and _coyote_timer > 0.0:
		velocity.y = jump_strength
		_jump_buffer_timer = 0.0
		_coyote_timer = 0.0

	var impact_velocity := velocity.y
	move_and_slide()
	if not was_on_floor and is_on_floor() and impact_velocity < -8.0:
		landed_hard.emit(-impact_velocity)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		var viewport_width := get_viewport_rect().size.x
		if event.position.x > viewport_width * 0.38:
			_apply_look(event.relative)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		_mouse_look_active = event.pressed
	elif event is InputEventMouseMotion and _mouse_look_active:
		_apply_look(event.relative)

func _apply_look(relative: Vector2) -> void:
	camera_pivot.rotation.y -= relative.x * look_sensitivity
	camera_pivot.rotation.x = clampf(
		camera_pivot.rotation.x - relative.y * vertical_look_sensitivity,
		deg_to_rad(-50.0),
		deg_to_rad(18.0)
	)
