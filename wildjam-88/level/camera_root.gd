class_name LevelCameraRoot extends Node3D

@export var is_active:bool = true 
@export var camera: Camera3D
@export var follow_target: Node3D

@export var _camera_follow_offset := Vector3(0.0, 2.0, 0.0)
@export var _camera_rotate_speed: float = 5.0

func _physics_process(_delta: float) -> void:
	if is_active:
		global_position = follow_target.global_position + _camera_follow_offset
		camera.look_at(follow_target.global_position)

func change_follow_target(new_follow_target: Node3D) -> void:
	follow_target = new_follow_target

func rotate_camera(is_rotate_left: bool, delta: float) -> void:
	var rotate_change := (_camera_rotate_speed * delta)
	
	if not is_rotate_left:
		rotate_change *= -1
	
	var rotate_degrees := self.rotation_degrees.y + rotate_change
	
	rotate_degrees = wrapf(rotate_degrees, 0.0, 360.0)
	
	self.rotation_degrees.y = rotate_degrees
