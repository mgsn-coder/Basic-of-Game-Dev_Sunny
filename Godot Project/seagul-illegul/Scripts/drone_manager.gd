extends Node2D

#Sunny note: create a package of resources (nodes, its child, script)
@export var drone_template: PackedScene 
var point_milestones: int = 0
var start_spawning: bool = false

var tick: int = 40 #Sunny note; when tick hits 0, drone is spawned
const default_tick: int = 135 #Sunny note; 60 is ever frames
const tick_milestones: Array[int] = [90, 75]
#const is not able to change


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	if start_spawning:
			tick -= 1 #Sunny note: Every frame, tick is reduced by 1
			if tick <= 0:
				spawn_drone()
				match point_milestones:
					2:
						tick = tick_milestones[1]
					1:
						tick = tick_milestones[0]
					_:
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


func _on_level_first_point_milestone() -> void:
	start_spawning = true

func _on_level_second_point_milestone() -> void:
	point_milestones += 1

func _on_level_final_point_milestone() -> void:
	point_milestones += 1
