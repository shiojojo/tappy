extends Sprite2D

@export var speed := 120.0
@onready var screen_notifier: VisibleOnScreenNotifier2D = $ScreenNotifier
@onready var life_timer: Timer = $LifeTimer

func _ready() -> void:
    screen_notifier.screen_entered.connect(_on_screen_entered)
    screen_notifier.screen_exited.connect(_on_screen_exited)
    life_timer.timeout.connect(_on_lifetime_timeout)

func _physics_process(delta: float) -> void:
    position.x -= speed * delta

func _on_screen_exited() -> void:
    print("[pipes] screen_exited at global_position=", global_position)
    queue_free()

func _on_screen_entered() -> void:
    print("[pipes] screen_entered at global_position=", global_position)

func _on_lifetime_timeout() -> void:
    print("[pipes] lifetime_timeout at global_position=", global_position)
    queue_free()
