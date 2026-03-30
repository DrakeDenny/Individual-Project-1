extends Area2D

@onready var game_manager = get_node("/root/Main/GameManager")

func _ready():
    body_entered.connect(_on_body_entered)

func _on_body_entered(body):

    if body.name == "Player":
        game_manager.add_coin()
        queue_free()
