extends MinigameBase
class_name MiniMaxiGame

var input: Array[bool]
var game_started: bool = false

# Score
var players_fart_score: Array[int] = [0, 0, 0, 0]
var players_instant_score: Array[int] = [0, 0, 0, 0]
signal update_fart_score(playerId: int, fart_score: int)

func OnMinigameStarted() -> void:
	game_started = true
	InputController.playerButtonReleased.connect(OnPlayerReleased)
	print("INICIO")
	print(PlayersController.GetCurrentPlayersIds())

func OnPlayerPressed(playerId: int) -> void:
	print("[INFO] player %s pressed" % [playerId])

func OnPlayerReleased(playerId: int) -> void:
	print("[INFO] player %s released" % [playerId])
	players_fart_score[playerId] += players_instant_score[playerId]
	players_instant_score[playerId] = 0
	update_fart_score.emit(playerId, players_fart_score[playerId])

func check_someone_pressed(input: Array[bool]) -> bool:
	return input[0] || input[1] || input[2] || input[3]
	
func add_current_frame_score(input: Array[bool]) -> void:
	for i in range(4):
		players_instant_score[i] += int(input[i])

func _process(delta: float) -> void:
	if !game_started: return
	
	input = InputController.playerButtonIsBeingPressed
	if check_someone_pressed(input):
		add_current_frame_score(input)
		print(players_instant_score)
