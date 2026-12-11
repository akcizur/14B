extends Node3D

const PLAYER_SCENE := preload("res://scenes/player.tscn")
const UI_SCRIPT := preload("res://scripts/ui.gd")

const CONCRETE := Color("#a6aaa0")
const PALE_CONCRETE := Color("#c4c0ad")
const DARK_CONCRETE := Color("#555e59")
const OCHRE := Color("#b47e50")
const GLASS := Color("#526c70")
const ROAD := Color("#343d3b")
const SIDEWALK := Color("#858a80")
const METAL := Color("#6d827e")

var player: CharacterBody3D
var ui
var started := false
var interior_open := false

func _ready() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS
    _build_environment()
    _build_street()
    _build_habitat_skyline()
    _build_buildings()
    _build_reference_interior()
    _build_hovercraft()
    _spawn_player()
    _build_ui()

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("pause") and started:
        _toggle_pause()

func _build_environment() -> void:
    var world_env := WorldEnvironment.new()
    var environment := Environment.new()
    environment.background_mode = Environment.BG_SKY
    var sky := Sky.new()
    var sky_material := ProceduralSkyMaterial.new()
    sky_material.sky_top_color = Color("#566d70")
    sky_material.sky_horizon_color = Color("#c0b9a2")
    sky_material.ground_bottom_color = Color("#333b3a")
    sky_material.ground_horizon_color = Color("#8c9389")
    sky.sky_material = sky_material
    environment.sky = sky
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color("#b9b8a8")
    environment.ambient_light_energy = 0.72
    environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    environment.fog_enabled = true
    environment.fog_light_color = Color("#aeb7ad")
    environment.fog_mode = Environment.FOG_MODE_DEPTH
    environment.fog_depth_begin = 32.0
    environment.fog_depth_end = 190.0
    world_env.environment = environment
    add_child(world_env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -32, 0)
    sun.light_energy = 1.15
    sun.shadow_enabled = true
    add_child(sun)

func _mat(color: Color, roughness := 0.92, metallic := 0.0) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = roughness
    material.metallic = metallic
    return material

func _box(parent: Node3D, name: String, pos: Vector3, size: Vector3, material: Material, collision := false) -> MeshInstance3D:
    var mesh := MeshInstance3D.new()
    mesh.name = name
    var shape := BoxMesh.new()
    shape.size = size
    mesh.mesh = shape
    mesh.material_override = material
    mesh.position = pos
    parent.add_child(mesh)
    if collision:
        var body := StaticBody3D.new()
        body.name = name + "Body"
        body.position = pos
        var collision_shape := CollisionShape3D.new()
        var box_shape := BoxShape3D.new()
        box_shape.size = size
        collision_shape.shape = box_shape
        body.add_child(collision_shape)
        parent.add_child(body)
    return mesh

func _build_street() -> void:
    var ground_mat := _mat(Color("#7c8379"))
    var road_mat := _mat(ROAD)
    var sidewalk_mat := _mat(SIDEWALK)
    var curb_mat := _mat(Color("#c0bba9"))
    _box(self, "Habitat ground", Vector3(0, -0.22, 0), Vector3(70, 0.4, 250), ground_mat, true)
    _box(self, "Main Street asphalt", Vector3(0, -0.015, 0), Vector3(6, 0.12, 210), road_mat, true)
    for side in [-1.0, 1.0]:
        _box(self, "Continuous sidewalk", Vector3(side * 3.8, -0.045, 0), Vector3(1.6, 0.18, 210), sidewalk_mat, true)
        _box(self, "Curb", Vector3(side * 3.02, 0.12, 0), Vector3(0.18, 0.24, 210), curb_mat)
        _box(self, "Entrance apron", Vector3(side * 5.0, 0.015, 0), Vector3(1.7, 0.1, 210), _mat(Color("#999b8c")))
    for z in range(-100, 105, 10):
        _box(self, "Road dash", Vector3(0, 0.052, float(z)), Vector3(0.09, 0.012, 3.2), _mat(Color("#b9b49c")))
    _build_side_street(Vector3(-13, 0, -33.75), 24.0, true)
    _build_side_street(Vector3(13, 0, 47.25), 24.0, false)

func _build_side_street(origin: Vector3, length: float, left_turn: bool) -> void:
    var road := _box(self, "Secondary street", origin, Vector3(length, 0.12, 4.0), _mat(Color("#3c4542")), true)
    road.rotation.y = 0.0
    var axis := -1.0 if left_turn else 1.0
    _box(self, "Branch sidewalk", origin + Vector3(0, -0.02, axis * 2.6), Vector3(length, 0.16, 1.2), _mat(SIDEWALK), true)

