extends Node
class_name Game

var room_scene: PackedScene = preload("res://scenes/room.tscn")
@onready var resume_button = $ResumeButton
@onready var quit_button = $QuitButton
@onready var options_button = $OptionsButton
@onready var pause_overlay = $PauseOverlay
@onready var pause_timer = $PauseTimer
@onready var game_time = $GameTime
@onready var options_overlay = $OptionsOverlay


var floor = [
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0]
]

var visited_floor = [
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0],
	[0, 0, 0, 0, 0, 0]
]


const floor_size = 5
const amount_room_types = 15
var floorRooms = []
var currRoomX
var currRoomY
var timer
var p_timer = false
var StartY
var StartX
var no_more = false
var minimap_start = false

var reset_map = false
var reset_minimap = false

var floor_number = 1
var game_time_in_sec = 0
var game_time_in_min = 0
var game_time_in_hour = 0
var game_time_total = 0

var no_shop = false
var can_unpause = true
var last_room = Vector2i.ZERO

func _ready() -> void:
	floorRooms = []
	pause_overlay.color = Color(0.0, 0.0, 0.0, 0.0)
	resume_button.disabled = true
	resume_button.hide()
	quit_button.disabled = true
	quit_button.hide()
	quit_button.real_ays_button.disabled = true
	quit_button.real_ays_button.hide()
	quit_button.ays_button.disabled = true
	quit_button.ays_button.hide()
	quit_button.gb_button.disabled = true
	quit_button.gb_button.hide()
	options_button.disabled = true
	options_button.hide()
	
	if(!current_user_data.load_map || current_user_data.dead):
		map_generator()
	else:
		floor = current_user_data.curr_floor
		visited_floor = current_user_data.curr_visited_floor
		floor_number = current_user_data.curr_floor_number
		last_room = current_user_data.curr_last_room
		StartX = last_room.x
		StartY = last_room.y
		game_time_in_sec = current_user_data.curr_time
		game_time_total += game_time_in_sec
		#print(game_time_in_sec)
		#print(current_user_data.curr_time)
		
		while(game_time_in_sec >= 60 || game_time_in_min >= 60):
			if(game_time_in_sec >= 60):
				game_time_in_min += 1
				game_time_in_sec -= 60
			if(game_time_in_min >= 60):
				game_time_in_hour += 1
				game_time_in_min -= 60
		#print("po s  ", game_time_in_sec)
		#print("po m  ", game_time_in_min)
		#print("po h  ", game_time_in_hour)
		#
		#
		#print(floor)
		#print(visited_floor)
		#print(floor_number)
		#print(last_room)
		#print(StartX)
		#print(StartY)
	
	#print("przed  ", floorRooms)
	var y = 0
	for f in floor:
		floorRooms.append([])
		var x = 0
		for r in f:
			if r != 0:
				var tempRoom = room_scene.instantiate()
				tempRoom.game = self
				tempRoom.room_generate(r)
				if(visited_floor[y][x] == 0 
				|| ((floor[y][x] == 2 || floor[y][x] == 21 || floor[y][x] == 22) && visited_floor[y][x] == 1)):
					tempRoom.npc_spawn(r)
				tempRoom.item_spawn(r)
				tempRoom.set_doors(
					y>0 && floor[y-1][x] != 0, 
					y<len(floor)-1 && floor[y+1][x] != 0, 
					x>0 && floor[y][x-1] != 0, 
					x<len(floor[y])-1 && floor[y][x+1] != 0
				)
				
				floorRooms[-1].append(tempRoom)
			else:
				floorRooms[-1].append(null)
			x += 1
		y += 1
	#print(floorRooms)
	
	currRoomX = StartX
	currRoomY = StartY
	add_child(floorRooms[currRoomY][currRoomX])
	if(!current_user_data.load_map || current_user_data.dead):
		floorRooms[StartY][StartX].visited = true
	
	if(current_user_data.load_map && !current_user_data.dead):
		var x2 = 0
		for x1 in visited_floor:
			var y2 = 0
			for y1 in x1:
				if(y1 == 1 && floorRooms[x2][y2] != null):
					floorRooms[x2][y2].visited = true
				y2 += 1
			if(y2 == 6):
				y2 = 0
			x2 += 1
	
	minimap_start = true

func _physics_process(delta: float) -> void:
	if reset_map:
		reset_minimap = true
		map_reset()
		_ready()
		reset_map = false
		
	if(resume_button.disabled):
		pause_overlay.color = Color(0.0, 0.0, 0.0, 0.0)

	if Input.is_action_just_pressed("pause_menu"):
		pause_overlay.color = Color(0.0, 0.0, 0.0, 0.7)
		resume_button.show()
		resume_button.disabled = false
		options_button.show()
		options_button.disabled = false
		quit_button.show()
		quit_button.disabled = false
		quit_button.modulate = Color(1,1,1,1)
		get_tree().paused = true
		p_timer = true
		pause_timer.start()
		
