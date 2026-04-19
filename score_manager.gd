extends Node

const HIGHSCORE_PATH := "user://high_score.tres"

var score: int = 0
var high_score: int = 0

func _ready() -> void:
	load_high_score_resource()

func update_high_score_if_needed() -> void:
	if score > high_score:
		high_score = score
		save_high_score_resource()

func get_high_score() -> int:
	return high_score

func save_high_score_resource() -> void:
	var r := HighScoreResource.new()
	r.high_score = high_score
	var err := ResourceSaver.save(r, HIGHSCORE_PATH)
	if err != OK:
		push_error("Failed to save high score: %s" % [err])


func load_high_score_resource() -> void:
	var r := ResourceLoader.load(HIGHSCORE_PATH)
	if r and r is HighScoreResource:
		high_score = int(r.high_score)

func reset_score() -> void:
	score = 0
	SignalHub.announce_score_changed(score)

func add_score(points: int) -> void:
	score += points
	SignalHub.announce_score_changed(score)

func get_score() -> int:
	return score
