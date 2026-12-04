class_name Campfire
extends Node3D

func _ready() -> void:
	add_to_group("campfires")
	var log_material := StandardMaterial3D.new()
	log_material.albedo_color = Color(0.22, 0.13, 0.08)
	var log_mesh := MeshInstance3D.new()
	var cylinder := CylinderMesh.new()
	cylinder.top_radius = 0.12
	cylinder.bottom_radius = 0.12
	cylinder.height = 1.0
	log_mesh.mesh = cylinder
	log_mesh.material_override = log_material
	log_mesh.rotation.z = PI * 0.5
	log_mesh.position.y = 0.12
	add_child(log_mesh)

	var flame := MeshInstance3D.new()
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
	flame.position.y = 0.42
	add_child(flame)

	var light := OmniLight3D.new()
	light.light_color = Color(1.0, 0.55, 0.22)
	light.light_energy = 1.35
	light.omni_range = 7.0
	light.position.y = 1.0
	add_child(light)
