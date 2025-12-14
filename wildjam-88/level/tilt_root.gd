class_name TiltRoot extends Node3D

@export var _input_tilt_speed: float = 30.0
@export var _reset_tilt_speed: float = 15.0

var _min_tilt: float = -45.0
var _max_tilt: float = 45.0

var is_tilting: bool = false

@onready var level: Level = $".."
@onready var pos_root: Node3D = %PosRoot


func tilt_level(delta: float, input_tilt_vector: Vector2) -> void:
	var tilt_vector := Vector3(input_tilt_vector.y, 0.0, -input_tilt_vector.x)
	
	var tilt_degrees := self.rotation_degrees + (tilt_vector * _input_tilt_speed * delta)
	
	tilt_degrees = tilt_degrees.clampf(_min_tilt, _max_tilt)
	
	#print('tilt vector:', input_tilt_vector)
	if level.current_ball:
		position = Vector3(-level.current_ball.global_position.x, 0.0, -level.current_ball.global_position.z)
		pos_root.position = Vector3(level.current_ball.global_position.x, 0.0, level.current_ball.global_position.z)
		
		#look_at(level.current_ball.global_transform.origin)
		
	#self.rotate_object_local()
	self.rotation_degrees = tilt_degrees
	#print('rotation:',self.rotation_degrees)

func tilt_towards_zero(delta: float) -> void:
	rotation_degrees = lerp(rotation_degrees, Vector3.ZERO, delta * _reset_tilt_speed)
