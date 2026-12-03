extends Node2D

const HAND_COUNT = 2
const CARD_SCENE_PATH = "res://scenes/cards/card.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card_scene = preload(CARD_SCENE_PATH)
	for i in range(HAND_COUNT):
		var new_card = card_scene.instantiate()
		$"../card_manager".add_child(new_card) # all cards must be a child of card_manager

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