func _build_habitat_skyline() -> void:
    # Distant structural ribs imply an enclosed artificial habitat without a visible glass dome.
    var rib_mat := _mat(Color("#6d817b"), 0.78, 0.35)
    for z in [-92.0, -58.0, 58.0, 92.0]:
        var rib := _box(self, "Habitat structural cross-rib", Vector3(0, 34, z), Vector3(0.7, 68, 0.7), rib_mat)
        rib.rotation.z = deg_to_rad(0)
        _box(self, "Habitat cross beam", Vector3(0, 68, z), Vector3(72, 0.7, 0.7), rib_mat)

func _build_buildings() -> void:
    var positions: Array[float] = []
    for i in range(-7, 8):
        positions.append(float(i) * 13.5)
    for side in [-1.0, 1.0]:
        for index in range(positions.size()):
            var z := positions[index]
            var first := side < 0 and index == 7
            _build_house(Vector3(side * 8.7, 0, z), side, first, index)

func _build_house(origin: Vector3, side: float, reference := false, index := 0) -> void:
    var house := Node3D.new()
    house.name = "Reference House" if reference else "Residential Block %02d" % index
    house.position = origin
    add_child(house)
    var width := 9.32
    var depth := 5.17
    var facade_side := -side
    var levels := [0.0, 3.30, 5.77, 8.28, 11.95]
    var facade := _mat(PALE_CONCRETE if index % 3 == 0 else CONCRETE)
    var side_mat := _mat(Color("#9b9e91"))
    var accent := _mat(OCHRE if index % 2 == 0 else Color("#8c6551"))
    var glass := _mat(GLASS, 0.25, 0.18)
    # Separate wall planes leave a real entrance opening; the interior is not trapped inside a solid box.
    _box(house, "Rear structural wall", Vector3(-facade_side * depth * 0.5, 6.7, 0), Vector3(0.18, 13.4, width), facade, true)
    _box(house, "Left structural wall", Vector3(0, 6.7, -width * 0.5), Vector3(depth, 13.4, 0.18), facade, true)
    _box(house, "Right structural wall", Vector3(0, 6.7, width * 0.5), Vector3(depth, 13.4, 0.18), facade, true)
    var front_x := facade_side * depth * 0.5
    var wing_width := (width - 1.35) * 0.5
    for wing_sign in [-1.0, 1.0]:
        _box(house, "Entrance facade wing", Vector3(front_x, 6.7, wing_sign * (0.675 + wing_width * 0.5)), Vector3(0.18, 13.4, wing_width), facade, true)
    _box(house, "Facade above entrance", Vector3(front_x, 12.35, 0), Vector3(0.18, 2.1, 1.35), facade, true)
    _box(house, "Roof slab", Vector3(0, 13.48, 0), Vector3(depth + 0.35, 0.22, width + 0.35), DARK_CONCRETE)
    _box(house, "Ground plinth", Vector3(0, 0.24, 0), Vector3(depth + 0.12, 0.48, width + 0.12), side_mat)
    # Front and rear window rhythm, kept intentionally simple and readable.
    for floor in range(4):
        var y := (levels[floor] + levels[floor + 1]) * 0.5 + 0.15
        for z_offset in [-2.7, 0.0, 2.7]:
            var window := _box(house, "Facade glazing", Vector3(facade_side * (depth * 0.5 + 0.12), y, z_offset), Vector3(0.035, 1.15, 1.45), glass)
            _box(house, "Window sill", Vector3(facade_side * (depth * 0.5 + 0.16), y - 0.62, z_offset), Vector3(0.16, 0.09, 1.62), accent)
        _box(house, "Facade band", Vector3(facade_side * (depth * 0.5 + 0.15), levels[floor + 1] - 0.12, 0), Vector3(0.08, 0.11, width), accent if floor == 0 else side_mat)
    # Entry door faces the street. The first building has a working interaction point.
    var door_z := 0.0
    _box(house, "Entrance recess", Vector3(facade_side * (depth * 0.5 + 0.14), 1.15, door_z), Vector3(0.06, 2.3, 1.25), _mat(Color("#4b5651")))
    _box(house, "Entry door", Vector3(facade_side * (depth * 0.5 + 0.22), 1.08, door_z), Vector3(0.08, 2.08, 0.95), _mat(Color("#765d49")))
    _box(house, "Entrance canopy", Vector3(facade_side * (depth * 0.5 + 0.45), 2.38, door_z), Vector3(0.9, 0.12, 1.8), accent)
    # Balconies on selected floors add vertical rhythm without neon clutter.
    if index % 2 == 0:
        for floor in [1, 2]:
            var y := levels[floor + 1] - 0.8
            _box(house, "Loggia slab", Vector3(facade_side * (depth * 0.5 + 0.45), y, 0), Vector3(1.0, 0.12, 2.5), side_mat)
            _box(house, "Loggia rail", Vector3(facade_side * (depth * 0.5 + 0.9), y + 0.45, 0), Vector3(0.06, 0.8, 2.5), _mat(METAL, 0.55, 0.4))
    if reference:
        var door_body := StaticBody3D.new()
        door_body.name = "Front Door Interaction"
        door_body.position = Vector3(facade_side * (depth * 0.5 + 0.16), 1.1, door_z)
        door_body.add_to_group("interactable")
        door_body.set_script(load("res://scripts/door.gd"))
        var door_shape := CollisionShape3D.new()
        var door_box := BoxShape3D.new()
        door_box.size = Vector3(0.8, 2.2, 1.2)
        door_shape.shape = door_box
        door_body.add_child(door_shape)
        house.add_child(door_body)

