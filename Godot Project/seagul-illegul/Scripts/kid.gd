extends Area2D

var my_damage: int = 0
var my_parent: Area2D = null

@onready var ray_cast_2d: RayCast2D = $RayCast2D


func _init() -> void:
	my_parent = get_parent()
	my_damage = my_parent.get_damage_value()

func player_detected(body: CharacterBody2D):
	print(body.name)
	body.decrease_hunger(my_damage)
	Sfx.play_this("Hit")
	set_collision_mask_value(2, false)
	set_collision_mask_value(3, false)
	my_parent.prepare_exit()

func _on_body_entered(body: CharacterBody2D) -> void:
	print("colision Kid detect")
	player_detected(body)
