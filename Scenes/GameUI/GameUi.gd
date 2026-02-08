extends Control

class_name GameUI

@onready var level_label: Label = $MC/VB/HB/LevelLabel
@onready var moves_label: Label = $MC/VB/HB2/MovesLabel
@onready var best_label: Label = $MC/VB/HB3/BestLabel
@onready var game_over_npr: NinePatchRect = $GameOverNpr
@onready var new_record: Label = $GameOverNpr/MC/VB/VB/NewRecord
@onready var end_moves_label: Label = $GameOverNpr/MC/VB/VB/endMovesLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ln: String = GameManager.get_level_selected()
	level_label.text = ln
	if GameManager.has_level_score(ln):
		best_label.text = str(GameManager.get_best_score(ln))


func set_moves_label(moves: int) -> void:
	moves_label.text = str(moves)

func display_gameOverNpr(display: bool, moves: int, was_best: bool) -> void:
	end_moves_label.text = "You took %d moves" % moves
	game_over_npr.visible = display
	new_record.visible = was_best
