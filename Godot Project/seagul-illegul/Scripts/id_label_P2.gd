extends Label
#ENI Note: testing how creating own signals could work
const label_text: String = "2P"
const wait_time: float = 60
var currently_waiting: float = 60

func _on_player_2_hunger_decreased(value: int) -> void:
	text = "- " + str(value)

func _on_player_2_hunger_increased(value: int) -> void:
	text = "+ " + str(value)

func check_player_tag():
	if text != label_text:
		currently_waiting -= 1
		if currently_waiting <= 0:
			text = label_text
			currently_waiting = wait_time

func _process(_delta: float) -> void:
	check_player_tag()
