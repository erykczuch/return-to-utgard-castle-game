extends Node2D


var used_items = [0,0,0,0,0,
				  0,0,0,0,0,
				  0,0,0,0,0]


var item_glossary_show = 0
var logged = true
var print_mode = 0 # 0 - wyświetlanie statystyk z rozgrywki, 1 - wyświetlanie statystyk z pliku

#statystyki
#----------------------------------

var items = [0,0,0,0,0,
			 0,0,0,0,0,
			 0,0,0,0,0]
var items_col

var enemy_kill = [0,0,0,0,0]
var enemy_kill_count = 0
var coins_collected = 0

var deaths = 0

var wins = 0
#----------------------------------


func sum_list(l: Array) -> int:
	var total = 0
	for i in l:
		total += i
	return total

func _ready() -> void:
	add_to_group("stat_col")
	#player = get_tree().get_first_node_in_group("player")

func test_print():
	print("test print:")
	print(items)
	items_col=sum_list(items)
	print(items_col)
	print(enemy_kill)
	enemy_kill_count=sum_list(enemy_kill)
	print(enemy_kill_count)
	print(coins_collected)
	print(deaths)

func reset():
	items = [0,0,0,0,0,
			 0,0,0,0,0,
			 0,0,0,0,0]
	enemy_kill = [0,0,0,0,0]
	coins_collected = 0
	deaths = 0
	wins = 0

func used_reset():
	used_items = [0,0,0,0,0,
				  0,0,0,0,0,
				  0,0,0,0,0]


func _process(delta: float) -> void:
	pass
	
func append_stats():
	var file_path := "user://data_utgard/users_list.txt"

	if not FileAccess.file_exists(file_path):
		print("Brak pliku users_list.txt")
		return

	var file := FileAccess.open(file_path, FileAccess.READ)
	var lines := file.get_as_text().replace("\r", "").split("\n")
	file.close()

	var found := false

	for i in range(lines.size()):
		var line := lines[i].strip_edges()
		if line == "":
			continue

		# SZUKAMY LINII Z 1 NA POCZĄTKU
		if not line.begins_with("1;"):
			continue

		var parts := line.split(";")
		if parts.size() < 3:
			continue


		var final_items := items.duplicate()
		var final_enemy := enemy_kill.duplicate()
		var final_coins = coins_collected
		var final_deaths = deaths
		var final_wins = wins

		# JEŚLI STATYSTYKI JUŻ ISTNIEJĄ → SUMUJEMY
		if parts.size() >= 8:
			var old_items := parts[3].split(",")
			for j in range(min(old_items.size(), final_items.size())):
				final_items[j] += int(old_items[j])

			var old_enemy := parts[4].split(",")
			for j in range(min(old_enemy.size(), final_enemy.size())):
				final_enemy[j] += int(old_enemy[j])

			final_coins += int(parts[5])
			final_deaths += int(parts[6])
			final_wins += int(parts[7])

		# SKŁADAMY NOWĄ LINIĘ
		lines[i] = "%s;%s;%s;%s;%s;%d;%d;%d" % [
			parts[0],            # 1
			parts[1],            # username
			parts[2],            # password
			",".join(final_items),
			",".join(final_enemy),
			final_coins,
			final_deaths,
			final_wins
		]

		found = true
		break

	if not found:
		return

	file = FileAccess.open(file_path, FileAccess.WRITE)
	file.store_string("\n".join(lines) + "\n")
	file.close()


	reset()
	used_reset()


func load_stats():
	var file_path := "user://data_utgard/users_list.txt"

	if not FileAccess.file_exists(file_path):

		reset()
		used_reset()
		return

	var file := FileAccess.open(file_path, FileAccess.READ)
	var lines := file.get_as_text().replace("\r", "").split("\n")
	file.close()

	var found := false

	for line in lines:
		line = line.strip_edges()
		if line == "":
			continue


		if not line.begins_with("1;"):
			continue

		var parts := line.split(";")
		if parts.size() < 3:
			continue


		# JEŚLI BRAK STATYSTYK → ZERUJEMY
		if parts.size() < 8:
			reset()
			used_reset()
			return

		# ITEMS
		var item_parts := parts[3].split(",")
		for i in range(min(item_parts.size(), items.size())):
			items[i] = int(item_parts[i])

		# ENEMY KILL
		var enemy_parts := parts[4].split(",")
		for i in range(min(enemy_parts.size(), enemy_kill.size())):
			enemy_kill[i] = int(enemy_parts[i])

		# RESZTA
		coins_collected = int(parts[5])
		deaths = int(parts[6])
		wins = int(parts[7])

		found = true
		break

	if not found:
		reset()
		used_reset()
		return
