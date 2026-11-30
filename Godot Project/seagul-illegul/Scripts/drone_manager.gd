extends Node2D

#Sunny note: create a package of resources (nodes, its child, script)
@export var drone_template: PackedScene 
var more_drones: bool = false

var tick: int = 600 #Sunny note; when tick hits 0, drone is spawned
const default_tick: int = 120 #Sunny note; 60 is ever frames
const tick_when_kid: int = 80 #Sunny note; 60 is ever frames
#const is not able to change


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	tick -= 1 #Sunny note: Every frame, tick is reduced by 1
	if tick <= 0:
		spawn_drone()
		if more_drones:
			tick = tick_when_kid
		else:
			tick = default_tick

func spawn_drone():
	#Sunny note: Build a new copy of a drone
	var d = drone_template.instantiate() 
	'''
	Sunny note: 
		Random the spawn position(x) of manager's new child
		Either x = 0, or x = 320 (Array[0,320])
		By using randi_range(0,1), no decimal numbers
	'''
	var edges: Array[float] = [0,320]
	var index: = randi_range(0,1)
	print(edges)
	print(index)
	d.global_position.x = edges[index]
	if d.global_position.x >= 150:
		d.my_direction *= -1
	#Sunny note: drone manager adds the new drone under itself as a child
	add_child(d)


func _on_kid_manager_kid_spawned(value: bool) -> void:
	more_drones = value
