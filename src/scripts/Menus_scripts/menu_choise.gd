extends Node2D

@onready var label_acc = $account
var file_path_user_list = "user://data_utgard/users_list.txt"
var file_path_user_maps = "user://data_utgard/user_maps.txt"

func _ready() -> void:
	
	if not FileAccess.file_exists(file_path_user_list):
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
			label_acc.text = "logged as: " + Enigma.enigma(parts[1], "AAAA")
			current_user_data.username = Enigma.enigma(parts[1], "AAAA")
			user_found = true
			current_user_data.save_map = true
			current_user_data.load_map = true
			current_user_data.user_number = i
	
	if user_found == false:
		label_acc.text = ""


func _process(delta: float) -> void:
	pass

func _on_return_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/main_menu.tscn")


func _on_play_button_pressed() -> void:
	if(current_user_data.dead):
		current_user_data.load_map = false
	if(current_user_data.load_map && current_user_data.first && !current_user_data.dead):
		read_file()
		current_user_data.first = false
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_glossary_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	Stats_auto.load_stats()
	get_tree().change_scene_to_file("res://scenes/Menus/menu_glossary.tscn")


func _on_scoreboard_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/scoreboard.tscn")


func _on_stats_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	if Stats_auto.logged == true:
		Stats_auto.print_mode = 1
		Stats_auto.load_stats()
	get_tree().change_scene_to_file("res://scenes/Menus/stats_menu.tscn")


func read_file():
	DirAccess.make_dir_recursive_absolute("user://data_utgard")
	
	if not FileAccess.file_exists(file_path_user_maps):
		var f = FileAccess.open(file_path_user_maps, FileAccess.WRITE)
		if f:
			f.close()
		else:
			print("nie ma pliku")
	
	var f = FileAccess.open(file_path_user_maps, FileAccess.READ)
	var whole_file = []
	
	while !f.eof_reached():
		whole_file.append(f.get_line())
		
	if(whole_file.size()-1 == 0):
			current_user_data.load_map = false
			
	var counter1 = 0
	for i in range(0, whole_file.size()-1):
		if(int(whole_file[i].split(";")[0]) == current_user_data.user_number):
			
			var final_floor = [
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0]
			]
			var fin_floor = whole_file[i].split(";")[1]
			if(fin_floor == "<null>"):
				#print("yo")
				current_user_data.load_map = false
				return
			var counter = 0
			#print(fin_floor)
			for j in range (0,6):
				for h in range (0,6):
					final_floor[j][h] = int(fin_floor.split(",")[counter])
					counter += 1
					
			var final_visited_floor = [
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0]
			]
			var fin_vis_floor = whole_file[i].split(";")[2]
			#print("tak ", fin_vis_floor)
			counter = 0
			for j in range (0,6):
				for h in range (0,6):
					final_visited_floor[j][h] = int(fin_vis_floor.split(",")[counter])
					counter += 1
			
			#print("final ", final_floor)
			#print("visited ", final_visited_floor)
			#print(whole_file[i].split(";")[4])
			#print(int(whole_file[i].split(";")[4].split(",")[0]))
			#print(int(whole_file[i].split(";")[4].split(",")[1]))
			current_user_data.curr_floor = final_floor
			current_user_data.curr_visited_floor = final_visited_floor
			current_user_data.curr_floor_number = int(whole_file[i].split(";")[3])
			current_user_data.curr_last_room = Vector2(int(whole_file[i].split(";")[4].split(",")[0]), 
			int(whole_file[i].split(";")[4].split(",")[1]))
			
			current_user_data.player_health = int(whole_file[i].split(";")[5])
			current_user_data.player_max_health = int(whole_file[i].split(";")[6])
			current_user_data.player_armor = int(whole_file[i].split(";")[7])
			current_user_data.player_speed = int(whole_file[i].split(";")[8])
			current_user_data.player_dmg = int(whole_file[i].split(";")[9])
			current_user_data.player_active_item = int(whole_file[i].split(";")[10])
			current_user_data.player_active_item_usage = int(whole_file[i].split(";")[11])
			current_user_data.player_active_item_id = int(whole_file[i].split(";")[12])
			current_user_data.player_coins = int(whole_file[i].split(";")[13])
			current_user_data.items[0] = int(whole_file[i].split(";")[14])
			current_user_data.items[1] = int(whole_file[i].split(";")[15])
			current_user_data.items[2] = int(whole_file[i].split(";")[16])
			current_user_data.items[3] = int(whole_file[i].split(";")[17])
			if(whole_file[i].split(";")[18] == "true"):
				current_user_data.dead = true
			else:
				current_user_data.dead = false
			current_user_data.curr_time = int(whole_file[i].split(";")[19])
			return
		else:
			counter1 += 1
			
	if(counter1 == whole_file.size()-1):
		current_user_data.load_map = false
