extends CharacterBody2D

const SPEED: float = 100.0
# プロジェクトの 2D デフォルト重力を使用
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
const JUMP_FORCE: float = 300.0
var jump_requested: bool = false
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	# UI によって消費されなかった入力のみ受け取る（UI と競合しない）
	if event.is_action_pressed("power"):
		jump_requested = true

# Physics frame. Use move_and_slide() for collisions.
func _physics_process(delta: float) -> void:
	# 重力を計算して速度に加算
	velocity.y += gravity * delta
	# ジャンプ要求があれば実行（_input でフラグを立てる）
	if jump_requested:
		fly()
	# 右へ一定速度で移動（衝突は move_and_slide が解決）
	# velocity.x = SPEED
	move_and_slide()
	# 接地したら die() を呼び出して物理処理を止める
	if is_on_floor():
		die()


func fly() -> void:
	velocity.y = - JUMP_FORCE
	jump_requested = false
	if animation_player and animation_player.has_animation("trust"):
		animation_player.play("trust")

func die() -> void:
	SignalHub.announce_player_died()
	animated_sprite.stop()
	get_tree().paused = true