func change_room(x, y):
	change_room_2.call_deferred(x, y)

func change_room_2(x, y):
	remove_child(floorRooms[currRoomY][currRoomX])
	total_game_time.room_changed = true


	if x == 0 && y == 1:
		$player.global_position = Vector2(303, 79)
	if x == 0 && y == -1:
		$player.global_position = Vector2(303, 273)
	if x == -1 && y == 0:
		$player.global_position = Vector2(538, 176)
	if x == 1 && y == 0:
		$player.global_position = Vector2(70, 176)
	currRoomX += x
	currRoomY += y
	print(currRoomX, ",", currRoomY)
	
	$player/CollisionShape2D.disabled = true

	add_child(floorRooms[currRoomY][currRoomX])
	floorRooms[currRoomY][currRoomX].visited = true
	
	timer = Timer.new()
	timer.one_shot = true
	timer.wait_time = 0.05
	add_child(timer)
	timer.timeout.connect(_on_timer_timeout)
	timer.start()
	

func _on_timer_timeout() -> void:
	total_game_time.room_changed = false
	$player/CollisionShape2D.disabled = false
	remove_child(timer)

func path_generator(startRoomY, startRoomX, endRoomY, endRoomX):
	var hy = startRoomY
	var hx = startRoomX
	var p = -1
	
	while((hy != endRoomY || hx != endRoomX ) && p < 20):
		p += 1
		if(hy != endRoomY && randi_range(0,1) == 1):
			if hy < endRoomY:
				if floor[hy+1][hx] == 1 || are_all_nearby_rooms(hy+1, hx, 1, 0, 1, true):
					hy += 1
			elif hy > endRoomY:
				if floor[hy-1][hx] == 1 || are_all_nearby_rooms(hy-1, hx, 1, 0, 1, true):
					hy -= 1
		if(floor[hy][hx] == 4):
			return
		if(floor[hy][hx] == 0):
			floor[hy][hx] = 1
		if(hx != endRoomX && randi_range(0,1) == 1):
			if hx < endRoomX:
				if floor[hy][hx+1] == 1 || are_all_nearby_rooms(hy, hx+1, 1, 0, 1, true):
					hx += 1
			elif hx > endRoomX:
				if floor[hy][hx-1] == 1 || are_all_nearby_rooms(hy, hx-1, 1, 0, 1, true):
					hx -= 1
				
		if(floor[hy][hx] == 0):
			floor[hy][hx] = 1
	
func special_room_generator(room_type, number_of_rooms, only_one_door):
	if(room_type == 2):
		if no_shop:
			print("nie ma sklepu")
			return
		match randi_range(1, 3):
			1:
				room_type = 2
			2:
				room_type = 21
			3:
				room_type = 22
	
	var local_rooms_number = 0
	while(local_rooms_number != number_of_rooms):
		var y = 0
		for f in floor:
			var x = 0
			for r in f:

				if(only_one_door):
					if(are_all_nearby_rooms(y,x,1,0,2,true) && (floor[y][x] == 1) && (floor[y][x] != 3)
					&& (randi_range(1,2) == 1) && (local_rooms_number < number_of_rooms)):
						if(
							y-1 >= 0 && floor[y-1][x] == 3 || 
							y+1 <= 5 && floor[y+1][x] == 3 || 
							x-1 >= 0 && floor[y][x-1] == 3 || 
							x+1 <= 5 && floor[y][x+1] == 3	
						):
							print("nie ma sklepu, obok pokoju startowego")
							return
						floor[y][x] = room_type
						local_rooms_number += 1
				else:
					if((floor[y][x] == 1) && (randi_range(1,2) == 1) 
					&& (local_rooms_number < number_of_rooms)):
						if(
							y-1 >= 0 && floor[y-1][x] == 3 || 
							y+1 <= 5 && floor[y+1][x] == 3 || 
							x-1 >= 0 && floor[y][x-1] == 3 || 
							x+1 <= 5 && floor[y][x+1] == 3	
						):
							print("nie ma sklepu, obok pokoju startowego")
							return
						floor[y][x] = room_type
						local_rooms_number += 1
				x += 1
			y += 1

