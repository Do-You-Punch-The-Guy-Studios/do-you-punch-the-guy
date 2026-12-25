extends Node

const SAVE_PATH = "user://save_data.cfg"
const THUMB_DIR = "user://thumbnails"

var data = {
	"unlocked_levels": [1],
	"achievements": {
		"first_punch": false,
		"pacifist": false,
		"secret_ending_1": false
	},
	"unlockables": ["cowPunchArm", "rutabagaKey"],
}

func _ready() -> void:
	load_game()

func save_game() -> void:
	var config = ConfigFile.new()
	
	for key in data.keys():
		config.set_value("PlayerProgress", key, data[key])
		
	var err = config.save(SAVE_PATH)
	if err != OK:
		push_error("Failed to save game data: " + str(err))

func load_game() -> void:
	var config = ConfigFile.new()
	var err = config.load(SAVE_PATH)
	
	if err != OK:
		save_game()
		return
		
	for key in data.keys():
		data[key] = config.get_value("PlayerProgress", key, data[key])

func unlock_level(level_num: int) -> void:
	if not level_num in data["unlocked_levels"]:
		data["unlocked_levels"].append(level_num)
		capture_level_thumbnail(level_num)
		save_game()

func unlock_achievement(achievement_id: String) -> void:
	if data["achievements"].has(achievement_id) and not data["achievements"][achievement_id]:
		data["achievements"][achievement_id] = true
		save_game()
		print("Achievement Unlocked: ", achievement_id)

func unlock_unlockable(cosmetic_id: String) -> void:
	if not cosmetic_id in data["unlockables"]:
		data["unlockables"].append(cosmetic_id)
		save_game()

func capture_level_thumbnail(level_num: int) -> void:
	DirAccess.make_dir_recursive_absolute(THUMB_DIR)
	var path := "%s/thumb_%d.png" % [THUMB_DIR, level_num]
	
	if FileAccess.file_exists(path):
		return
	while FadeTransitionScene.is_transitioning:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	
	var img: Image = get_viewport().get_texture().get_image()
	if img == null or img.is_empty():
		return
		
	var crop_rect := Rect2i(550, 90, 520, 520).intersection(Rect2i(Vector2i.ZERO, img.get_size()))
	var cropped_img: Image = img.get_region(crop_rect)
	cropped_img.resize(128, 128, Image.INTERPOLATE_BILINEAR)
	cropped_img.save_png(path)

func get_level_thumbnail(level_id: int) -> Texture2D:
	
	var path := "%s/thumb_%d.png" % [THUMB_DIR, level_id]
	print("[Thumb] Loading ", path, " | Exists: ", FileAccess.file_exists(path))

	if FileAccess.file_exists(path):
		var img := Image.load_from_file(path)
		if img != null:
			return ImageTexture.create_from_image(img)
			
	return preload("res://shared/assets/black-background.png")
