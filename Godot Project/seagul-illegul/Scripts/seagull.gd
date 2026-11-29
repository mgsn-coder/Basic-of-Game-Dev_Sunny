extends CharacterBody2D

#ENI Note: testing if a resource file can store the const matters.
const SEAGULL = preload("res://Resources/seagull.tres")
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

#ENI Note: dynamic variables
var current_speed_x: float = 0.0;
var current_hunger: int = 0;
var direction: float = -1.0;
var current_speed_y: float = 0.0;

var level_manager: Node2D = null;
var my_parent: Node2D = null;

signal hunger_increased(value: int)
signal hunger_decreased(value: int)

'''
ENI Note: 
Sunny wanted a different colored Seagull for player 2.
However, CanvasItem Modulate in PlayerInput scene changes label colors as well.
Trying to use this as a workaround.
Color related documentation:
https://docs.godotengine.org/en/stable/classes/class_color.html
In a nut shell: 255 = 1.
'''
@export var this_is_player2: bool
@export var player2_color: Array[float] = [0,0,0]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if this_is_player2:
		var translate_red: = player2_color[0] / 255
		var translate_green: = player2_color[1] / 255
		var translate_blue: = player2_color[2] / 255
		animated_sprite_2d.modulate = Color(translate_red,translate_green,translate_blue)
		direction *= -1
	current_speed_x = (SEAGULL.speeds[0] + SEAGULL.speeds[1]) / 2;
	global_position.y = SEAGULL.height * 2.5
	#ENI Note: using temp_calc to please Godot's "decimal reduction" warning with floating ints
	var temp_calc = (float(SEAGULL.hungers[0]) + float(SEAGULL.hungers[1])) / 2; # ENi Note: tested if works with randi() % 10 + 1
	current_hunger =  int(temp_calc)
	level_manager = get_parent().get_parent()

func control_speed(input_x: float = 0.0):
	var allowed_speed: Array[float] = [0,0] #ENI Note: min, max
	var normal_speed: float = 0 #ENI Note: unpressed speed for player's current state
	if current_hunger >= 8: #ENI Note: Fat Seagull
		allowed_speed = [SEAGULL.speeds[0], SEAGULL.speeds[0] + 2] 
		normal_speed = SEAGULL.speeds[0] + 1
		animated_sprite_2d.play("Fat")
	elif current_hunger <= 3: #ENI Note: Slim Seagull
		allowed_speed = [SEAGULL.speeds[1] - 2, SEAGULL.speeds[1]] 
		normal_speed = SEAGULL.speeds[1] - 1
		animated_sprite_2d.play("Slim")
	else: #ENI Note: normal Seagull
		normal_speed = (SEAGULL.speeds[0] + SEAGULL.speeds[1]) / 2
		allowed_speed = [normal_speed - 1, normal_speed + 1]
		animated_sprite_2d.play("Normal")
	if input_x != 0.0: #Sunny note: != = not equal
		var temp_speed = current_speed_x
		if input_x == direction: #ENI Note: player presses the same direction
			temp_speed += SEAGULL.speed_interval
			if temp_speed > allowed_speed[1]:
				temp_speed = allowed_speed[1]
			current_speed_x = temp_speed
		else:  #ENI Note: this should be pressing different direction
			temp_speed -= SEAGULL.speed_interval
			if temp_speed < allowed_speed[0]:
				temp_speed = allowed_speed[0]
			current_speed_x = temp_speed
	else: #ENI Note: this should return the speed back to normal
		var temp_speed = current_speed_x
		if current_speed_x < normal_speed:
			temp_speed += SEAGULL.speed_interval
			if temp_speed > normal_speed:
				temp_speed = normal_speed
			current_speed_x = temp_speed
		if current_speed_x > normal_speed:
			temp_speed -= SEAGULL.speed_interval
			if temp_speed < normal_speed:
				temp_speed = normal_speed
			current_speed_x = temp_speed

func control_altitude(input_y: float = 0.0):
	current_speed_y = 0
	if input_y != 0.0:
		var temp_speed = current_speed_x
		if temp_speed < 0.0:
			temp_speed *= -1
		if global_position.y + temp_speed >= get_viewport().get_visible_rect().size.y:
			temp_speed = get_viewport().get_visible_rect().size.y - global_position.y
		current_speed_y = temp_speed
	elif global_position.y > SEAGULL.height:
		var temp_speed = current_speed_x
		if temp_speed > 0.0:
			temp_speed *= -1
		if global_position.y + temp_speed <= SEAGULL.height:
			temp_speed = (SEAGULL.height) - global_position.y
		current_speed_y = temp_speed

func increase_hunger(heal_value: int = 0):
	var temp_value = heal_value
	if current_hunger + temp_value > SEAGULL.hungers[1]:
		temp_value = SEAGULL.hungers[1] - current_hunger
	current_hunger += temp_value
	if this_is_player2:
		hunger_increased.emit(temp_value)
	else:
		hunger_increased.emit(temp_value)

func decrease_hunger(damage_value: int = 0):
	var temp_value = damage_value
	if current_hunger - temp_value < SEAGULL.hungers[0]:
		temp_value = damage_value - current_hunger
	current_hunger -= temp_value
	if this_is_player2:
		hunger_decreased.emit(temp_value)
	else:
		hunger_decreased.emit(temp_value)
	
func move_seagull():
	global_position.x += current_speed_x * direction
	global_position.y += current_speed_y

func change_direction():
	if global_position.x >= get_viewport().get_visible_rect().size.x:
		global_position.x = get_viewport().get_visible_rect().size.x - 1
		animated_sprite_2d.flip_h = true
		direction *= -1
		var altitude_penalty: int = 1
		if global_position.y > 150:
			altitude_penalty += 1
		decrease_hunger(altitude_penalty)
		#ENI Note: using these to provide a sound feedback to the player that Hunger has reduced.
		if current_hunger <= 3:
			Sfx.play_this("Close")
		else:
			Sfx.play_this("Seagull")
	if global_position.x <= 0: 
		global_position.x = 1
		animated_sprite_2d.flip_h = false
		direction *= -1
		var altitude_penalty: int = 1
		if global_position.y > 150:
			altitude_penalty += 1
		decrease_hunger(altitude_penalty)
		#ENI Note: using these to provide a sound feedback to the player that Hunger has reduced.
		if current_hunger <= 3:
			Sfx.play_this("Close")
		else:
			Sfx.play_this("Seagull")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	move_seagull()
	change_direction()
