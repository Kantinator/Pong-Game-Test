extends Node2D
@onready var player_score: RichTextLabel = %PlayerScore
@onready var cpu_score: RichTextLabel = %"CPU Score"

var scoreP1 = 0
var scoreP2 = 0

func _process(delta: float) -> void:
	if scoreP1 == 5 or scoreP2 == 5:
		await get_tree().create_timer(0.6).timeout
		get_tree().quit()

func add_score_P1():
	scoreP1 += 1
	player_score.text = "Player score: %d" % scoreP1

func add_score_P2():
	scoreP2 += 1
	cpu_score.text = "CPU score: %d" % scoreP2
