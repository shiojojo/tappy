extends Control

@onready var game_over_label: Label = $MarginContainer/GameOverLabel
@onready var press_space_label: Label = $MarginContainer/PressSpaceLabel
@onready var sound: AudioStreamPlayer = $Sound
@onready var game_over_timer: Timer = $GameOverTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.player_died.connect(show_game_over)
	press_space_label.hide()

func show_game_over() -> void:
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
