extends MinigameBase
class_name MiniMaxiGame

var input: Array[bool]
var game_started: bool = false

# Score
var players_fart_score: Array[int] = [0, 0, 0, 0]
var players_instant_score: Array[float] = [0.0, 0.0, 0.0, 0.0]
signal update_fart_score(playerId: int, fart_score: int)

@onready var players_manager: PlayersManager = $CanvasLayer/PlayersManager

func _ready() -> void:
	players_manager.visible = false

func OnMinigameStarted() -> void:
	game_started = true
	players_manager.visible = true
	InputController.playerButtonReleased.connect(OnPlayerReleased)
	print("INICIO")
	print(self.activePlayerIds)
	players_manager.initialize()
	for id in self.activePlayerIds:
		players_manager.player_is_playing(id)

func OnPlayerPressed(playerId: int) -> void:
	print("[INFO] player %s pressed" % [playerId])

func OnPlayerReleased(playerId: int) -> void:
	print("[INFO] player %s released" % [playerId])
	players_manager.player_stop_farting(playerId)
	players_fart_score[playerId] += int(players_instant_score[playerId])
	players_instant_score[playerId] = 0.0
	update_fart_score.emit(playerId, players_fart_score[playerId])

func check_someone_pressed(input: Array[bool]) -> bool:
	return input[0] || input[1] || input[2] || input[3]

func add_current_frame_score(delta: float, input: Array[bool]) -> void:
	for i in range(4):
		players_instant_score[i] += int(input[i]) * delta

func _process(delta: float) -> void:
	if !game_started: return
	
	input = InputController.playerButtonIsBeingPressed
	if check_someone_pressed(input):
		add_current_frame_score(delta, input)
		for i in range(4):
			if input[i]:
				players_manager.player_farting(i)
		print(players_instant_score)
