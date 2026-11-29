extends Label

func _ready() -> void:
	text = "1 Player mode:\n\n" + str(GameMaster.high_scores[0]) + "\n\n2 Player mode:\n\n" + str(GameMaster.high_scores[1])
