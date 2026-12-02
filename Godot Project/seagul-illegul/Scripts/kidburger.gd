extends Node2D

const KID = preload("res://Resources/kid.tres")

'''
ENI Note: 
	Kid is breaking too much. _init() is not working with children.
	https://forum.godotengine.org/t/feature-discussion-why-is-there-onready-but-no-oninit/134759/5
	
'''
@onready var kid: Area2D = %Kid
@onready var burger: Area2D = %Burger


#ENI Note: dynamic variables
var my_speed_x: float = 0.0;
var my_speed_y: float = 0.0;
var my_direction_x: float = -1.0;
var my_direction_y: float = 1.0;

var damaged: bool = false;
var delete_me: bool = false;

func calculate_y_speed():
	var value_1 = kid.my_damage
	#ENI Note: these should assure that higher point/heal value is more difficult.
	var value_2 = KID.heal_values[1] - burger.my_heal
	var value_3 = KID.point_values[1] - burger.my_point 
	var average = float((value_1 + value_2 + value_3) / 3)
	my_speed_y = average / 10

func set_values(grand_parent = Node2D):
	my_speed_x = randf_range(KID.speeds[0], KID.speeds[1])
	global_position.y = randf_range(200,250)
	if global_position.y >= 245:
		my_direction_y *= -1
	kid.my_damage = randi_range(KID.damage[0], KID.damage[1])
	burger.my_heal = randi_range(KID.heal_values[0], KID.heal_values[1])
	burger.my_point = randi_range(KID.point_values[0], KID.point_values[1])
	burger.level_manager = grand_parent
	calculate_y_speed()

func move():
	if damaged:
		global_position.y += my_speed_x
	else:
		global_position.x += my_speed_x * my_direction_x
		global_position.y += my_speed_y * my_direction_y
		
func change_direction_y():
	if global_position.y <= 200:
		global_position.y = 200
		my_direction_y *= -1
	if global_position.y >= 250 && !damaged:
		global_position.y = 250
		my_direction_y *= -1


func prepare_exit():
	if burger.visible:
		burger.set_collision_mask_value(2, false)
		burger.set_collision_mask_value(3, false)
		burger.visible = false
	damaged = true

func check_removal():
	var max_x = get_viewport().get_visible_rect().size.x
	var max_y = get_viewport().get_visible_rect().size.y
	if global_position.x < 0 || global_position.x > max_x || global_position.y > max_y:
		delete_me = true

func _process(_delta: float) -> void:
	move()
	change_direction_y()
	check_removal()
