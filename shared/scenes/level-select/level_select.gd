extends Node2D

@onready var grid: GridContainer = $ScrollContainer/LevelGrid

const TOTAL_REGULAR_LEVELS = 100
const SECRET_LEVEL_IDS = [101, 102, 103, 104]
const BUTTON_SIZE = Vector2(96, 96)

func _ready() -> void:
	grid.columns = 10
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	
	populate_levels()

func populate_levels() -> void:
	for child in grid.get_children():
		child.queue_free()
	
	var all_levels: Array = []
	for i in range(1, TOTAL_REGULAR_LEVELS + 1):
		all_levels.append(i)
	all_levels.append_array(SECRET_LEVEL_IDS)
	
	for level_id in all_levels:
		var is_unlocked: bool = level_id in Unlockables.data["unlocked_levels"]
		var btn := create_level_button(level_id, is_unlocked)
		grid.add_child(btn)

func create_level_button(level_id: int, is_unlocked: bool) -> Button:
	var btn := Button.new()
	btn.custom_minimum_size = BUTTON_SIZE
	btn.clip_contents = true
	
	if is_unlocked:
		if level_id > 100:
			btn.tooltip_text = "Secret Level %d" % (level_id - 100)
		else:
			btn.tooltip_text = "Level %d" % level_id
			
		var tex_rect := TextureRect.new()
		tex_rect.texture = Unlockables.get_level_thumbnail(level_id)
		tex_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tex_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tex_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_KEEP_SIZE, 12)
		tex_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
		btn.add_child(tex_rect)
		
		if level_id < 101:
			var num_label := Label.new()
			num_label.text = "S" + str(level_id - 100) if level_id > 100 else str(level_id)
			num_label.position = Vector2(6, 4)
			num_label.add_theme_font_size_override("font_size", 16)
			num_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
			btn.add_child(num_label)
		
		btn.pressed.connect(_on_level_selected.bind(level_id))
	else:
		btn.disabled = true
		btn.text = "?"
		btn.tooltip_text = "Locked"
		btn.add_theme_font_size_override("font_size", 32)
		btn.modulate = Color(0.55, 0.55, 0.55, 0.85)
		
	return btn

func _on_level_selected(level_id: int) -> void:
		FadeTransitionScene.startingLevel = level_id
		FadeTransitionScene.change_scene("res://shared/scenes/the-guy-root-scene/the-guy-root-scene.tscn")
