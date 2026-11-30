extends Node2D

signal kid_spawned(value:bool)
var signal_done: bool = false

#Sunny note: create a package of resources (nodes, its child, script)
@export var kid_template: PackedScene 


var tick: int = 1200 #Sunny note; when tick hits 0, drone is spawned
const default_tick: int = 145 #Sunny note; 60 is ever frames
#const is not able to change


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	tick -= 1 #Sunny note: Every frame, tick is reduced by 1
	if tick <= 0:
		spawn_kid()
		tick = default_tick
		if !signal_done:
			kid_spawned.emit(true)
			signal_done = true

func spawn_kid():
	#Sunny note: Build a new copy of a drone
	var k = kid_template.instantiate() 
	'''
	Sunny note: 
		Random the spawn position(x) of manager's new child
		Either x = 0, or x = 320 (Array[0,320])
		By using randi_range(0,1), no decimal numbers
	'''
	var edges: Array[float] = [0,320]
	var index: = randi_range(0,1)
	k.global_position.x = edges[index]
	if k.global_position.x <= 150:
		k.my_direction_x *= -1
		k.global_scale.x *= -1
	'''
	ENI Note: 
	took me 20 minutes of DuckDuckGo'ing without any solution.
	Then I retried this get_child thing but outside of the _init() function.
	I would really like to know the order of process to understand
	why children information does not work in the kidburger script.
	'''
	k.kid = k.get_child(0)
	k.burger = k.get_child(1)
	k.set_values(get_parent())
	#Sunny note: drone manager adds the new drone under itself as a child
	add_child(k)
	
