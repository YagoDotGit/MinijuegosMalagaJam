@tool
extends Control
class_name GachasPlayer

@onready var sprite: Sprite2D = $Sprite
@onready var label: Label = $Label
@onready var timer_farting: Timer = $TimerFarting
const WAIT_TIME: float = 200.0
var time_farting: float = 0.0

var is_active: bool
var initial_color: Color

# SCORE:
var acumulated_score: float = 0.0
var score_gain: float = 3.0
var score: int = 0:
	set(new_score):
		score = new_score
		if label: label.text = str(new_score)

@export var color: Color:
	set(new_color):
		initial_color = new_color
		color = new_color
		if sprite: sprite.modulate = color

func _ready() -> void:
	color = color
	score = 0

func initialize(is_player_active: bool) -> void:
	is_active = is_player_active
	self.visible = is_player_active
	sprite.modulate = color
	label.text = "0"

func start_farting() -> void:
	print("Start farting")
	timer_farting.start(WAIT_TIME)
	sprite.modulate = Color(
						initial_color.r / 2,
						initial_color.g / 2, 
						initial_color.b / 2)

func farting(delta: float, is_lobster_looking: bool) -> void:
	if is_lobster_looking:
		print("cooked")
		acumulated_score = 0.0
		no_more_farting()
		TweenAnimator.ShakeNode2D(self.sprite)
	acumulated_score += delta * score_gain

func no_more_farting() -> void:
	score += int(acumulated_score * score_gain)
	acumulated_score = 0.0
	sprite.modulate = initial_color 
	print("Te has peio %s segundos" % _time_farting())
	timer_farting.stop()

func _time_farting() -> float:
	return 0 if timer_farting.time_left == 0 else WAIT_TIME - timer_farting.time_left
