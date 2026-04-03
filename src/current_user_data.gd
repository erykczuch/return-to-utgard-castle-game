extends Node

var username

var curr_floor
var curr_visited_floor
var curr_floor_number
var curr_last_room = Vector2i.ZERO
var changed = false
var user_number
var load_map = false
var save_map = false
var line
var line2 
var first = true
var dead = false
var curr_time

var player_health
var player_max_health
var player_armor
var player_speed
var player_dmg
var player_active_item
var player_active_item_usage
var player_active_item_id
var player_coins
var items = [0,0,0,0]
var fullscreen = false

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("minimize_maximize_window"):
		if(fullscreen):
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			fullscreen = false
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			fullscreen = true
		
	if changed:
		line = ""
		line2 = ""
		var number = str(curr_floor_number)
		var last = str(curr_last_room)
		var first = true
		for x in curr_floor:
			for y in x:
				if !first:
					line += ","
				line += str(y)
				first = false
				
		first = true
		for x in curr_visited_floor:
			for y in x:
				if !first:
					line2 += ","
				line2 += str(y)
				first = false
	
		#print(line)
		#print(line2)
		#print(number)
		#print(last)
		changed = false