func branch_generator(branch_amount):
	var p = 0
	var l_branch_amount = 0
	while(branch_amount > l_branch_amount):
		p = 0
		var y = 0
		for f in floor:
			var x = 0
			for r in f:
				if(floor[y][x] != null):
					if(branch_amount <= l_branch_amount):
						return
					print(p)
					if((floor[y][x] == 1 || floor[y][x] == 3 || floor[y][x] == 7) 
					&& are_all_nearby_rooms(y, x, 1, 0, 3, false)):
						var rand = 1
						var hy = y
						var hx = x
						while (rand == 1 || rand == 2 || rand == 3 || rand == 4):
							var changed = false
							rand = randi_range(1,5)
							if(hy+1 <= 5 && are_all_nearby_rooms(hy+1,hx,1,0,1,true) && randi_range(1,2) == 1):
								hy+=1
								changed = true
							elif(hy-1 >= 0 && are_all_nearby_rooms(hy-1,hx,1,0,1,true) && randi_range(1,2) == 1):
								hy-=1
								changed = true
							elif(hx+1 <= 5 && are_all_nearby_rooms(hy,hx+1,1,0,1,true) && randi_range(1,2) == 1):
								hx+=1
								changed = true
							elif(hx-1 >= 0 && are_all_nearby_rooms(hy,hx-1,1,0,1,true) && randi_range(1,2) == 1):
								hx-=1
								changed = true
							if(changed):
								floor[hy][hx] = 7
						l_branch_amount += 1
					else:
						p += 1
					if(p >= 35):
						print("nie da sie wiecej branchy")
						no_shop = true
						return
					x += 1
			y += 1
		
func _on_pause_timer_timeout():
	p_timer = false


func are_all_nearby_rooms(check_floorY, check_floorX, range, room_type, exception_number, cross):
	var y = -range
	var x = -range
	var exceptions = 0 
	while y <= range:
		while x <= range:
			if !((check_floorY + y < 0) || (check_floorX + x < 0) || (
				check_floorY + y > 5) || (check_floorX + x > 5)):
				if(cross):
					if(floor[check_floorY + y][check_floorX + x] != room_type && (y == 0 || x == 0)):
						exceptions += 1
				else:
					if(floor[check_floorY + y][check_floorX + x] != room_type):
						exceptions += 1
			x += 1
		y += 1
		if x > range:
			x = -range
	if(exceptions > exception_number):
		return false
	return true
	
func map_clean_up():
		var y = 0
		for f in floor:
			var x = 0
			for r in f:
				if(floor[y][x] == 7):
					floor[y][x] = 1
				if(are_all_nearby_rooms(y, x, 1, 0, 1, true)):
					floor[y][x] = 0
				x += 1
			y += 1

func randomise_room_type():
		var y = 0
		var rand = 1
		for f in floor:
			var x = 0
			for r in f:
				if(floor[y][x] == 1):
					var start_room_type = 1
					var end_room_type = 9
					match floor_number:
						2:
							start_room_type = 1
							end_room_type = 15
						3:
							start_room_type = 10
							end_room_type = 15
					rand = randi_range(start_room_type, end_room_type)
					while((rand > 1 && rand < 5) || rand == 9):
						rand = randi_range(start_room_type, end_room_type)
					floor[y][x] = rand
							
				x += 1
			y += 1


func map_generator():
	var startRoomX = randi_range(0,floor_size)
	var startRoomY = randi_range(0,floor_size)
	var endRoomX = randi_range(0,floor_size)
	var endRoomY = randi_range(0,floor_size)

	while(abs(startRoomY - endRoomY) < 2 ):
		startRoomY = randi_range(0,floor_size)
		endRoomY = randi_range(0,floor_size)
	while(abs(startRoomX - endRoomX) < 3 ):
		startRoomX = randi_range(0,floor_size)
		endRoomX = randi_range(0,floor_size)
	
	StartY = startRoomY
	StartX = startRoomX
	
	path_generator(startRoomY, startRoomX, endRoomY, endRoomX)
	floor[startRoomY][startRoomX] = 3
	floor[endRoomY][endRoomX] = 4
	if(floor_number == 3):
		floor[endRoomY][endRoomX] = 9
		
	var branch_amount = 0
	match floor_number:
		1:
			branch_amount = 3
		2:
			branch_amount = 5
		3:
			branch_amount = 8
	
	branch_generator(branch_amount)	
	map_clean_up()
	special_room_generator(2, 1, true)
	randomise_room_type()
		
	print(floor[0], "\n", floor[1], "\n", floor[2], "\n", floor[3],
	 "\n", floor[4], "\n", floor[5])
	
	#print(visited_floor[0], "\n", visited_floor[1], "\n", visited_floor[2], "\n", visited_floor[3],
	 #"\n", visited_floor[4], "\n", visited_floor[5])
	
func map_reset():
	
	floor = [
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0]
	]

	remove_child(floorRooms[currRoomY][currRoomX])
	floorRooms[StartY][StartX].visited = false
	
	floorRooms = []
	
	floor_number += 1
	visited_floor = [
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0],
		[0, 0, 0, 0, 0, 0]
	]
	


func _on_game_time_timeout() -> void:
	game_time_total += 1
	game_time_in_sec += 1
	if(game_time_in_sec >= 60):
		game_time_in_min += 1
		game_time_in_sec -= 60
	if(game_time_in_min >= 60):
		game_time_in_hour += 1
		game_time_in_min -= 60
	
	$GameTimeLabel.text = '%02d:%02d:%02d' % [game_time_in_hour, game_time_in_min, game_time_in_sec]