func _build_reference_interior() -> void:
    # Small, walkable entry hall aligned with the exterior threshold. Furnishing is deliberately absent.
    var interior := Node3D.new()
    interior.name = "Reference Interior"
    interior.position = Vector3(-8.7, 0, 0)
    add_child(interior)
    var wall := _mat(Color("#b7b2a1"))
    var floor := _mat(Color("#777d74"))
    _box(interior, "Interior floor", Vector3(0, 0.04, 0), Vector3(4.5, 0.12, 4.0), floor, true)
    _box(interior, "Interior back wall", Vector3(-2.2, 1.6, 0), Vector3(0.18, 3.2, 4.0), wall, true)
    _box(interior, "Interior side wall", Vector3(0, 1.6, -1.95), Vector3(4.5, 3.2, 0.12), wall, true)
    _box(interior, "Interior side wall", Vector3(0, 1.6, 1.95), Vector3(4.5, 3.2, 0.12), wall, true)
    _box(interior, "Stair core", Vector3(1.15, 0.75, 0), Vector3(1.1, 1.5, 1.6), _mat(Color("#8f8c7d")), true)

func _build_hovercraft() -> void:
    var craft := Node3D.new()
    craft.name = "Parked Hovercraft"
    craft.position = Vector3(2.3, 0.8, 9.0)
    add_child(craft)
    _box(craft, "Hovercraft body", Vector3(0, 0.55, 0), Vector3(2.5, 0.65, 4.0), _mat(Color("#697d79"), 0.55, 0.25))
    _box(craft, "Cockpit", Vector3(0, 1.02, -0.25), Vector3(1.75, 0.48, 1.8), _mat(Color("#52747a"), 0.22, 0.2))
    for x in [-1.05, 1.05]:
        for z in [-1.35, 1.35]:
            var pod := _box(craft, "Lift pod", Vector3(x, 0.25, z), Vector3(0.42, 0.24, 0.72), _mat(Color("#c48b56"), 0.45, 0.25))
            pod.rotation.y = deg_to_rad(12)

func _spawn_player() -> void:
    player = PLAYER_SCENE.instantiate()
    player.position = Vector3(0, 0.12, 4.0)
    add_child(player)

func _build_ui() -> void:
    ui = CanvasLayer.new()
    ui.process_mode = Node.PROCESS_MODE_ALWAYS
    ui.set_script(UI_SCRIPT)
    add_child(ui)
    ui.start_requested.connect(_start_game)
    ui.resume_requested.connect(_resume_game)
    ui.quit_requested.connect(_quit_game)
    ui.show_main_menu()
    player.call("set_control_enabled", false)

func _start_game() -> void:
    started = true
    ui.hide_main_menu()
    player.call("set_control_enabled", true)

func _resume_game() -> void:
    get_tree().paused = false
    ui.show_pause(false)
    player.set_control_enabled(true)

func _toggle_pause() -> void:
    var paused := not get_tree().paused
    get_tree().paused = paused
    ui.show_pause(paused)
    player.call("set_control_enabled", not paused)

func _quit_game() -> void:
    get_tree().quit()

func show_message(message: String) -> void:
    if ui:
        ui.show_message(message)

func _process(_delta: float) -> void:
    if player and started and not get_tree().paused and ui:
        var p := player.global_position
        ui.call("set_hud_text", "D14  /  X %.1f  Z %.1f" % [p.x, p.z])
