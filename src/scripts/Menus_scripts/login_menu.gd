extends Node2D

var file_path_user_list = "user://data_utgard/users_list.txt"
var file_path_user_maps = "user://data_utgard/user_maps.txt"
@onready var info_label = $info
var info_flag = [0,0]

func _ready() -> void:
	$Password.secret = true
	$Password.secret_character = "*"
	pass

func _process(delta: float) -> void:
	pass

func _on_quit_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/main_menu.tscn")

func _on_add_user_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	DirAccess.make_dir_recursive_absolute("user://data_utgard")

	var Username = $User_name.text
	var Password = $Password.text

	if(Username == "" || Password == ""):
		info_label.text="Incorrect name or password"
	else:
		if not FileAccess.file_exists(file_path_user_list):
			var f = FileAccess.open(file_path_user_list, FileAccess.WRITE)
			if f:
				f.close()
			else:
				print("Nie udało się utworzyć pliku!")

		var file = FileAccess.open(file_path_user_list, FileAccess.READ)
		if not file:
			print("Błąd otwarcia pliku")
			return

		while not file.eof_reached():
			var line = file.get_line()
			if line == "":
				continue

			var parts = line.split(";")
			if parts.size() >= 1 and Enigma.enigma(parts[1], "AAAA") == Username:
				print("Użytkownik o takim nicku już istnieje!")
				info_label.text="Account exist"
				file.close()
				return

		file.close()

		file = FileAccess.open(file_path_user_list, FileAccess.READ_WRITE)
		if file:
			file.seek_end()
			file.store_string(
				"0;" +
				Enigma.enigma(Username,"AAAA") + ";" +
				Enigma.enigma(Password,"AAAA") + "\n"
			)
			file.close()
			info_label.text="Account created"
			print("Zapisano użytkownika:", Username)
		else:
			print("Błąd pliku")

func _on_log_in_pressed() -> void:
	if(current_user_data.user_number != null && current_user_data.user_number > -1):
		print("yo ", current_user_data.user_number)
		write_file()

	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")

	var Username = $User_name.text
	var Password = $Password.text

	current_user_data.username = Username

	if not FileAccess.file_exists(file_path_user_list):
		info_label.text = "User database missing"
		return

	var file = FileAccess.open(file_path_user_list, FileAccess.READ)
	var lines = file.get_as_text().replace("\r", "").split("\n")
	file.close()

	var user_found := false

	for i in range(lines.size()):
		if lines[i] == "":
			continue

		var parts = lines[i].split(";")
		if parts.size() < 3:
			continue

		if parts[0] == "1":
			parts[0] = "0"

		var dec_username = Enigma.enigma(parts[1], "AAAA")
		var dec_password = Enigma.enigma(parts[2], "AAAA")

		if dec_username == Username and dec_password == Password:
			parts[0] = "1"
			current_user_data.user_number = i
			current_user_data.save_map = true
			current_user_data.load_map = true
			current_user_data.first = true
			user_found = true

		lines[i] = ";".join(parts)

	if not user_found:
		info_label.text = "Wrong login or password"
		return

	file = FileAccess.open(file_path_user_list, FileAccess.WRITE)
	file.store_string("\n".join(lines))
	file.close()

	info_label.text = "Logged in"
	print("zalogowano")

func _on_log_out_pressed() -> void:
	if(current_user_data.user_number != null && current_user_data.user_number > -1):
		print("yo ", current_user_data.user_number)
		write_file()

	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")

	if not FileAccess.file_exists(file_path_user_list):
		info_label.text = "User database missing"
		return

	current_user_data.username = ""
	current_user_data.user_number = -1

	var file = FileAccess.open(file_path_user_list, FileAccess.READ)
	var lines = file.get_as_text().replace("\r", "").split("\n")
	file.close()

	for i in range(lines.size()):
		if lines[i] == "":
			continue

		var parts = lines[i].split(";")
		if parts.size() < 3:
			continue

		if parts[0] == "1":
			parts[0] = "0"
			current_user_data.save_map = false
			current_user_data.load_map = false

		lines[i] = ";".join(parts)

	file = FileAccess.open(file_path_user_list, FileAccess.WRITE)
	file.store_string("\n".join(lines))
	file.close()

	info_label.text = "Logged out"

func write_file():
	DirAccess.make_dir_recursive_absolute("user://data_utgard")

	var f := FileAccess.open(file_path_user_maps, FileAccess.READ)
	if f == null:
		push_error("Could not open file for reading: " + file_path_user_maps)
		return

	var whole_file: Array[String] = []
	while not f.eof_reached():
		var l := f.get_line()
		if f.eof_reached() and l == "":
			break
		whole_file.append(l)
	f.close()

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

	var replaced := false
	for i in range(whole_file.size()):
		var row := whole_file[i]
		if row.strip_edges() == "":
			continue

		var parts := row.split(";")
		if parts.size() == 0:
			continue

		if int(parts[0]) == int(current_user_data.user_number):
			whole_file[i] = new_line
			replaced = true
			break

	if not replaced:
		whole_file.append(new_line)

	f = FileAccess.open(file_path_user_maps, FileAccess.WRITE)
	if f == null:
		push_error("Could not open file for writing: " + file_path_user_maps)
		return

	for i in range(whole_file.size()):
		f.store_string(whole_file[i] + "\n")
	f.close()
