extends Node2D

@onready var player = $Player
@onready var enemies = $Goomba
@onready var coins = $Coins

func _ready():
    player.global_position = Vector2(32, 128)

func respawn_player():
    player.global_position = Vector2(32, 128)
    player.velocity = Vector2.ZERO

func _process(_delta):
    if coins.get_child_count() == 0:
        level_complete()

func level_complete():
    print("Level Complete!")
