extends Node3D
## Procedural low-poly blockout. All dimensions are metres.
## Street profile B is a provisional 18 m study value, not approved canon.
const STREET_HALF := 9.0
const BLOCK_LENGTH := 210.0
var materials: Dictionary = {}

func build_world() -> void:
	_create_materials()
	_add_box("Ground", Vector3(0, -0.45, 0), Vector3(600, 0.8, 320), materials.ground, true)
	_add_box("MainStreet", Vector3(0, -0.02, 0), Vector3(18, 0.18, BLOCK_LENGTH), materials.road, false)
	_add_box("RoadCenter", Vector3(0, 0.075, 0), Vector3(0.10, 0.025, BLOCK_LENGTH), materials.line, false)
	for side in [-1, 1]:
		_add_box("Sidewalk", Vector3(side * 5.2, 0.08, 0), Vector3(3.4, 0.28, BLOCK_LENGTH), materials.sidewalk, true)
		_add_box("Curb", Vector3(side * 3.55, 0.17, 0), Vector3(0.22, 0.34, BLOCK_LENGTH), materials.concrete, true)
		_add_building_row(side)
	_add_branch_street(-52.0, -1)
	_add_branch_street(48.0, 1)
	_add_vertical_transit()
	_add_habitat_landmarks()
	_add_street_furniture()
	_add_test_sign()

func _create_materials() -> void:
	materials.ground = _mat("#647267")
	materials.road = _mat("#343b3c")
	materials.line = _mat("#a9a58f")
	materials.sidewalk = _mat("#aaa79a")
	materials.concrete = _mat("#777d78")
	materials.facade_a = _mat("#c0ad8e")
	materials.facade_b = _mat("#a8aaa0")
	materials.facade_c = _mat("#b77e60")
	materials.glass = _mat("#577b80", 0.72)
	materials.dark = _mat("#3a4544")
	materials.metal = _mat("#667a78", 0.0, 0.35)
	materials.accent = _mat("#d39b61", 0.0, 0.2)

func _mat(hex: String, alpha := 1.0, roughness := 0.88) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(hex)
	material.roughness = roughness
	if alpha < 1.0:
		material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		material.albedo_color.a = alpha
		material.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	return material

func _add_box(label: String, position: Vector3, size: Vector3, material: Material, collision: bool) -> Node3D:
	var holder: Node3D
	if collision:
		holder = StaticBody3D.new()
		var shape_node := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		shape_node.shape = shape
		holder.add_child(shape_node)
	else:
		holder = Node3D.new()
	holder.name = label
	holder.position = position
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material
	holder.add_child(mesh_instance)
	add_child(holder)
	return holder

func _add_building_row(side: int) -> void:
	var facade_materials = [materials.facade_a, materials.facade_b, materials.facade_c]
	for i in range(9):
		var z := -94.0 + float(i) * 23.5
		var width := 10.0 if i % 3 != 1 else 13.0
		var height := [12.0, 15.0, 18.0, 14.0][i % 4]
		var x := side * (STREET_HALF + width * 0.5 + 2.8)
		_add_building(Vector3(x, 0, z), Vector3(width, height, 16.0 if i % 2 == 0 else 19.0), facade_materials[i % 3], i, side)

