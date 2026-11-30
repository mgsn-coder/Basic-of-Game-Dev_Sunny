extends Node2D

@export var fish_template: PackedScene
var less_fish: bool = false

#Sunny note: create a package of resources (nodes, its child, script)
var tick: int = 30 #Sunny note; when tick hits 0, fish is spawned
const default_tick: int = 120 #Sunny note; 60 is ever frames
const tick_when_kid: int = 210
#const is not able to change


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	tick -= 1 #Sunny note: Every frame, tick is reduced by 1
	if tick <= 0:
		spawn_fish()
		if less_fish:
			tick = tick_when_kid
		else:
			tick = default_tick

func spawn_fish():
	#Sunny note: Build a new copy of itself and return to root node
	var f = fish_template.instantiate() #create new fish
	#Sunny note: Connecting fish with Level manager after the fish is created
	#Level manager is the parent of fish manager
	f.level_manager = get_parent() 
	#Sunny note: fish manager adds the new fish under itself as a child
	add_child(f)



func _on_kid_manager_kid_spawned(value: bool) -> void:
	less_fish = value
