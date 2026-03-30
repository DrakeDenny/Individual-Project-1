extends Camera2D

@export var look_ahead: float = 100
@export var smoothing_speed: float = 5.0

var max_x: float = 0

@onready var player: Node2D = get_parent()  # assumes Camera2D is child of Player

func _process(delta: float) -> void:
    if not player:
        return

    # target x position (player + look ahead)
    var target_x = player.global_position.x + look_ahead

    # never move camera back, only forward
    if target_x > max_x:
        max_x = target_x

    # smoothly move camera to new position
    global_position.x = lerp(global_position.x, max_x, smoothing_speed * delta)

    # optionally keep camera y fixed
    # global_position.y = some_fixed_value or player.global_position.y
