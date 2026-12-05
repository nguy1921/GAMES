extends Node2D

const CARD_WIDTH = 180 					# adjust this to change the gap cards for player hand
const HAND_Y_POSITION = 900 			# adjust to change where the player hand sits vertically 
const DEFAULT_CARD_DRAW_SPEED = 0.1		# speed of the dealing animation

var player_hand = []
var center_screen_x 
var card_tweens = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	center_screen_x = get_viewport_rect().size.x / 2
	
func add_card_to_hand(card, draw_speed = DEFAULT_CARD_DRAW_SPEED):
	if card not in player_hand:
		player_hand.insert(0, card)
		update_hand_positions(draw_speed)
	else:
		animate_card_to_position(card, card.hand_position, draw_speed)
	
func remove_card_from_hand(card):
		if card in player_hand:
			player_hand.erase(card)
			update_hand_positions(DEFAULT_CARD_DRAW_SPEED)

func  update_hand_positions(draw_speed):
	for i in range(player_hand.size()):
		# get new card position based on index passed in
		var new_position = Vector2(calculate_card_position(i), HAND_Y_POSITION)
		var card = player_hand[i]
		card.hand_position = new_position
		animate_card_to_position(card, new_position, draw_speed)
		

func calculate_card_position(index):
	var total_width = (player_hand.size() - 1) * CARD_WIDTH
	var x_offset = center_screen_x + index * CARD_WIDTH - total_width / 2
	
	return x_offset

func animate_card_to_position(card, new_position, draw_speed):
	if card_tweens.has(card) and card_tweens[card]:
		card_tweens[card].kill()
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(card, "position", new_position, draw_speed)
	card_tweens[card] = tween

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
