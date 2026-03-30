extends Sprite2D

# Optional: connect to the parent CharacterBody2D
@onready var player = get_parent()  # assumes Sprite2D is child of Player

func _process(_delta):
    # Flip sprite based on horizontal velocity
    if player.velocity.x != 0:
        flip_h = player.velocity.x < 0
