extends Area2D

var my_damage: int = 0

@onready var my_parent: Node2D = $".."
@onready var ray_cast_1: RayCast2D = $RayCast2D_1
@onready var ray_cast_2: RayCast2D = $RayCast2D_2


func player_detected():
	set_collision_mask_value(2, false)
	set_collision_mask_value(3, false)
	my_parent.prepare_exit()

func _on_body_entered(body: CharacterBody2D) -> void:
	print("colision Kid detect")
	print(body.name)
	body.decrease_hunger(my_damage)
	Sfx.play_this("Hit")
	player_detected()

func _process(_delta: float) -> void:
	if ray_cast_1.is_colliding() || ray_cast_2.is_colliding():
		print("Kid's Ray Cast detect")
		Sfx.play_this("Lose")
		player_detected()
