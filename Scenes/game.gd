extends Node

@onready var pipes_scene: PackedScene = preload("res://Scenes/pipes.tscn")
var rng := RandomNumberGenerator.new()
@export var spawn_margin_x := 100.0
@export var vertical_jitter := 300.0

func _ready() -> void:
	rng.randomize()
	spawn_pipe()

func spawn_pipe() -> void:
	var pipes = pipes_scene.instantiate()
	var rect = get_viewport().get_visible_rect()
	var spawn_x = rect.position.x + rect.size.x + spawn_margin_x
	var spawn_y = rect.position.y + rect.size.y * 0.5 + rng.randf_range(-vertical_jitter, vertical_jitter)
	pipes.position = Vector2(spawn_x, spawn_y)
	add_child(pipes)
	var notifier := pipes.get_node("ScreenNotifier") as VisibleOnScreenNotifier2D
	notifier.screen_exited.connect(_on_pipe_screen_exited)

func _on_pipe_screen_exited() -> void:
	spawn_pipe()
