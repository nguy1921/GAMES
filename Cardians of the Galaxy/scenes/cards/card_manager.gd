extends Node2D

const COLLISION_MASK_CARD = 1
const COLLISION_MASK_CARD_SLOT = 2

var card_being_dragged
var screen_size
var is_hovering_on_card
var player_hand_reference

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	player_hand_reference = $"../player_hand"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if card_being_dragged:
		var mouse_position = get_global_mouse_position()
		card_being_dragged.global_position = Vector2(clamp(mouse_position.x, 0, screen_size.x), 
			clamp(mouse_position.y, 0, screen_size.y))

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			var card = raycast_check_for_card()
			if card:
				start_drag(card)
		else:
			# only if a card is currently being dragged when releasing left click, call end_drag()
			if card_being_dragged:
				end_drag()

# stop the highlight when hovering effect
func start_drag(card):
	print("dragging")
	card_being_dragged = card
	card.scale = Vector2(1, 1)
	
func end_drag():
	card_being_dragged.scale = Vector2(1.05, 1.02)
	var card_slot_found = raycast_check_for_card_slot()
	
	if card_slot_found and not card_slot_found.card_in_slot:
		print("Card slot found")
		#card dropped in empty card slot
		player_hand_reference.remove_card_from_hand(card_being_dragged)
		card_being_dragged.position = card_slot_found.position
		card_being_dragged.get_node("card_area/card_collision_box").disabled = true
		card_slot_found.card_in_slot = true
	else:
		# put the dragging card back in the hand if not inserted into a slot
		player_hand_reference.add_card_to_hand(card_being_dragged)
		
	card_being_dragged = null

func raycast_check_for_card_slot():
	var space_state = get_world_2d().direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_global_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = COLLISION_MASK_CARD_SLOT # what layer to check for collisions
	# returns the card location
	var result = space_state.intersect_point(parameters)
	if result.size() > 0:
		# get the card that is "ontop" in case of clicking on multiple cards
		return result[0].collider.get_parent()
	return null

func raycast_check_for_card():
	var space_state = get_world_2d().direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_global_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = COLLISION_MASK_CARD # what layer to check for collisions
	# returns the card location
	var result = space_state.intersect_point(parameters)
	if result.size() > 0:
		# get the card that is "ontop" in case of clicking on multiple cards
		return get_card_with_highest_z_index(result) 
	return null
	
func connect_card_signals(card):
	card.connect("hovered", on_hovered_over_card)
	card.connect("hovered_off", on_hovered_off_card)
	
func on_hovered_over_card(card):
	if !is_hovering_on_card:
		is_hovering_on_card = true
		highlight_card(card, true)
	
func on_hovered_off_card(card):
	# check if already dragging and you hover off another card, keep the hover highlight effect OFF
	if !card_being_dragged:
		# if NOT being dragged
		highlight_card(card, false)
		# check if hovered off one card and immediately onto another
		var new_card_hovered = raycast_check_for_card()
		if new_card_hovered:
			highlight_card(new_card_hovered, true)
		else:
			is_hovering_on_card = false
	
	
func highlight_card(card, hovered):
	if hovered:
		card.scale = Vector2(1.08, 1.05)
		card.z_index = 2 # render in a higher layer
	else:
		card.scale = Vector2(1, 1)
		card.z_index = 1
	
func get_card_with_highest_z_index(cards):
	# need .collider.get_parent() to actually get the card node from the list of cards
	var highest_z_card = cards[0].collider.get_parent()
	var highest_z_index = highest_z_card.z_index
	
	# loop through rest of the cards checking for a possible higher z index
	for i in range(1, cards.size()):
		var current_card = cards[i].collider.get_parent()
		if current_card.z_index > highest_z_index:
			highest_z_card = current_card
			highest_z_index = current_card.z_index
	
	return highest_z_card
