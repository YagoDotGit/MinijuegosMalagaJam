extends MinigameBase
class_name MiniMaxiGame

var input: Array[bool]
var is_game_started: bool = false
signal game_starts

@onready var players_manager: PlayersManager = $CanvasLayer/PlayersManager
@onready var canvas_layer: CanvasLayer = $CanvasLayer

func _ready() -> void:
	canvas_layer.visible = false

func OnMinigameStarted() -> void:
	canvas_layer.visible = true
	is_game_started = true
	InputController.playerButtonReleased.connect(OnPlayerReleased)
	players_manager.initialize(self.activePlayerIds)
	game_starts.emit()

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
