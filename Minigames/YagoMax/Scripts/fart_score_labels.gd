class_name PlayersManager
extends Control

@onready var players: Array[Node] = self.get_children()

func initialize() -> void:
	for player in players:
		player.initialize()

func _valid_id(playerId) -> bool:
	if playerId >= players.size(): return false
	return playerId >= 0

func player_is_playing(playerId: int) -> void:
	if !_valid_id: return
	players[playerId].player_playing = true

func _on_minijuego_max_yago_update_fart_score(playerId: int, fart_score: int) -> void:
	if !_valid_id: return
	players[playerId].text = str(fart_score)

func player_farting(playerId: int):
	if !_valid_id: return
	players[playerId].farting()

func player_stop_farting(playerId: int):
	if !_valid_id: return
	players[playerId].no_more_farting()
