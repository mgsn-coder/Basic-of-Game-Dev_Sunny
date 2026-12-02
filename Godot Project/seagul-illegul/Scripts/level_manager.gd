extends Node

@onready var player_input: Node2D = $"PlayerInput"
@onready var level_hud: Control = $"LevelHUD"

var points: Array[int] = [0,0] #ENI Note: player 1, player 2

var player_1: CharacterBody2D = null
var player_2: CharacterBody2D = null

#ENI Note: since I learned how to make own signals, testing if spawning would be attached to the points instead of time
signal first_point_milestone()
signal second_point_milestone()
signal final_point_milestone()
var point_milestones_done: Array[bool] = [false,false,false]

func _ready() -> void:
	player_1 = player_input.get_child(0)
	if GameMaster.playing_2P_mode:
		player_2 = player_input.get_child(1)
	else:
		#Sunny note: Erik told me to move player 2 out of fish's reach with this code
		#player_input.get_child(1).global_position.y = -100
		#player_input.get_child(1).visible = false
		level_hud.get_child(1).visible = false
	Music.change_music()

func make_signal_first():
	first_point_milestone.emit()
	point_milestones_done[0] = true

func make_signal_second():
	second_point_milestone.emit()
	point_milestones_done[1] = true

func make_signal_final():
	final_point_milestone.emit()
	point_milestones_done[2] = true

func increase_point(body_name: String, current_point: int = 0):
	#ENI Note: using match so I can learn Godot's way of switch cases and this could be expanded to 2+ game feature.
	match body_name:
		player_1.name:
			points[0] += current_point
		player_2.name:
			points[1] += current_point
	if !point_milestones_done[0]:
		#ENI Note: In 1P mode, 5 points collected by player
		if !GameMaster.playing_2P_mode && points[0] >= 5:
			make_signal_first()
		#ENI Note: In 2P mode, 5 points collected by players combined
		elif points[0] + points[1] >= 5:
			make_signal_first()
	if !point_milestones_done[1]:
		if !GameMaster.playing_2P_mode && points[0] >= 10:
			make_signal_second()
		elif points[0] + points[1] >= 10:
			make_signal_second()
	if !point_milestones_done[2]:
		if !GameMaster.playing_2P_mode && points[0] >= 15:
			make_signal_final()
		elif points[0] + points[1] >= 15:
			make_signal_final()

func update_points():
	level_hud.update_points(points)

func _process(_delta: float) -> void:
	update_points()
	check_player_hunger()

func check_player_hunger():
	#Sunny note: if the game is in 2P mode
	if GameMaster.playing_2P_mode == true:
		if player_1.current_hunger <= 0:
			print("Player 1 Lose")
			#Sunny note: make 1P + 2P points global variable
			GameMaster.inform_previous_points(points,1)
			Sfx.play_this("Lose")
			GameMaster.load_new_scene("res://Scene/Screens/2p_game_over.tscn")
		if player_2.current_hunger <= 0:
			print("Player 2 Lose")
			GameMaster.inform_previous_points(points,0)
			Sfx.play_this("Lose")
			GameMaster.load_new_scene("res://Scene/Screens/2p_game_over.tscn")
	else:
		if player_1.current_hunger <= 0:
			print("Player Lose")
			#Sunny note: make 1P + 2P points global variable
			GameMaster.inform_previous_points(points)
			Sfx.play_this("Lose")
			GameMaster.load_new_scene("res://Scene/Screens/1p_game_over.tscn")
