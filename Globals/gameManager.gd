extends Node

var main_scene: PackedScene = preload("res://Scenes/main.tscn")
var game_scene: PackedScene = preload("res://Scenes/game.tscn")

func goto_main() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_packed(main_scene)

func goto_game() -> void:
	# reset score when starting a new game
	# reset score when starting a new game
	ScoreManager.reset_score()
	get_tree().paused = false
	get_tree().change_scene_to_packed(game_scene)
