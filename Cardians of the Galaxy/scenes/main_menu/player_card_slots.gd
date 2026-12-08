extends Node2D

@export var is_player_field := false

func _ready() -> void:
	for slot in find_children("*", "Node2D", true, false):
		if "is_player_slot" in slot:
			slot.is_player_slot = is_player_field
			slot.apply_side()
