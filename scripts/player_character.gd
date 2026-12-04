class_name PlayerCharacter
extends CharacterBody3D

signal landed_hard

@export var move_speed: float = 5.2
@export var jump_strength: float = 6.4

var mobile_move: Vector2 = Vector2.ZERO
var jump_queued: bool = false
var camera_pivot: Node3D
var camera: Camera3D
var _mouse_look_active := false

func _ready() -> void:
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
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.42
	capsule.height = 1.7
	collider.shape = capsule
	collider.position.y = 0.86
	add_child(collider)

	var body_mesh := MeshInstance3D.new()
	var capsule_mesh := CapsuleMesh.new()
	capsule_mesh.radius = 0.4
	capsule_mesh.height = 1.65
	body_mesh.mesh = capsule_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.78, 0.62, 0.40)
	body_mesh.material_override = material
	body_mesh.position.y = 0.86
	add_child(body_mesh)

	camera_pivot = Node3D.new()
	camera_pivot.position = Vector3(0, 1.35, 0)
	camera_pivot.rotation.x = deg_to_rad(-12.0)
	add_child(camera_pivot)
	var spring := SpringArm3D.new()
	spring.spring_length = 5.2
	spring.margin = 0.25
	spring.add_excluded_object(get_rid())
	camera_pivot.add_child(spring)
	camera = Camera3D.new()
	camera.current = true
	spring.add_child(camera)

func set_mobile_move(value: Vector2) -> void:
	mobile_move = value.limit_length(1.0)

func request_jump() -> void:
	jump_queued = true

func _physics_process(delta: float) -> void:
	var input_vector := mobile_move
	var keyboard_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if keyboard_vector.length() > input_vector.length():
		input_vector = keyboard_vector

	var forward := -camera_pivot.global_basis.z
	forward.y = 0.0
	forward = forward.normalized()
	var right := camera_pivot.global_basis.x
	right.y = 0.0
	right = right.normalized()
	var direction := (right * input_vector.x - forward * input_vector.y).normalized()

	if direction.length() > 0.04:
		velocity.x = direction.x * move_speed
		velocity.z = direction.z * move_speed
		rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), delta * 10.0)
	else:
		velocity.x = move_toward(velocity.x, 0.0, move_speed * 5.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, move_speed * 5.0 * delta)

	if not is_on_floor():
		velocity.y -= float(ProjectSettings.get_setting("physics/3d/default_gravity")) * delta
	elif jump_queued or Input.is_action_just_pressed("jump"):
		velocity.y = jump_strength
	jump_queued = false
	move_and_slide()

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
	camera_pivot.rotation.y -= relative.x * 0.006
	camera_pivot.rotation.x = clampf(camera_pivot.rotation.x - relative.y * 0.004, deg_to_rad(-50.0), deg_to_rad(18.0))
