extends CharacterBody2D

@export var speed: float = 40        # movement speed
@export var gravity: float = 900     # gravity force

func _physics_process(delta):

    # Gravity
    if not is_on_floor():
        velocity.y += gravity * delta

    # Move horizontally
    velocity.x = speed

    # Flip direction on wall collision
    if is_on_wall():
        speed *= -1

    # Move the Goomba
    move_and_slide()
