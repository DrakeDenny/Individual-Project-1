extends CanvasLayer

@onready var score_label = $Control/Score
@onready var coin_label = $Control/Coin
@onready var lives_label = $Control/Lives

var score = 0
var coins = 0
var lives = 3

func update_hud():
    score_label.text = "SCORE: " + str(score)
    coin_label.text = "COINS: " + str(coins)
    lives_label.text = "LIVES: " + str(lives)
