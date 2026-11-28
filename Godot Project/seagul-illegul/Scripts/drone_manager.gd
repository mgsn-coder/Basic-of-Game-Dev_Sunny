extends Node2D

#Sunny note: create a package of resources (nodes, its child, script)
@export var drone_template: PackedScene 


var tick: int = 10 #Sunny note; when tick hits 0, drone is spawned
const default_tick: int = 60 #Sunny note; 60 is ever frames
#const is not able to change


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void: 
	tick -= 1 #Sunny note: Every frame, tick is reduced by 1
	if tick <= 0:
		spawn_drone()
		tick = default_tick

func spawn_drone():
	#Sunny note: Build a new copy of itself and return to root node
	var d = drone_template.instantiate() 
	#Sunny note: Connecting drone with Level manager after the drone is created
	#Level manager is the parent of drone manager
	d.level_manager = get_parent()
	#Sunny note: drone manager adds the new drone under itself as a child
	add_child(d)
	
