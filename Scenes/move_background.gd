extends Sprite2D

func move_background(target: Vector2):
	#print (target[0], " ", target[1])
	position+=target


func _on_car_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	print("hi")
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
					print("Left button was clicked at ", event.position)
			else:
				print("Left button was released")
	pass # Replace with function body.


func _on_car_mouse_entered() -> void:
	print("hi2?")
	pass # Replace with function body.
