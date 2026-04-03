extends Node

var change = false
var best_times = []
var usernames = []
var old_times = [0, 0, 0, 0 ,0 ,0 ,0 ,0 ,0, 0, 0]
var old_usernames = ["", "", "", "", "", "", "", "", "", "", ""]
var time
var username
var first = true

var filepath = "res://saved_stuff/scoreboard.txt"

# do sliderow, bo nie che robic kolejengo skryptu
var sound_value = 1.0
var music_value = 1.0
#

# do znikania magii pomiedzy pokojami
var room_changed = false
#

func _ready() -> void:
	wczytaj()


func _process(delta: float) -> void:
	if(time != null && change):
		best_times.append(time)
		usernames.append(username)
		for i in best_times.size():
			old_times[i] = best_times[i]
			if(usernames[i] == null):
				usernames[i] = ""
			old_usernames[i] = usernames[i]
		
		best_times.sort()
		
		if(best_times.size() >= 10):
			best_times.pop_back()
		
		for i in best_times.size():
			if (best_times[i] != old_times[i]):
				for j in old_times.size():
					if(best_times[i] == old_times[j]):
						usernames[i] = old_usernames[j]
						
		if(usernames.size() >= 10):
			usernames.pop_back()
				
		change = false
		zapisz()

func wczytaj():
	var file = FileAccess.open(filepath, FileAccess.READ)
	if(file.get_length() != 0):
		if file == null:
			print("cos poszlo nie tak")
			return
		
		while(!file.eof_reached()):
			var line = (file.get_line()).rsplit(";")
			best_times.append(int(line[0]))
			if(line.size() >= 2):
				usernames.append(line[1])
	
func zapisz():
	var file = FileAccess.open(filepath, FileAccess.WRITE)
	if file == null:
		print("cos poszlo nie tak")
		return
	
	for i in best_times.size():
		file.store_string(str(best_times[i]))
		if(usernames[i] != null):
			file.store_string(";" + usernames[i] + "")
		else:
			file.store_string(";")
		if(i < best_times.size()-1):
			file.store_string("\n")
		
