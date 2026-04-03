extends Button

var file_path_user_list = "user://data_utgard/user_maps.txt"

func _on_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	if(current_user_data.save_map):
		write_file()
		current_user_data.first = true
	get_tree().quit()


func write_file():
	DirAccess.make_dir_recursive_absolute("user://data_utgard")

	# 1) Read all lines
	var f := FileAccess.open(file_path_user_list, FileAccess.READ)
	if f == null:
		push_error("Could not open file for reading: " + file_path_user_list)
		return

	var whole_file: Array[String] = []
	while not f.eof_reached():
		var l := f.get_line()
		# Avoid accidental extra empty line at EOF (common pattern)
		if f.eof_reached() and l == "":
			break
		whole_file.append(l)
	f.close()

	# 2) Build the replacement line (NO newline here; we add it when writing)
	var new_line := "%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s;%s" % [
		str(current_user_data.user_number),
		str(current_user_data.line),
		str(current_user_data.line2),
		str(current_user_data.curr_floor_number),
		str(current_user_data.curr_last_room),
		str(current_user_data.player_health),
		str(current_user_data.player_max_health),
		str(current_user_data.player_armor),
		str(current_user_data.player_speed),
		str(current_user_data.player_dmg),
		str(current_user_data.player_active_item),
		str(current_user_data.player_active_item_usage),
		str(current_user_data.player_active_item_id),
		str(current_user_data.player_coins),
		str(current_user_data.items[0]),
		str(current_user_data.items[1]),
		str(current_user_data.items[2]),
		str(current_user_data.items[3]),
		str(current_user_data.dead),
		str(current_user_data.curr_time)
	]

	# 3) Replace matching row
	var replaced := false
	for i in range(whole_file.size()):
		var row := whole_file[i]
		if row.strip_edges() == "":
			continue

		var parts := row.split(";")
		if parts.size() == 0:
			continue

		# Compare first field to user_number
		if int(parts[0]) == int(current_user_data.user_number):
			whole_file[i] = new_line
			replaced = true
			break

	# Optional: if no existing user line found, append it
	if not replaced:
		whole_file.append(new_line)

	# 4) Write back entire file with proper newlines
	f = FileAccess.open(file_path_user_list, FileAccess.WRITE)
	if f == null:
		push_error("Could not open file for writing: " + file_path_user_list)
		return

	for i in range(whole_file.size()):
		f.store_string(whole_file[i] + "\n")
	f.close()
	
