extends Control

@onready var game_over_label: Label = $MarginContainer/GameOverLabel
@onready var press_space_label: Label = $MarginContainer/PressSpaceLabel
@onready var sound: AudioStreamPlayer = $Sound
@onready var game_over_timer: Timer = $GameOverTimer
@onready var score_label: Label = $MarginContainer/ScoreLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.player_died.connect(show_game_over)
	press_space_label.hide()

	# initialize score label and listen for score changes
	SignalHub.score_changed.connect(_on_score_changed)
	_on_score_changed(ScoreManager.get_score())

func show_game_over() -> void:
	ScoreManager.update_high_score_if_needed()
	game_over_label.show()
	sound.play()

	press_space_label.hide()
	game_over_timer.start()
	await game_over_timer.timeout
	game_over_label.hide()
	press_space_label.show()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.goto_main()
	if event.is_action_pressed("power") and press_space_label.visible:
		GameManager.goto_main()

func _on_score_changed(new_score: int) -> void:
	score_label.text = "%03d" % [new_score]
