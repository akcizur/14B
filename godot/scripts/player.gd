extends CharacterBody3D
signal interaction_message(message: String)
@export var walk_speed := 4.2
@export var run_speed := 6.8
@export var jump_velocity := 4.5
@export var mouse_sensitivity := 0.0018
@export var acceleration := 18.0
@export var gravity := 16.0
@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
var pitch := 0.0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		pitch = clampf(pitch - event.relative.y * mouse_sensitivity, deg_to_rad(-82), deg_to_rad(82))
		head.rotation.x = pitch
	if event.is_action_pressed("interact"):
		_interact()

func _physics_process(delta: float) -> void:
	if get_tree().paused:
		return
	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_vector.x, 0, input_vector.y)).normalized()
	var target_speed := run_speed if Input.is_action_pressed("run") else walk_speed
	var target_velocity := direction * target_speed
	velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)
	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity
	else:
		velocity.y = -0.15
	move_and_slide()

func _interact() -> void:
	var from := camera.global_position
	var to := from + -camera.global_basis.z * 3.2
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		interaction_message.emit("V okolí není nic k prozkoumání.")
		return
	var collider = hit.get("collider")
	if collider and collider.has_meta("description"):
		interaction_message.emit(str(collider.get_meta("description")))
	else:
		interaction_message.emit("Pevná konstrukce habitatového bloku.")
