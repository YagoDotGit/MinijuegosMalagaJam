class_name PlayersManager
extends Control

@onready var players: Array[Node] = self.get_children()

var is_lobster_looking: bool = false

func initialize(active_players: Array[int]) -> void:
	for i in range(players.size()):
		players[i].initialize(active_players.has(i))

## LLega un input de algun jugador presionando
func _on_player_input(delta: float, input: Array[bool]) -> void:
	for i in range(input.size()):
		if input[i]: players[i].farting(delta, is_lobster_looking)

func _valid_id(playerId) -> bool:
	if playerId >= players.size(): return false
	return playerId >= 0

func player_start_farting(playerId: int):
	if !_valid_id: return
	players[playerId].start_farting()

func player_stop_farting(playerId: int):
	if !_valid_id: return
	players[playerId].no_more_farting()

func _on_lobster_looks() -> void:
	is_lobster_looking = true

func _on_lobster_stops_looking() -> void:
	is_lobster_looking = false
