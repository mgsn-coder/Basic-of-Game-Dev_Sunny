extends Button

func _on_pressed() -> void:
	Sfx.play_this("Menu Select")
	get_tree().quit()
