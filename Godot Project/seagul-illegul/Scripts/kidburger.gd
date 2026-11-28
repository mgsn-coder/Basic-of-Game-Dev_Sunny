extends Node2D

const KID = preload("res://Resources/kid.tres")

@onready var kid: Area2D = $Kid
@onready var burger: Area2D = $Burger

#ENI Note: dynamic variables
var my_speed_x: float = 0.0;
var my_speed_y: float = 0.0;
var my_direction_x: float = 1.0;
var my_direction_y: float = 1.0;

var damaged: bool = false;
