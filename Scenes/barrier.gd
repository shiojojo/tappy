extends StaticBody2D

@export var top_offset := 10.0
@export var bottom_offset := 10.0

@onready var upper: CollisionShape2D = $Upper
@onready var lower: CollisionShape2D = $Lower

func _ready() -> void:
    _adjust_to_viewport()
    get_viewport().size_changed.connect(_adjust_to_viewport)

func _adjust_to_viewport() -> void:
    var screen_h: float = get_viewport().get_visible_rect().size.y
    if lower and lower.shape:
        lower.shape.distance = - screen_h - bottom_offset
    if upper and upper.shape:
        upper.shape.distance = - top_offset
