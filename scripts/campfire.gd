class_name Campfire
extends StaticBody3D

func _ready() -> void:
	add_to_group("campfires")
	collision_layer = 1
	collision_mask = 1

	var base_collision := CollisionShape3D.new()
	base_collision.name = "BaseCollision"
	var base_shape := BoxShape3D.new()
	base_shape.size = Vector3(1.15, 0.28, 0.82)
	base_collision.shape = base_shape
	base_collision.position.y = 0.14
	add_child(base_collision)

	var log_material := StandardMaterial3D.new()
	log_material.albedo_color = Color(0.22, 0.13, 0.08)
	log_material.roughness = 1.0
	for index in range(2):
		var log_mesh := MeshInstance3D.new()
		var cylinder := CylinderMesh.new()
		cylinder.top_radius = 0.12
		cylinder.bottom_radius = 0.12
		cylinder.height = 1.0
		log_mesh.mesh = cylinder
		log_mesh.material_override = log_material
		log_mesh.rotation.z = PI * 0.5
		log_mesh.rotation.y = deg_to_rad(45.0 if index == 0 else -45.0)
		log_mesh.position.y = 0.18 + float(index) * 0.06
		add_child(log_mesh)

	var flame := MeshInstance3D.new()
	flame.name = "Flame"
	var flame_mesh := SphereMesh.new()
	flame_mesh.radius = 0.22
	flame_mesh.height = 0.55
	flame.mesh = flame_mesh
	var flame_material := StandardMaterial3D.new()
	flame_material.albedo_color = Color(1.0, 0.36, 0.08)
	flame_material.emission_enabled = true
	flame_material.emission = Color(1.0, 0.19, 0.025)
	flame_material.emission_energy_multiplier = 2.0
	flame.material_override = flame_material
	flame.position.y = 0.48
	add_child(flame)

	var light := OmniLight3D.new()
	light.name = "FireLight"
	light.light_color = Color(1.0, 0.55, 0.22)
	light.light_energy = 1.15
	light.omni_range = 6.0
	light.position.y = 1.0
	add_child(light)
