extends Area2D

const DRONE = preload("res://Resources/drone.tres")
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


#ENI Note: dynamic variables
var my_speed: float = 0.0;
var my_direction: float = 1.0;
var my_damage: int = 0;

var damaged: bool = false;
var my_timeout: int = 0; 

#var level_manager: Node2D = null

func _init() -> void:
	my_damage = DRONE.damage
	my_timeout = DRONE.time_out
	my_speed = randf_range(DRONE.speeds[0], DRONE.speeds[1])
	#ENI Note: the spawner should check which edge the drone should appear?
	global_position.y = randf_range(32, 150)

func move():
	global_position.x += my_speed * my_direction

#ENI Note: this is an attempt to make sure player is not damaged multiple times
func temp_out():
	if damaged:
		my_timeout -= 1
		if my_timeout <= 0:
			set_collision_mask_value(2, true)
			set_collision_mask_value(3, true)
			damaged = false
			my_timeout = DRONE.time_out

func _process(_delta: float) -> void:
	move()
	temp_out()

#ENi Note: recycled Sunny's previous code as I forgot how to make signal functions.
func _on_body_entered(body: CharacterBody2D) -> void:
	print("colision Drone detect")
	print(body.name)
	body.decrease_hunger(my_damage)
	'''
	ENI Note:
		Workaround for the error
		E 0:00:09:269   drone.gd:46 @ _on_body_entered(): Can't change this state while flushing queries. Use call_deferred() or set_deferred() to change monitoring state instead.
		  <C++ Error>   Condition "area->get_space() && flushing_queries" is true.
		  <C++ Source>  modules/godot_physics_2d/godot_physics_server_2d.cpp:354 @ area_set_shape_disabled()
		  <Stack Trace> drone.gd:46 @ _on_body_entered()
	'''
	set_collision_mask_value(2, false)
	set_collision_mask_value(3, false)
	damaged = true
	Sfx.play_this("Hit")

#ENI Note: recycled Sunny's enemy script's logic here.
func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	#clean up off-screen objects
	queue_free()
