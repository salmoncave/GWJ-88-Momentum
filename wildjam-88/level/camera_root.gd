class_name LevelCameraRoot extends Node3D

@export var is_active:bool = true 
@export var camera: Camera3D
@export var follow_target: Node3D

var _camera_follow_offset := Vector3(0.0, 2.0, 0.0)

func _physics_process(_delta: float) -> void:
	if is_active:
		global_position = follow_target.global_position + _camera_follow_offset
		camera.look_at(follow_target.global_position)
		if Input.is_action_pressed("ui_cancel"):
			self.rotation_degrees.y += 1.0

func change_follow_target(new_follow_target: Node3D) -> void:
	follow_target = new_follow_target
