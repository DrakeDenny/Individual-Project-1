extends Camera2D

var max_x = 0

func _process(delta):
    if global_position.x > max_x:
        max_x = global_position.x
    
    global_position.x = max_x
