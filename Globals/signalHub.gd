extends Node

signal player_died
signal score_changed(new_score: int)

func announce_player_died() -> void:
	emit_signal("player_died")

func announce_score_changed(new_score: int) -> void:
	emit_signal("score_changed", new_score)
