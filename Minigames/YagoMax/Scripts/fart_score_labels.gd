class_name PlayersManager
extends Control

@onready var players: Array[Node] = self.get_children()

func _ready() -> void:
	self.visible = false

func initialize(active_players: Array[int]) -> void:
	self.visible = true
	for i in range(players.size()):
		players[i].initialize(active_players.has(i))

## LLega un input de algun jugador presionando
func _on_player_input(delta: float, input: Array[bool]) -> void:
	for i in range(input.size()):
		if input[i]: players[i].farting(delta)

func _valid_id(playerId) -> bool:
	if playerId >= players.size(): return false
	return playerId >= 0

func player_start_farting(playerId: int):
	if !_valid_id: return
	players[playerId].start_farting()

func player_stop_farting(playerId: int):
	if !_valid_id: return
	players[playerId].no_more_farting()
