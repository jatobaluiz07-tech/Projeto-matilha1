class_name WorldGenerator
extends Node3D

const RESOURCE_SCRIPT = preload("res://scripts/resource_node.gd")

var _green := Color(0.18, 0.34, 0.20)

func build() -> void:
	_create_environment()
	_create_ground()
	_create_trees()
	_create_rocks()
	_create_resource_patches()
	_create_pond()

func _create_environment() -> void:
	var environment_node := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.48, 0.70, 0.82)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.72, 0.78, 0.82)
	environment.ambient_light_energy = 0.65
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	environment_node.environment = environment
	add_child(environment_node)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52.0, -28.0, 0.0)
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	add_child(sun)

func _create_ground() -> void:
	var ground := StaticBody3D.new()
	ground.name = "Ground"
	var mesh_instance := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = Vector3(100.0, 1.0, 100.0)
	mesh_instance.mesh = box
	var material := StandardMaterial3D.new()
	material.albedo_color = _green
	material.roughness = 1.0
	mesh_instance.material_override = material
	mesh_instance.position.y = -0.5
	ground.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = box.size
	collision.shape = shape
	collision.position.y = -0.5
	ground.add_child(collision)
	add_child(ground)

func _create_tree(at: Vector3, scale_value: float = 1.0) -> void:
	var tree := StaticBody3D.new()
	tree.position = at
	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.18 * scale_value
	trunk_mesh.bottom_radius = 0.26 * scale_value
	trunk_mesh.height = 2.0 * scale_value
	trunk.mesh = trunk_mesh
	var bark := StandardMaterial3D.new()
	bark.albedo_color = Color(0.30, 0.19, 0.11)
	trunk.material_override = bark
	trunk.position.y = scale_value
	tree.add_child(trunk)

	var leaves := MeshInstance3D.new()
	var crown := SphereMesh.new()
	crown.radius = 1.05 * scale_value
	crown.height = 2.0 * scale_value
	leaves.mesh = crown
	var foliage := StandardMaterial3D.new()
	foliage.albedo_color = Color(0.12, 0.28, 0.14)
	leaves.material_override = foliage
	leaves.position.y = 2.25 * scale_value
	tree.add_child(leaves)

	var collision := CollisionShape3D.new()
	var shape := CylinderShape3D.new()
	shape.radius = 0.32 * scale_value
	shape.height = 2.0 * scale_value
	collision.shape = shape
	collision.position.y = scale_value
	tree.add_child(collision)
	add_child(tree)

func _create_trees() -> void:
	var positions := [
		Vector3(-10, 0, -8), Vector3(-14, 0, 1), Vector3(-8, 0, 12),
		Vector3(10, 0, -12), Vector3(15, 0, -3), Vector3(12, 0, 11),
		Vector3(-20, 0, -18), Vector3(21, 0, 18), Vector3(0, 0, -22)
	]
	for i in range(positions.size()):
		_create_tree(positions[i], 0.85 + float(i % 3) * 0.12)

func _create_rocks() -> void:
	var positions := [Vector3(-6, 0, -4), Vector3(7, 0, 5), Vector3(-17, 0, 8), Vector3(18, 0, -17)]
	for at in positions:
		var rock := StaticBody3D.new()
		rock.position = at
		var mesh := MeshInstance3D.new()
		var sphere := SphereMesh.new()
		sphere.radius = 0.8
		sphere.height = 1.25
		mesh.mesh = sphere
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(0.38, 0.40, 0.40)
		mesh.material_override = mat
		mesh.position.y = 0.55
		rock.add_child(mesh)
		var collider := CollisionShape3D.new()
		var shape := SphereShape3D.new()
		shape.radius = 0.72
		collider.shape = shape
		collider.position.y = 0.55
		rock.add_child(collider)
		add_child(rock)

func _create_resource(item_id: String, at: Vector3, amount: int, color: Color, shape_kind: String = "sphere") -> void:
	var node: ResourceNode = RESOURCE_SCRIPT.new()
	node.item_id = item_id
	node.amount = amount
	node.position = at
	var mesh_instance := MeshInstance3D.new()
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.78
	if shape_kind == "box":
		var box := BoxMesh.new()
		box.size = Vector3(0.55, 0.42, 0.55)
		mesh_instance.mesh = box
	else:
		var sphere := SphereMesh.new()
		sphere.radius = 0.32
		sphere.height = 0.62
		mesh_instance.mesh = sphere
	mesh_instance.material_override = material
	mesh_instance.position.y = 0.36
	node.add_child(mesh_instance)
	add_child(node)

func _create_resource_patches() -> void:
	_create_resource("wood", Vector3(-1.5, 0, 8.5), 1, Color(0.45, 0.26, 0.13), "box")
	_create_resource("wood", Vector3(-11, 0, 8), 1, Color(0.45, 0.26, 0.13), "box")
	_create_resource("wood", Vector3(-5, 0, 2), 1, Color(0.45, 0.26, 0.13), "box")
	_create_resource("wood", Vector3(4, 0, -4), 1, Color(0.45, 0.26, 0.13), "box")
	_create_resource("wood", Vector3(9, 0, 8), 1, Color(0.45, 0.26, 0.13), "box")
	_create_resource("stone", Vector3(2.5, 0, 8.5), 1, Color(0.48, 0.51, 0.53))
	_create_resource("stone", Vector3(14, 0, 7), 1, Color(0.48, 0.51, 0.53))
	_create_resource("stone", Vector3(-4, 0, -8), 1, Color(0.48, 0.51, 0.53))
	_create_resource("stone", Vector3(5, 0, 9), 1, Color(0.48, 0.51, 0.53))
	_create_resource("stone", Vector3(-18, 0, 5), 1, Color(0.48, 0.51, 0.53))
	_create_resource("berries", Vector3(-2, 0, 7), 2, Color(0.72, 0.14, 0.20))
	_create_resource("berries", Vector3(13, 0, -5), 2, Color(0.72, 0.14, 0.20))
	_create_resource("water", Vector3(6, 0, -14), 1, Color(0.16, 0.55, 0.90))
	_create_resource("water", Vector3(8, 0, -13), 1, Color(0.16, 0.55, 0.90))

func _create_pond() -> void:
	var pond := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(7.0, 5.0)
	pond.mesh = plane
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.12, 0.38, 0.55, 0.82)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.roughness = 0.24
	pond.material_override = mat
	pond.position = Vector3(7.0, 0.035, -13.5)
	add_child(pond)
