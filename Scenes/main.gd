extends Control

@onready var high_value_label: Label = $MC/Label4

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	high_value_label.text = "%03d" % [ScoreManager.get_high_score()]


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("power"):
		GameManager.goto_game()
