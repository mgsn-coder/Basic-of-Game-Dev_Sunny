extends Button

func _on_pressed() -> void:
	Sfx.play_this("Menu Select")
	get_tree().change_scene_to_file("res://Scene/Screens/level_main.tscn")
