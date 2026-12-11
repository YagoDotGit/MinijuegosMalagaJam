@tool
extends Control
class_name GachasPlayer

@onready var sprite: Sprite2D = $Sprite
@onready var label: Label = $Label

func initialize() -> void:
	self.visible = player_playing
	sprite.modulate = color
	label.text = text

var player_playing: bool = false:
	set(is_playing):
		player_playing = is_playing
		self.visible = is_playing

var score: int = 0

var initial_color: Color
@export var color: Color:
	set(new_color):
		initial_color = new_color
		color = new_color
		if sprite: sprite.modulate = color

@export var text: String = "0":
	set(new_text):
		text = new_text
		if label: label.text = text

func farting() -> void:
	sprite.modulate = Color(
						initial_color.r / 2,
						initial_color.g / 2, 
						initial_color.b / 2)

func no_more_farting() -> void:
	sprite.modulate = initial_color
