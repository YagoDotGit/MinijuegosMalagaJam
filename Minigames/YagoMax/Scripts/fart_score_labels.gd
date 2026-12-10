class_name FartScoreLabels
extends Control

@onready var player_1: Label = $player1
@onready var player_2: Label = $player2
@onready var player_3: Label = $player3
@onready var player_4: Label = $player4

@onready var labels: Array[Label] = [player_1, player_2, player_3, player_4]

func _on_minijuego_max_yago_update_fart_score(playerId: int, fart_score: int) -> void:
	labels[playerId].text = str(fart_score)
