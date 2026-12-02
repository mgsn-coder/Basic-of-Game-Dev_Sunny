extends Node2D

@export var fish_template: PackedScene
var point_milestones: int = 0

#Sunny note: create a package of resources (nodes, its child, script)
var tick: int = 40 #Sunny note; when tick hits 0, fish is spawned
const default_tick: int = 90 #Sunny note; 60 is ever frames
const tick_milestones: Array[int] = [120, 150, 210]
#const is not able to change

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	tick -= 1 #Sunny note: Every frame, tick is reduced by 1
	if tick <= 0:
		spawn_fish()
		match point_milestones:
			3:
				tick = tick_milestones[2]
			2:
				tick = tick_milestones[1]
			1: 
				tick = tick_milestones[0]
			_:
				tick = default_tick
		if GameMaster.playing_2P_mode:
			tick -= 20

func spawn_fish():
	#Sunny note: Build a new copy of itself and return to root node
	var f = fish_template.instantiate() #create new fish
	#Sunny note: Connecting fish with Level manager after the fish is created
	#Level manager is the parent of fish manager
	f.level_manager = get_parent()
	if point_milestones <= 1:
		f.global_position.x = randf_range(128,192)
		f.my_speed_y = f.FISH.speeds[point_milestones]
		f.my_point = f.FISH.point_values[point_milestones]
		f.my_heal = f.FISH.heal_values[point_milestones]
		f.my_speed_x = point_milestones
	#Sunny note: fish manager adds the new fish under itself as a child
	add_child(f)
	

func _on_level_first_point_milestone() -> void:
	point_milestones += 1

func _on_level_second_point_milestone() -> void:
	point_milestones += 1

func _on_level_final_point_milestone() -> void:
	point_milestones += 1
