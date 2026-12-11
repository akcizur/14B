extends CharacterBody3D

@export var walk_speed := 4.2
@export var run_speed := 6.4
@export var acceleration := 18.0
@export var mouse_sensitivity := 0.0018
@export var gravity := 18.0

@onready var head: Node3D = $Head
@onready var interaction_ray: RayCast3D = $Head/InteractionRay
var look_pitch := 0.0
var input_enabled := false

func _ready() -> void:
    add_to_group("player")
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseMotion and input_enabled and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
        rotate_y(-event.relative.x * mouse_sensitivity)
        look_pitch = clampf(look_pitch - event.relative.y * mouse_sensitivity, deg_to_rad(-82), deg_to_rad(82))
        head.rotation.x = look_pitch
    if event.is_action_pressed("interact") and input_enabled:
        _interact()

func _physics_process(delta: float) -> void:
    if not input_enabled:
        velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)
        velocity.z = move_toward(velocity.z, 0.0, acceleration * delta)
        return
    var axis := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var direction := (global_transform.basis * Vector3(axis.x, 0, axis.y)).normalized()
    var speed := run_speed if Input.is_action_pressed("run") else walk_speed
    velocity.x = move_toward(velocity.x, direction.x * speed, acceleration * delta)
    velocity.z = move_toward(velocity.z, direction.z * speed, acceleration * delta)
    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = -0.2
    move_and_slide()

func _interact() -> void:
    interaction_ray.force_raycast_update()
    if interaction_ray.is_colliding():
        var target := interaction_ray.get_collider()
        if target and target.has_method("interact"):
            target.interact(self)
        elif get_parent().has_method("show_message"):
            get_parent().show_message("Tady není nic k použití.")

func set_control_enabled(enabled: bool) -> void:
    input_enabled = enabled
    if enabled:
        Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
    else:
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
