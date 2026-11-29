extends Button

func _ready() -> void:
	grab_focus()

func _on_pressed() -> void:
	Sfx.play_this("Menu Select")
	get_tree().change_scene_to_file("res://Scene/Screens/main_menu.tscn")
