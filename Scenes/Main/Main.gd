extends Control

const LEVEL_BUTTON = preload("uid://gyenvfdxyyp8")
const LEVELS_COUNT: int = 30

@onready var grid_container: GridContainer = $MC/VB/GridContainer


#func _unhandled_input(_event: InputEvent) -> void:
	#if Input.is_action_pressed("Exit"):
		#get_tree().reload_current_scene()
	#if Input.is_action_pressed("Reload"):
		#GameManager.load_level_scene()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_grid()

func setup_grid() -> void:
	for level in range(LEVELS_COUNT):
		var lb = LEVEL_BUTTON.instantiate()
		lb.setup(str(level+1))
		grid_container.add_child(lb)
