extends Area2D

var my_heal: int = 0
var my_point: int = 0
var my_parent: Area2D = null
var level_manager: Node2D = null

func _init() -> void:
	my_parent = get_parent()
	my_heal = my_parent.get_heal_value()
	my_point = my_parent.get_point_value()
	

func _on_body_entered(body: Node2D) -> void:
	print("colision Burger detect")
	print(body.name)
	body.increase_hunger(my_heal)
	level_manager.increase_point(body.name,my_point)
	Sfx.play_this("Eat")
	visible = false
	set_collision_mask_value(2, false)
	set_collision_mask_value(3, false)
	my_parent.prepare_exit()
