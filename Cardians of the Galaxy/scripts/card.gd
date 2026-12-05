extends Node2D

const ART_SIZE = Vector2(128, 98)	# art window size in card-local pixels

signal hovered(card)
signal hovered_off(card)

var hand_position: Vector2
var character: Sprite2D
var card_name: String = ""
var name_label
var cost_label
var attack_label
var health_label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# all cards must be a child of card_manager or signals will error
	get_parent().connect_card_signals(self)
	name_label = $card_text/name
	cost_label = $card_text/cost
	attack_label = $card_text/attack
	health_label = $card_text/health
	character = $character
	

func setup(new_name: String) -> void:
	card_name = new_name
	var data = CardDatabase.CARDS[new_name]
	name_label.text = new_name
	cost_label.text = str(data["cost"])
	attack_label.text = str(data["attack"])
	health_label.text = str(data["health"])

	var path = "res://assets/characters/%s.png" % new_name
	if ResourceLoader.exists(path):
		var tex: Texture2D = load(path)
		character.texture = tex
		var s = min(ART_SIZE.x / tex.get_width(), ART_SIZE.y / tex.get_height())
		character.scale = Vector2(s, s)
		$character.texture = load(path)

func _on_area_2d_mouse_entered() -> void:
	emit_signal("hovered", self)

func _on_area_2d_mouse_exited() -> void:
	emit_signal("hovered_off", self)
