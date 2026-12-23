extends CharacterBody3D

@export var stats: CharacterStats
@export var camera: Camera3D

func _ready() -> void:
	if stats == null:
		stats = get_node_or_null("CharacterStats")
	if camera == null:
		camera = get_viewport().get_camera_3d()

func _physics_process(delta: float) -> void:
	var input_vec := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input_vec == Vector2.ZERO:
		input_vec = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	var cam_forward := Vector3.FORWARD
	var cam_right := Vector3.RIGHT
	if camera != null:
		cam_forward = -camera.global_transform.basis.z
		cam_right = camera.global_transform.basis.x
		cam_forward.y = 0.0
		cam_right.y = 0.0
		cam_forward = cam_forward.normalized()
		cam_right = cam_right.normalized()

	var move_dir := (cam_forward * -input_vec.y + cam_right * input_vec.x).normalized()
	var speed := stats.get_stat(CharacterStats.StatType.MOVE_SPEED) if stats != null else 6.0

	velocity = move_dir * speed
	move_and_slide()

	if move_dir.length_squared() > 0.001:
		var target_yaw := atan2(move_dir.x, move_dir.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, 14.0 * delta)
