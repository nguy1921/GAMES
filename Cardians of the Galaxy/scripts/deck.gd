extends Node2D

const CARD_SCENE_PATH = "res://scenes/cards/card.tscn"
const CARD_DRAW_SPEED = 0.7

var player_deck = ["The Milano", "The Milano","Thanos", "Darth Vader"]
var card_database_reference

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_deck.shuffle()
	$card_counter.text = str(player_deck.size())
	card_database_reference = preload("res://scripts/card_database.gd")


func draw_card():
	print("drawing from: ", name, " | cards left: ", player_deck.size())
	if player_deck.is_empty():
		return
	var card_drawn_name = player_deck.pop_front()
	$card_counter.text = str(player_deck.size())

	if player_deck.is_empty():
		$Area2D/CollisionShape2D.set_deferred("disabled", true)
		$Sprite2D.visible = false
		$card_counter.visible = false

	var new_card = preload(CARD_SCENE_PATH).instantiate()
	$"../card_manager".add_child(new_card) # all cards must be a child of card_manager
	new_card.setup(card_drawn_name)   # after add_child, so @onready labels exist
	new_card.global_position = global_position   # fly out of the deck
	$"../player_hand".add_card_to_hand(new_card, CARD_DRAW_SPEED)
	new_card.get_node("card_flip").play("card_flip")
	
	
	
