extends Node3D
const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const WORLD_SCRIPT = preload("res://scripts/world_builder.gd")
const HUD_SCRIPT = preload("res://scripts/hud.gd")
var player: CharacterBody3D
var hud: CanvasLayer
var paused := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build_environment()
	var world := Node3D.new()
	world.name = "World"
	add_child(world)
	var builder = WORLD_SCRIPT.new()
	world.add_child(builder)
	builder.build_world()
	player = PLAYER_SCENE.instantiate()
	player.position = Vector3(0, 0.2, 8.0)
	add_child(player)
	hud = HUD_SCRIPT.new()
	add_child(hud)
	player.interaction_message.connect(_on_interaction_message)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		_set_paused(not paused)
		get_viewport().set_input_as_handled()

func _set_paused(value: bool) -> void:
	paused = value
	get_tree().paused = paused
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if paused else Input.MOUSE_MODE_CAPTURED
	hud.set_paused(paused)

func _on_interaction_message(message: String) -> void:
	hud.show_message(message)

func _build_environment() -> void:
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color("#263b4a")
	sky_material.sky_horizon_color = Color("#a6b8b2")
	sky_material.ground_bottom_color = Color("#27353a")
	sky_material.ground_horizon_color = Color("#87958e")
	sky.sky_material = sky_material
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("#b7c4bd")
	environment.ambient_light_energy = 0.72
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	var env_node := WorldEnvironment.new()
	env_node.environment = environment
	add_child(env_node)
	var sun := DirectionalLight3D.new()
	sun.name = "HabitatSun"
	sun.rotation_degrees = Vector3(-42, -28, 0)
	sun.light_color = Color("#ffe0b0")
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	add_child(sun)
