extends RemoteTransform2D

@export var speed = 70 # Movement speed, adjustable in the Inspector
const start_moving = 0.8 # Movement speed, adjustable in the Inspector

@onready var background = $"../../background"

func _physics_process(delta):
	var velocity
	# Get the target position (mouse position)
	var mouse_position = get_global_mouse_position()
	var window_size = get_viewport().size/2#DisplayServer.window_get_size()
	var direction_tmp = (global_position - mouse_position)
	var direction: Vector2
	#print ("Window ", window_size[0], " ", window_size[1])
	direction[0] = direction_tmp[0]/window_size[0]
	direction[1] = direction_tmp[1]/window_size[1]
	#print ("delta ", delta)
	#print (direction[0], " ", direction[1])
	if direction[0]>=start_moving or direction[0]<=-start_moving or direction[1]>=start_moving or direction[1]<=-start_moving:
		background.move_background(direction* speed*delta)
	# Calculate velocity
	#velocity = direction * speed
	# Move the player
	#position+=velocity
	#move_and_slide()
