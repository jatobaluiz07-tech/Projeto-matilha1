extends Area3D

## Água leve para o protótipo Android.
## A superfície usa shader; a área detecta o jogador e ativa a natação simplificada.

@export var water_size: Vector2 = Vector2(7.0, 5.0)
@export var surface_alpha: float = 0.82

func _ready() -> void:
	name = "PondWater"
	collision_layer = 0
	collision_mask = 1
	monitoring = true
	monitorable = false
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	_create_surface()
	_create_water_volume()

func _create_surface() -> void:
	var surface := MeshInstance3D.new()
	surface.name = "AnimatedWaterSurface"
	var plane := PlaneMesh.new()
	plane.size = water_size
	# Mais subdivisões deixam o shader deformar a superfície sem usar muitos polígonos.
	plane.subdivide_width = 24
	plane.subdivide_depth = 18
	surface.mesh = plane

	var shader := load("res://shaders/water_surface.gdshader") as Shader
	var material := ShaderMaterial.new()
	material.shader = shader
	material.set_shader_parameter("water_tint", Color(0.10, 0.43, 0.57, surface_alpha))
	material.set_shader_parameter("wave_height", 0.045)
	material.set_shader_parameter("wave_speed", 0.85)
	surface.material_override = material
	surface.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(surface)

func _create_water_volume() -> void:
	var volume := CollisionShape3D.new()
	volume.name = "WaterDetectionVolume"
	var box := BoxShape3D.new()
	box.size = Vector3(water_size.x, 2.7, water_size.y)
	volume.shape = box
	# A parte superior fica acima da superfície para detectar o corpo do jogador.
	volume.position = Vector3(0.0, -0.35, 0.0)
	add_child(volume)

func _on_body_entered(body: Node3D) -> void:
	if body.has_method("set_in_water"):
		body.call("set_in_water", true, global_position.y)

func _on_body_exited(body: Node3D) -> void:
	if body.has_method("set_in_water"):
		body.call("set_in_water", false, global_position.y)
