class_name BallSpawner extends Marker3D

@onready var camera_root: LevelCameraRoot = %CameraRoot
@onready var level: Level = $".."

@export var _ball_packed_scene: PackedScene

func _spawn_new_ball() -> void:
	#temp start
	#remove later
	if level.current_ball:
		level.current_ball.queue_free()
	#temp end
	
	var new_ball := _ball_packed_scene.instantiate() as Ball
	add_child(new_ball)
	new_ball.global_position = self.global_position
	
	camera_root.change_follow_target(new_ball)
	level.current_ball = new_ball

func attempt_to_spawn_new_ball() -> void:
	##This will eventually stop the player from spawning a new ball when one is active
	#if current_ball:
		#return
	_spawn_new_ball()
