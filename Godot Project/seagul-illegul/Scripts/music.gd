extends AudioStreamPlayer2D

func change_music():
	var scene_name = get_tree().get_current_scene().get_name()
	var now_playing = get_stream_playback().get_current_clip_index()
	'''
	ENI Note: 
	tutorial on Godot's match cases
	https://godottutorials.com/courses/introduction-to-gdscript/godot-tutorials-gdscript-09/
	'''
	match scene_name:
		"Level":
			if now_playing != 1:
				get_stream_playback().switch_to_clip(1)
		"1P_Game_Over","2P_Game_Over":
			if now_playing != 2:
				get_stream_playback().switch_to_clip(2)
		_:
			if now_playing != 0:
				get_stream_playback().switch_to_clip(0)
