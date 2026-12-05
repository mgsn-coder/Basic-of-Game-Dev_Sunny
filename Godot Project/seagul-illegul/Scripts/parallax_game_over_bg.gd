extends ParallaxBackground

@export var scroll_speed: float

func _process(delta: float) -> void:
	scroll_offset.y += delta * scroll_speed
	#Sunny note: to prevent breaking the computer with infinite number,
	if scroll_offset.y >= 256:
		scroll_offset.y = 0
	print(scroll_offset)
	
