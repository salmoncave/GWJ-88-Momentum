class_name LevelInputController extends Node3D

@onready var level: Level = $".."

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("spawn_new_ball"):
		level.ball_spawner.attempt_to_spawn_new_ball()
	
	if Input.is_action_pressed("rotate_camera_left"):
		level.camera_root.rotate_camera(false, delta)
	if Input.is_action_pressed("rotate_camera_right"):
		level.camera_root.rotate_camera(true, delta)
	
	var tilt_input_vector := Input.get_vector(
		"tilt_left", "tilt_right", "tilt_up", "tilt_down"
		)
	  
	if tilt_input_vector.length() > 0.1:
		level.tilt_root.tilt_level(delta, tilt_input_vector)
	else:
		level.tilt_root.tilt_towards_zero(delta)
