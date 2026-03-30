extends CharacterBody2D

@export var speed = 120
@export var jump_velocity = 400
@export var gravity = 900

@onready var sprite = $Sprite2D

func _physics_process(delta):
    # Horizontal movement
    var dir = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
    velocity.x = dir * speed

    # Flip sprite
    if dir != 0:
        sprite.flip_h = dir < 0

    # Gravity
    if not is_on_floor():
        velocity.y += gravity * delta
    else:
        velocity.y = 0

    # Jump
    if Input.is_action_just_pressed("ui_up") and is_on_floor():
        velocity.y = -jump_velocity

    # Move player
    move_and_slide()
