class_name TiltRoot extends Node3D

var _min_tilt: float = -45.0
var _max_tilt: float = 45.0

@export var _input_tilt_speed: float = 30.0
@export var _reset_tilt_speed: float = 15.0

var is_tilting: bool = false


func tilt_level(delta: float, input_tilt_vector: Vector2) -> void:
	var tilt_vector := Vector3(input_tilt_vector.y, 0.0, -input_tilt_vector.x)
	
	var tilt_degrees := self.rotation_degrees + (tilt_vector * _input_tilt_speed * delta)
	
	tilt_degrees = tilt_degrees.clampf(_min_tilt, _max_tilt)
	
	print(tilt_degrees)
	
	self.rotation_degrees = tilt_degrees
	

func tilt_towards_zero(delta: float) -> void:
	rotation_degrees = lerp(rotation_degrees, Vector3.ZERO, delta * _reset_tilt_speed)
