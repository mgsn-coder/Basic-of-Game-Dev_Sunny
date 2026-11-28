extends AudioStreamPlayer2D
@onready var menu_move: = $"Menu Move"
@onready var menu_select: = $"Menu Select"
@onready var seagull: = $"Seagull"
@onready var eat: = $"Eat"
@onready var hit: = $"Hit"
@onready var lose: = $"Lose"
@onready var close: = $"Close"

func play_this(sound_name: String = ""):
	if sound_name == "":
		return
	match sound_name:
		"Menu Move":
			menu_move.play()
		"Menu Select":
			menu_select.play()
		"Seagull":
			seagull.play()
		"Eat":
			eat.play()
		"Hit":
			hit.play()
		"Lose":
			lose.play()
		"Close":
			close.play()
