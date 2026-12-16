extends ScrollContainer

func _ready() -> void:
	var h_bar := get_h_scroll_bar()
	h_bar.z_index = 10
	h_bar.z_as_relative = false
