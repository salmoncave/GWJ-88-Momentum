class_name Level extends Node3D

@onready var ball_spawner: BallSpawner = %BallSpawner
@onready var level_input_controller: Node3D = %LevelInputController
@onready var tilt_root: TiltRoot = %TiltRoot
@onready var camera_root: LevelCameraRoot = %CameraRoot

var current_ball: Ball
