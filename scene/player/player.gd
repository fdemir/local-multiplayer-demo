extends CharacterBody3D

@export var speed: float = 5.0
@export var jump_velocity: float = 4.5

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority():
		return 

	velocity.y -= ProjectSettings.get_setting("physics/3d/default_gravity") * delta

	# HJUMMPPPP
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	# GET INPUT DIRECTION AND HANDLE MOVEMENT/DECELERATION
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
