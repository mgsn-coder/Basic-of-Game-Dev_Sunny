extends Node2D

#Sunny note: create a package of resources (nodes, its child, script)
@export var drone_template: PackedScene 
var point_milestones: int = 0
var start_spawning: bool = false
var first_spawn_done: bool = false

var tick: int = 40 #Sunny note; when tick hits 0, drone is spawned
const default_tick: int = 135 #Sunny note; 60 is ever frames
const tick_milestones: Array[int] = [90, 75]
var next_in_top: int = 0;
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

func _physics_process(_delta: float) -> void:
	#ENI Note: I noticed that Drones are not actually removed in the Remote.
	#Testing this solution: https://www.reddit.com/r/godot/comments/9qmjfj/remove_all_children/
	#TODO: this does not work as intended. Check the comment in Drone script.
	for n in get_children():
		if n.delete_me:
			remove_child(n)
			n.queue_free()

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
	if !first_spawn_done:
		d.global_position.y = 32
		d.my_speed = d.DRONE.speeds[0]
		first_spawn_done = true
	#ENI Note: adding the chaoticness by trying to assure that at least one drone is in Seagull's resting height.
	if point_milestones >= 2:
		if next_in_top >= 2:
			d.global_position.y = 32
			d.my_speed = d.DRONE.speeds[0]
			next_in_top = 0
		else:
			d.global_position.y = randf_range(48,150);
			next_in_top += 1;
	#Sunny note: drone manager adds the new drone under itself as a child
	add_child(d)


func _on_level_first_point_milestone() -> void:
	start_spawning = true

func _on_level_second_point_milestone() -> void:
	point_milestones += 1

func _on_level_final_point_milestone() -> void:
	point_milestones += 1