func _add_building(origin: Vector3, dimensions: Vector3, facade: Material, seed: int, street_side: int) -> void:
	var root := Node3D.new()
	root.name = "ResidentialBlock_%02d" % seed
	root.position = origin
	add_child(root)
	_add_box_child(root, "FacadeMass", Vector3(0, dimensions.y * 0.5, 0), dimensions, facade, true)
	_add_box_child(root, "RoofParapet", Vector3(0, dimensions.y + 0.28, 0), Vector3(dimensions.x + 0.35, 0.55, dimensions.z + 0.35), materials.concrete, false)
	var facade_x := -street_side * (dimensions.x * 0.5 + 0.105)
	_add_box_child(root, "GroundPlinth", Vector3(facade_x, 0.65, 0), Vector3(0.18, 1.3, dimensions.z), materials.dark, false)
	var floors := int(floor(dimensions.y / 3.0))
	for floor_index in range(floors):
		var y := 1.8 + float(floor_index) * 3.0
		for column in range(3):
			var z := -dimensions.z * 0.32 + float(column) * dimensions.z * 0.32
			_add_box_child(root, "Window", Vector3(facade_x, y, z), Vector3(0.12, 1.65, 1.55), materials.glass, false)
			_add_box_child(root, "WindowFrame", Vector3(facade_x - street_side * 0.08, y + 0.86, z), Vector3(0.16, 0.12, 1.72), materials.concrete, false)
		if floor_index > 0 and seed % 2 == 0:
			_add_box_child(root, "BalconySlab", Vector3(facade_x - street_side * 0.8, y - 0.8, 0), Vector3(1.35, 0.16, dimensions.z * 0.72), materials.concrete, false)
			_add_box_child(root, "BalconyRail", Vector3(facade_x - street_side * 1.42, y - 0.2, 0), Vector3(0.08, 0.8, dimensions.z * 0.72), materials.metal, false)
	_add_box_child(root, "Entrance", Vector3(facade_x, 1.15, 0), Vector3(0.14, 2.3, 1.35), materials.accent, false)
	_add_box_child(root, "EntranceCanopy", Vector3(facade_x - street_side * 0.8, 2.45, 0), Vector3(1.4, 0.18, 2.7), materials.dark, false)

func _add_box_child(parent: Node3D, label: String, position: Vector3, size: Vector3, material: Material, collision: bool) -> void:
	var holder: Node3D
	if collision:
		holder = StaticBody3D.new()
		var shape_node := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		shape_node.shape = shape
		holder.add_child(shape_node)
	else:
		holder = Node3D.new()
	holder.name = label
	holder.position = position
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material
	holder.add_child(mesh_instance)
	parent.add_child(holder)

func _add_branch_street(z_position: float, side: int) -> void:
	_add_box("SecondaryStreet", Vector3(side * 27.0, 0.0, z_position), Vector3(54.0, 0.16, 7.0), materials.road, false)
	_add_box("BranchWalk", Vector3(side * 27.0, 0.1, z_position + 4.3), Vector3(54.0, 0.25, 2.6), materials.sidewalk, true)

func _add_vertical_transit() -> void:
	for lane_y in [18.0, 22.0]:
		_add_box("AirLaneGuide", Vector3(0, lane_y, 0), Vector3(0.12, 0.12, BLOCK_LENGTH), materials.accent, false)
	for side in [-1, 1]:
		_add_box("AirLaneEdge", Vector3(side * 3.0, 20.0, 0), Vector3(0.08, 0.08, BLOCK_LENGTH), materials.metal, false)

func _add_habitat_landmarks() -> void:
	# Distant ribs are environmental cues only; they do not define final habitat geometry.
	for z in [-115.0, 115.0]:
		var rib := _add_box("HabitatRib", Vector3(0, 48, z), Vector3(170, 1.6, 2.2), materials.dark, false)
		rib.rotation.z = deg_to_rad(24.0)

func _add_street_furniture() -> void:
	for z in range(-90, 100, 30):
		for side in [-1, 1]:
			_add_box("StreetLampPole", Vector3(side * 7.0, 3.1, float(z)), Vector3(0.14, 6.2, 0.14), materials.dark, true)
			_add_box("StreetLampHead", Vector3(side * 7.0, 6.25, float(z) + 0.4), Vector3(0.7, 0.18, 1.0), materials.accent, false)

func _add_test_sign() -> void:
	var sign_body := _add_box("HabitatNotice", Vector3(4.0, 1.7, 6.0), Vector3(1.4, 2.1, 0.18), materials.accent, true)
	sign_body.set_meta("description", "OZNÁMENÍ SPRÁVY HABITATU\nSektor 14 / Main Street\nAtmosférický tlak: stabilní")
