extends MinigameBase
class_name MiniMaxiGame

var input: Array[bool]
var is_game_started: bool = false

@onready var players_manager: PlayersManager = $CanvasLayer/PlayersManager

func OnMinigameStarted() -> void:
	is_game_started = true
	InputController.playerButtonReleased.connect(OnPlayerReleased)
	players_manager.initialize(self.activePlayerIds)

func OnPlayerPressed(playerId: int) -> void:
	players_manager.player_start_farting(playerId)

func OnPlayerReleased(playerId: int) -> void:
	players_manager.player_stop_farting(playerId)

func check_someone_pressed(input: Array[bool]) -> bool:
	return input[0] || input[1] || input[2] || input[3]

func _process(delta: float) -> void:
	if !is_game_started: return
	input = InputController.playerButtonIsBeingPressed
	if check_someone_pressed(input):
		players_manager._on_player_input(delta, input)
