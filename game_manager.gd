extends Node

var score = 0
var coins = 0
var lives = 3

@onready var hud = get_node("/root/Main/HUD")

func add_score(amount:int):
    score += amount
    
    if hud:
        hud.update_score(score)

func add_coin():
    coins += 1
    add_score(100)
    
    if hud:
        hud.update_coins(coins)

func lose_life():
    lives -= 1
    
    if hud:
        hud.update_lives(lives)
    
    if lives <= 0:
        game_over()
    else:
        respawn_player()

func respawn_player():
    var player = get_node("/root/Main/Level1/Player")
    
    if player:
        player.global_position = Vector2(32,128)
        player.velocity = Vector2.ZERO

func game_over():
    get_tree().reload_current_scene()
