extends Sprite2D

@export var speed := 120.0
@onready var screen_notifier: VisibleOnScreenNotifier2D = $ScreenNotifier
@onready var life_timer: Timer = $LifeTimer
@onready var upper_pipe: Area2D = $Upper
@onready var lower_pipe: Area2D = $Lower
@onready var laser: Area2D = $Laser
@onready var score_sound: AudioStreamPlayer = $ScoreSound
const TAPPY_LAYER := 2
@export var _point := 1

func _ready() -> void:
    screen_notifier.screen_entered.connect(_on_screen_entered)
    screen_notifier.screen_exited.connect(_on_screen_exited)
    life_timer.timeout.connect(_on_lifetime_timeout)
    upper_pipe.body_entered.connect(_on_pipe_body_entered)
    lower_pipe.body_entered.connect(_on_pipe_body_entered)
    laser.body_entered.connect(_on_laser_body_entered)

func _physics_process(delta: float) -> void:
    position.x -= speed * delta

func _on_screen_exited() -> void:
    print("[pipes] screen_exited at global_position=", global_position)
    var current_scene := get_tree().current_scene
    if current_scene:
        score_sound.reparent(current_scene)
        score_sound.finished.connect(score_sound.queue_free, CONNECT_ONE_SHOT)
    score_sound.play()
    ScoreManager.add_score(_point)
    queue_free()

func _on_screen_entered() -> void:
    print("[pipes] screen_entered at global_position=", global_position)

func _on_lifetime_timeout() -> void:
    print("[pipes] lifetime_timeout at global_position=", global_position)
    queue_free()

func _on_pipe_body_entered(body: Node) -> void:
    if body is PhysicsBody2D:
        if body.collision_layer & TAPPY_LAYER != 0:
            print("[pipes] hit Tappy at pipes_global=", global_position)
            body.die()

func _on_laser_body_entered(body: Node) -> void:
    if body is PhysicsBody2D:
        if body.collision_layer & TAPPY_LAYER != 0:
            print("[laser] hit Tappy at laser_global=", global_position)
