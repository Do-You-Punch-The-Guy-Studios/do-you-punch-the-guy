@tool
extends EditorScript

const ROOT_DIR := "res://scenes" # <-- Change this to the folder holding Question 1..100

func _run() -> void:
	var root := DirAccess.open(ROOT_DIR)
	if not root:
		push_error("Could not open root folder: " + ROOT_DIR)
		return

	root.list_dir_begin()
	var folder_name := root.get_next()

	while folder_name != "":
		if root.current_is_dir() and folder_name.begins_with("question"):
			# Extract "XX" from "Question XX" (handles "Question 1" -> "1" or "Question 01" -> "01")
			var num_str := folder_name.trim_prefix("question").strip_edges()
			if num_str.is_valid_int():
				_process_question_folder(ROOT_DIR.path_join(folder_name), num_str)
		folder_name = root.get_next()

	root.list_dir_end()

	# Rescan so Godot updates UIDs and links the renamed files
	EditorInterface.get_resource_filesystem().scan()
	print("Finished renaming all Question files and root nodes!")

func _process_question_folder(folder_path: String, num_str: String) -> void:
	var dir := DirAccess.open(folder_path)
	if not dir:
		return

	var target_tscn_name := "question%s.tscn" % num_str
	var target_gd_name := "question_%s.gd" % num_str
	var target_root_name := "Question%s" % num_str
	var target_tscn_path := folder_path.path_join(target_tscn_name)

	dir.list_dir_begin()
	var file_name := dir.get_next()

	while file_name != "":
		if not dir.current_is_dir() and not file_name.begins_with("."):
			var ext := file_name.get_extension()
			var old_path := folder_path.path_join(file_name)

			if ext == "tscn" and file_name != target_tscn_name:
				var err := DirAccess.rename_absolute(old_path, target_tscn_path)
				if err != OK:
					push_warning("Failed to rename %s: %s" % [old_path, error_string(err)])

			elif ext == "gd":
				var new_gd_path := folder_path.path_join(target_gd_name)
				if file_name != target_gd_name:
					var err := DirAccess.rename_absolute(old_path, new_gd_path)
					if err != OK:
						push_warning("Failed to rename %s: %s" % [old_path, error_string(err)])

		file_name = dir.get_next()
	dir.list_dir_end()

	# Rename the root node inside questionxx.tscn to QuestionXX
	if FileAccess.file_exists(target_tscn_path):
		_rename_scene_root(target_tscn_path, target_root_name)

func _rename_scene_root(scene_path: String, new_root_name: String) -> void:
	var packed: PackedScene = ResourceLoader.load(scene_path, "", ResourceLoader.CACHE_MODE_IGNORE)
	if not packed:
		push_warning("Could not load scene: " + scene_path)
		return

	var instance := packed.instantiate()
	instance.name = new_root_name

	var updated_packed := PackedScene.new()
	var pack_err := updated_packed.pack(instance)
	if pack_err == OK:
		ResourceSaver.save(updated_packed, scene_path)
	else:
		push_warning("Failed to pack scene %s: %s" % [scene_path, error_string(pack_err)])

	instance.free()
