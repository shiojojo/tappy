extends Node

var main_scene: PackedScene = preload("res://Scenes/main.tscn")
var game_scene: PackedScene = preload("res://Scenes/game.tscn")

var score: int = 0

func goto_main() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_packed(main_scene)

func goto_game() -> void:
	# reset score when starting a new game
	score = 0
	# announce via SignalHub
	SignalHub.announce_score_changed(score)
	get_tree().paused = false
	get_tree().change_scene_to_packed(game_scene)

func add_score(points: int) -> void:
	score += points
	# announce via SignalHub
	SignalHub.announce_score_changed(score)
