@tool
extends Control
class_name GachasPlayer

@onready var sprite: Sprite2D = $Sprite

var score: int = 0

@export var color: Color:
	set(new_color):
			color = new_color
			if sprite: sprite.modulate = color

func _ready() -> void:
	pass
