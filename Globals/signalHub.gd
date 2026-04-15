extends Node

signal player_died

func announce_player_died() -> void:
	emit_signal("player_died")
