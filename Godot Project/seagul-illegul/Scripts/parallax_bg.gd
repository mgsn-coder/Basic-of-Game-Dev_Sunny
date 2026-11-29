extends ParallaxBackground

@export var scroll_speed: float

func _process(delta: float) -> void:
	scroll_offset.x -= delta * scroll_speed
	#Sunny note: to prevent breaking the computer with infinite number,
	if scroll_offset.x >= 320:
		scroll_offset.x = 0
	print(scroll_offset)
	
