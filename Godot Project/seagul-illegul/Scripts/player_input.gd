'''
ENI Note: this script should take the input checks from the Seagull.
I assume the logic should be that this checks the key press and
informs the correct Seagull.
This way, the 1P can use both input methods while 2P divides them.
Link to the inspiration:
https://forum.godotengine.org/t/so-im-trying-to-make-a-script-that-controls-two-player-in-local-multiplayer/48286
'''
extends Node2D
@onready var player_1: CharacterBody2D = %Player1
@onready var player_2: CharacterBody2D = %Player2
@onready var player_1_id: Label = %Player1_id
@onready var player_2_id: Label = %Player2_id
#ENI Note: testing how creating own signals could work
const label_texts: Array[String] = ["1P","2P"]
const wait_time: float = 60
var currently_waiting: Array[float] = [60,60]

func get_input_1P():
	'''
	ENi Note: I assume from this link
	https://forum.godotengine.org/t/how-to-put-vector2-into-a-variable/103883
	this is how Vector2 vars are declared
	'''
	var input_map: Vector2 = Vector2(0,0)
	if Input.is_action_pressed("move_right_1") || Input.is_action_pressed("move_right_2"):
		input_map.x = 1
	elif Input.is_action_pressed("move_left_1") || Input.is_action_pressed("move_left_2"):
		input_map.x = -1
	player_1.control_speed(input_map.x)
	if Input.is_action_pressed("move_back_1") || Input.is_action_pressed("move_back_2"):
		input_map.y = -1
	player_1.control_altitude(input_map.y)

func get_input_2P():
	var input_map_1: Vector2 = Vector2(0,0)
	var input_map_2: Vector2 = Vector2(0,0)
	if Input.is_action_pressed("move_right_2"):
			input_map_2.x = 1
	elif Input.is_action_pressed("move_left_2"):
			input_map_2.x = -1
	player_2.control_speed(input_map_2.x)
	if Input.is_action_pressed("move_right_1"):
		input_map_1.x = 1
	elif Input.is_action_pressed("move_left_1"):
			input_map_1.x = -1
	player_1.control_speed(input_map_1.x)
	if Input.is_action_pressed("move_back_2"):
		input_map_2.y = -1
	player_2.control_altitude(input_map_2.y)
	if Input.is_action_pressed("move_back_1"):
		input_map_1.y = -1
	player_1.control_altitude(input_map_1.y)
	

func check_player_tag(two_players: bool = false):
	if player_1_id.text != label_texts[0]:
		currently_waiting[0] -= 1
		if currently_waiting[0] <= 0:
			player_1_id.text = label_texts[0]
			currently_waiting[0] = wait_time
	if two_players && player_2_id.text != label_texts[1]:
		currently_waiting[1] -= 1
		if currently_waiting[1] <= 0:
			player_2_id.text = label_texts[1]
			currently_waiting[1] = wait_time

func _process(_delta: float) -> void:
	if !player_2.visible:
		get_input_1P()
		check_player_tag(false)
	else:
		get_input_2P()
		check_player_tag(true)


func _on_player_1_hunger_decreased(value: int) -> void:
	player_1_id.text = "- " + str(value)


func _on_player_1_hunger_increased(value: int) -> void:
	player_1_id.text = "+ " + str(value)


func _on_player_2_hunger_decreased(value: int) -> void:
	player_2_id.text = "- " + str(value)


func _on_player_2_hunger_increased(value: int) -> void:
	player_2_id.text = "+ " + str(value)
