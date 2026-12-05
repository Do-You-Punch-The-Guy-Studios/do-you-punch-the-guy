@tool
extends EditorScript

func _run() -> void:
	var regex = RegEx.new()
	# Matches the 3 lines across newlines and captures the leading indentation
	regex.compile("(?m)^([ \\t]*)await get_tree\\(\\)\\.create_timer\\(0?\\.25\\)\\.timeout\\s+theGuyFaceSprite\\.hide\\(\\);?\\s+theGuyFacePunchedSprite\\.show\\(\\);?")
	
	var updated_count = _scan_dir("res://", regex)
	print("Done! Updated ", updated_count, " files.")
	EditorInterface.get_resource_filesystem().scan()

func _scan_dir(path: String, regex: RegEx) -> int:
	var count = 0
	var dir = DirAccess.open(path)
	if not dir:
		return 0
		
	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if not file_name.begins_with("."):
			var full_path = path.path_join(file_name)
			if dir.current_is_dir():
				count += _scan_dir(full_path, regex)
			elif file_name.ends_with(".gd") and file_name != "bulk_edit.gd":
				var content = FileAccess.get_file_as_string(full_path)
				if regex.search(content):
					var replacement = "$1if not parent.isPunchDrink:\n$1\tawait get_tree().create_timer(.25).timeout\n$1\ttheGuyFaceSprite.hide();\n$1\ttheGuyFacePunchedSprite.show();"
					var new_content = regex.sub(content, replacement, true)
					var file = FileAccess.open(full_path, FileAccess.WRITE)
					file.store_string(new_content)
					file.close()
					print("Updated: ", full_path)
					count += 1
		file_name = dir.get_next()
	return count
