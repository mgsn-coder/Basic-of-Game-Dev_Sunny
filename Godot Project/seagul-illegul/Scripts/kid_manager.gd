extends Node2D

#Sunny note: create a package of resources (nodes, its child, script)
@export var kid_template: PackedScene 
var point_milestones: int = 0

var tick: int = 60 #Sunny note; when tick hits 0, drone is spawned
'''
ENi Note:
I know that I could have made default_ticks as array in Drone and Fish managers as well.
I want to have a bit different logic in those, in case Sunny wants to learn 
how the match/switch cases work.
I hope it is easier to follow when naming matches the values/elements.
'''
const default_ticks: Array[int] = [135, 180]
#const is not able to change
var start_spawning: bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	if start_spawning:
			tick -= 1 #Sunny note: Every frame, tick is reduced by 1
			if tick <= 0:
				spawn_kid()
				tick = default_ticks[point_milestones]

func _physics_process(_delta: float) -> void:
	for n in get_children():
		if n.delete_me:
			remove_child(n)
			n.queue_free()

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
	

func _on_level_second_point_milestone() -> void:
	start_spawning = true

func _on_level_final_point_milestone() -> void:
	point_milestones += 1
