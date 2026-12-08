@tool
extends Node2D

const SLOT_ART = {
	"fighter": preload("res://assets/ui/slot_fighter.png"),
	"ship": preload("res://assets/ui/slot_ship.png"),
	"elite": preload("res://assets/ui/slot_elite.png"),
}

@export_enum("fighter", "ship", "elite") var slot_type: String = "fighter":
	set(value):
		slot_type = value
		if is_node_ready():
			update_visuals()
@export var is_player_slot := true
var card_in_slot = false

var _aura_tween: Tween
var art: Sprite2D
var aura: Sprite2D
var highlight: Sprite2D
var aura_base_scale := Vector2.ONE

func _ready() -> void:
	_find_sprites()
	if aura:
		aura_base_scale = aura.scale
	update_visuals()
	if Engine.is_editor_hint():
		return
	apply_side()

func _find_sprites() -> void:
	for n in find_children("*", "Sprite2D", true, false):
		match n.name.to_lower():
			"aura": aura = n
			"highlight": highlight = n
			_:
				if art == null:
					art = n
	if art == null: push_warning("%s: no slot art Sprite2D found" % name)
	if aura == null: push_warning("%s: no Sprite2D named 'Aura' (children: %s)" % [name, get_children()])
	if highlight == null: push_warning("%s: no Sprite2D named 'Highlight'" % name)

func update_visuals() -> void:
	if art:
		art.texture = SLOT_ART[slot_type]
	if highlight:
		highlight.visible = false
	if _aura_tween:
		_aura_tween.kill()
	var is_elite = slot_type == "elite"
	if aura:
		aura.visible = is_elite
		aura.scale = aura_base_scale
		if is_elite and not Engine.is_editor_hint():
			_aura_tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
			_aura_tween.tween_property(aura, "scale", aura_base_scale * 1.04, 1.3)
			_aura_tween.tween_property(aura, "scale", aura_base_scale, 1.3)

func apply_side() -> void:
	add_to_group("card_slots")
	remove_from_group("player_slots")
	remove_from_group("opponent_slots")
	add_to_group("player_slots" if is_player_slot else "opponent_slots")
	$card_slot_area.collision_layer = 2 if is_player_slot else 8
	print(get_path(), " | player: ", is_player_slot, " | layer: ", $card_slot_area.collision_layer)

func set_highlight(on: bool) -> void:
	if highlight:
		highlight.visible = on

func flash_invalid() -> void:
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color(1, 0.4, 0.4), 0.08)
	tween.tween_property(self, "modulate", Color.WHITE, 0.2)
