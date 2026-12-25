extends CanvasLayer

@onready var background: ColorRect = $background
var is_transitioning: bool = false
var startingLevel = 1

func _ready() -> void:
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS
	background.color = Color.BLACK
	background.modulate = Color(1.0, 1.0, 1.0, 0.0)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.show()

func change_scene(target_path: String = "", on_black: Callable = Callable(), duration: float = 0.35) -> void:
	if is_transitioning or background == null:
		return
	is_transitioning = true
	background.mouse_filter = Control.MOUSE_FILTER_STOP
	background.show()

	var fade_out := create_tween()
	fade_out.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	fade_out.tween_property(background, "modulate:a", 1.0, duration)
	await fade_out.finished

	if target_path != "":
		get_tree().change_scene_to_file(target_path)
	if on_black.is_valid():
		on_black.call()
	await get_tree().process_frame

	var fade_in := create_tween()
	fade_in.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	fade_in.tween_property(background, "modulate:a", 0.0, duration)
	await fade_in.finished

	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	is_transitioning = false
