extends CanvasLayer

@onready var start_button = $Control/StartButton
@onready var quit_button = $Control/QuitButton

func _ready():
    start_button.pressed.connect(_on_start_pressed)
    quit_button.pressed.connect(_on_quit_pressed)

func _on_start_pressed():
    hide()
    get_tree().change_scene_to_file("res://Level1.tscn")

func _on_quit_pressed():
    get_tree().quit()
