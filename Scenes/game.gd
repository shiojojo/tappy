extends Node

@onready var pipes_scene: PackedScene = preload("res://Scenes/pipes.tscn")
var rng := RandomNumberGenerator.new()
@export var spawn_margin_x := 100.0
@export var spawn_interval := 1.5

@onready var upper_spawn: Marker2D = $UpperSpawn
@onready var lower_spawn: Marker2D = $LowerSpawn
@onready var spawn_timer: Timer = $SpawnTimer
@onready var pipes_holder: Node = $PipesHolder
@onready var tappy: Node = $Tappy

func _ready() -> void:
	rng.randomize()
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)

func _on_spawn_timer_timeout() -> void:
	spawn_pipe()

func spawn_pipe() -> void:
	var pipes = pipes_scene.instantiate()
	var rect = get_viewport().get_visible_rect()
	var spawn_x = rect.position.x + rect.size.x + spawn_margin_x
	var min_y := upper_spawn.global_position.y
	var max_y := lower_spawn.global_position.y
	var spawn_y = rng.randf_range(min_y, max_y)
	pipes.position = Vector2(spawn_x, spawn_y)
	pipes_holder.add_child(pipes)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.goto_main()
