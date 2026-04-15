extends Control

@onready var game_over_label: Label = $MarginContainer/GameOverLabel
@onready var press_space_label: Label = $MarginContainer/PressSpaceLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.player_died.connect(show_game_over)

func show_game_over() -> void:
	game_over_label.show()
