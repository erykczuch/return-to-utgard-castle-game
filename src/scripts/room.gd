extends Node2D

var enemy_scene: PackedScene = preload("res://scenes/enemy.tscn")
var enemy1_scene: PackedScene = preload("res://scenes/enemy_1.tscn")
var necromorph_scene: PackedScene = preload("res://scenes/NPC/necromorph.tscn")
var boss_scene: PackedScene = preload("res://scenes/NPC/artorias.tscn")
var barbarian_scene: PackedScene = preload("res://scenes/NPC/Barbarian.tscn")
var vendor_scene: PackedScene = preload("res://scenes/vendor.tscn")
var chest_scene: PackedScene = preload("res://scenes/NPC/chest.tscn")
var scoreboard_scene: PackedScene = preload("res://scenes/Menus/scoreboard.tscn")

var belt_scene := preload("res://scenes/Items/belt_of_strength.tscn")
var heart_container_scene := preload("res://scenes/Items/heart_container.tscn")
var shoes_scene := preload("res://scenes/Items/speed_shoes.tscn")
var adrenaline_scene := preload("res://scenes/Items/adrenaline.tscn")
var berserker_armor_scene := preload("res://scenes/Items/berserker_armor.tscn")
var big_heart_scene := preload("res://scenes/Items/big_heart.tscn")
var chainmail_scene := preload("res://scenes/Items/chainmail.tscn")
var dice_scene := preload("res://scenes/Items/Dice.tscn")
var hunters_coat_scene := preload("res://scenes/Items/Hunters_coat.tscn")
var morphine_scene := preload("res://scenes/Items/morphine.tscn")
var small_heart_scene := preload("res://scenes/Items/small_heart.tscn")
var visier_scene := preload("res://scenes/Items/visier.tscn")
var vendor_note_scene := preload("res://scenes/Items/vendor_note.tscn")
var vendor_note = vendor_note_scene.instantiate()

@onready var block_top = $BlockTop/BlockTopCollision
@onready var block_bottom = $BlockBottom/BlockBottomCollision
@onready var block_right = $BlockRight/BlockRightCollision
@onready var block_left = $BlockLeft/BlockLeftCollision
@onready var stairs = $Stairs/StairsCollision

var visited = false
var enemy: Enemy
var enemy1: Enemy1
var vendor: Vendor
var necromorph = Necromorph
var artorias = Boss
var barbarian = Barbarian
var game: Game

var chest: Chest

const block_s_ver = 28.5
const block_s_hor = 31

var help_game_time = true

func _ready() -> void:
	$NavigationRegion2D.bake_navigation_polygon()
	stairs.disabled = true

func _physics_process(delta: float) -> void:
	var enemies = get_tree().get_nodes_in_group("enemies")
	var how_many_total = 0
	var how_many_dead = 0
	for i in enemies:
		if enemies[how_many_total].is_dead:
			how_many_dead += 1
		how_many_total += 1
	if (how_many_total == how_many_dead):
		game.visited_floor[game.currRoomY][game.currRoomX] = 1
		game.last_room = Vector2(game.currRoomY, game.currRoomX)
		block_top.disabled = true
		block_bottom.disabled = true
		block_right.disabled = true
		block_left.disabled = true
		
		if(game.floor[game.currRoomY][game.currRoomX] == 9 && help_game_time):			#stop czas gry
			game.game_time.stop()
			total_game_time.time = game.game_time_total
			total_game_time.username = current_user_data.username
			total_game_time.change = true
			help_game_time = false
		
		if(game.floor[game.currRoomY][game.currRoomX] == 4):		 	#schody
			stairs.disabled = false
			$TileMap.set_cell(0, Vector2(-1, 0), 10, Vector2i(0, 0))
		elif(game.floor[game.currRoomY][game.currRoomX] == 9):		 	#schody
			stairs.disabled = false
			$TileMap.set_cell(0, Vector2(-1, 0), 120, Vector2i(0, 0))
			
			
	#otwarte drzwi
		#zwykle
		if(game.floor_number == 1):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 3):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 7, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 2):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 6, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 4):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 8, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 5):		 	#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 9, Vector2i(0, 0))
		elif(game.floor_number == 2 || game.floor_number == 21 || game.floor_number == 22):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 49):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 82, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 50):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 83, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 52):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 84, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 51):		 	#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 85, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 65):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 99, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 66):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 100, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 69):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 101, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 68):		 	#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 102, Vector2i(0, 0))
			
		#sklep
		if(game.floor_number == 1):
			if(game.currRoomY-1 >= 0 && game.floor[game.currRoomY-1][game.currRoomX] == 2):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 27, Vector2i(0, 0)) 	
			if(game.currRoomY+1 <= 5 && game.floor[game.currRoomY+1][game.currRoomX] == 2):		#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 28, Vector2i(0, 0))
			if(game.currRoomX-1 >= 0 && game.floor[game.currRoomY][game.currRoomX-1] == 2):		#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 29, Vector2i(0, 0))
			if(game.currRoomX+1 <= 5 && game.floor[game.currRoomY][game.currRoomX+1] == 2):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 30, Vector2i(0, 0))
		elif(game.floor_number == 2):
			if(game.currRoomY-1 >= 0 && game.floor[game.currRoomY-1][game.currRoomX] == 2):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 95, Vector2i(0, 0)) 	
			if(game.currRoomY+1 <= 5 && game.floor[game.currRoomY+1][game.currRoomX] == 2):		#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 96, Vector2i(0, 0))
			if(game.currRoomX-1 >= 0 && game.floor[game.currRoomY][game.currRoomX-1] == 2):		#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 97, Vector2i(0, 0))
			if(game.currRoomX+1 <= 5 && game.floor[game.currRoomY][game.currRoomX+1] == 2):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 98, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if(game.currRoomY-1 >= 0 && game.floor[game.currRoomY-1][game.currRoomX] == 2):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 111, Vector2i(0, 0)) 	
			if(game.currRoomY+1 <= 5 && game.floor[game.currRoomY+1][game.currRoomX] == 2):		#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 112, Vector2i(0, 0))
			if(game.currRoomX-1 >= 0 && game.floor[game.currRoomY][game.currRoomX-1] == 2):		#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 113, Vector2i(0, 0))
			if(game.currRoomX+1 <= 5 && game.floor[game.currRoomY][game.currRoomX+1] == 2):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 114, Vector2i(0, 0))
			
		#sklep 2
		if(game.floor_number == 1):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 22):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 27, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 23):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 28, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 26):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 29, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 25):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 30, Vector2i(0, 0))
		elif(game.floor_number == 2):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 61):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 95, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 62):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 96, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 64):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 97, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 63):		 	#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 98, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 78):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 111, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 79):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 112, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 81):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 113, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 80):		 	#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 114, Vector2i(0, 0))
		
		#boss zewnatrz
		if(game.floor_number == 1):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 31 || 
			(game.currRoomY-1 >= 0 && game.floor[game.currRoomY-1][game.currRoomX] == 4)):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 35, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 32 || 
			(game.currRoomY+1 <= 5 && game.floor[game.currRoomY+1][game.currRoomX] == 4)):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 36, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 33 || 
			(game.currRoomX-1 >= 0 && game.floor[game.currRoomY][game.currRoomX-1] == 4)):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 37, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 34 || 
			(game.currRoomX+1 <= 5 && game.floor[game.currRoomY][game.currRoomX+1] == 4)):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 38, Vector2i(0, 0))
		elif(game.floor_number == 2):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 53 || 
			(game.currRoomY-1 >= 0 && game.floor[game.currRoomY-1][game.currRoomX] == 4)):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 86, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 54 || 
			(game.currRoomY+1 <= 5 && game.floor[game.currRoomY+1][game.currRoomX] == 4)):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 87, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 56 || 
			(game.currRoomX-1 >= 0 && game.floor[game.currRoomY][game.currRoomX-1] == 4)):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 88, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 55 || 
			(game.currRoomX+1 <= 5 && game.floor[game.currRoomY][game.currRoomX+1] == 4)):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 89, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 70 || 
			(game.currRoomY-1 >= 0 && game.floor[game.currRoomY-1][game.currRoomX] == 9)):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 103, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 71 || 
			(game.currRoomY+1 <= 5 && game.floor[game.currRoomY+1][game.currRoomX] == 9)):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 104, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 73 || 
			(game.currRoomX-1 >= 0 && game.floor[game.currRoomY][game.currRoomX-1] == 9)):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 105, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 72 || 
			(game.currRoomX+1 <= 5 && game.floor[game.currRoomY][game.currRoomX+1] == 9)):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 106, Vector2i(0, 0))
			
		#boss wewnatrz
		if(game.floor_number == 1):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 43):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 39, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 44):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 40, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 45):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 41, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 46):		#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 42, Vector2i(0, 0))
		elif(game.floor_number == 2):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 57):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 90, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 58):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 91, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 60):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 93, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 59):		 	#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 94, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 74):		#gora
				$TileMap.set_cell(0, Vector2(-1, -4), 107, Vector2i(0, 0)) 	
			if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 75):	 	#dol
				$TileMap.set_cell(0, Vector2(-1, 4), 108, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 77):	 	#lewo
				$TileMap.set_cell(0, Vector2(-9, 0), 109, Vector2i(0, 0))
			if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 76):		 	#prawo
				$TileMap.set_cell(0, Vector2(7, 0), 110, Vector2i(0, 0))
			
#zamkniete drzwi
	#sklep
	if(game.visited_floor[game.currRoomY][game.currRoomX] == 0):
		if(game.floor_number == 1):
			if(game.currRoomY - 1 >= 0):
				if(game.floor[game.currRoomY - 1][game.currRoomX] == 2 ||
				game.floor[game.currRoomY - 1][game.currRoomX] == 21 || 
				game.floor[game.currRoomY - 1][game.currRoomX] == 22):
					$TileMap.set_cell(0, Vector2(-1, -4), 22, Vector2i(0, 0))
			if(game.currRoomY + 1 <= 5):
				if(game.floor[game.currRoomY + 1][game.currRoomX] == 2 || 
				game.floor[game.currRoomY + 1][game.currRoomX] == 21 || 
				game.floor[game.currRoomY + 1][game.currRoomX] == 22):
					$TileMap.set_cell(0, Vector2(-1, 4), 23, Vector2i(0, 0))
			if(game.currRoomX + 1 <= 5):
				if(game.floor[game.currRoomY][game.currRoomX + 1] == 2 || 
				game.floor[game.currRoomY][game.currRoomX + 1] == 21 || 
				game.floor[game.currRoomY][game.currRoomX + 1] == 22):
					$TileMap.set_cell(0, Vector2(7, 0), 25, Vector2i(0, 0))
			if(game.currRoomX - 1 >= 0):
				if(game.floor[game.currRoomY][game.currRoomX - 1] == 2 ||
				game.floor[game.currRoomY][game.currRoomX - 1] == 21 || 
				game.floor[game.currRoomY][game.currRoomX - 1] == 22):
					$TileMap.set_cell(0, Vector2(-9, 0), 26, Vector2i(0, 0))
		elif(game.floor_number == 2):
			if(game.currRoomY - 1 >= 0):
				if(game.floor[game.currRoomY - 1][game.currRoomX] == 2 ||
				game.floor[game.currRoomY - 1][game.currRoomX] == 21 || 
				game.floor[game.currRoomY - 1][game.currRoomX] == 22):
					$TileMap.set_cell(0, Vector2(-1, -4), 61, Vector2i(0, 0))
			if(game.currRoomY + 1 <= 5):
				if(game.floor[game.currRoomY + 1][game.currRoomX] == 2 ||
				game.floor[game.currRoomY + 1][game.currRoomX] == 21 || 
				game.floor[game.currRoomY + 1][game.currRoomX] == 22):
					$TileMap.set_cell(0, Vector2(-1, 4), 62, Vector2i(0, 0))
			if(game.currRoomX + 1 <= 5):
				if(game.floor[game.currRoomY][game.currRoomX + 1] == 2 ||
				game.floor[game.currRoomY][game.currRoomX + 1] == 21 || 
				game.floor[game.currRoomY][game.currRoomX + 1] == 22):
					$TileMap.set_cell(0, Vector2(7, 0), 63, Vector2i(0, 0))
			if(game.currRoomX - 1 >= 0):
				if(game.floor[game.currRoomY][game.currRoomX - 1] == 2 ||
				game.floor[game.currRoomY][game.currRoomX - 1] == 21 || 
				game.floor[game.currRoomY][game.currRoomX - 1] == 22):
					$TileMap.set_cell(0, Vector2(-9, 0), 64, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if(game.currRoomY - 1 >= 0):
				if(game.floor[game.currRoomY - 1][game.currRoomX] == 2 ||
				game.floor[game.currRoomY - 1][game.currRoomX] == 21 || 
				game.floor[game.currRoomY - 1][game.currRoomX] == 22):
					$TileMap.set_cell(0, Vector2(-1, -4), 78, Vector2i(0, 0))
			if(game.currRoomY + 1 <= 5):
				if(game.floor[game.currRoomY + 1][game.currRoomX] == 2 ||
				game.floor[game.currRoomY + 1][game.currRoomX] == 21 || 
				game.floor[game.currRoomY + 1][game.currRoomX] == 22):
					$TileMap.set_cell(0, Vector2(-1, 4), 79, Vector2i(0, 0))
			if(game.currRoomX + 1 <= 5):
				if(game.floor[game.currRoomY][game.currRoomX + 1] == 2 ||
				game.floor[game.currRoomY][game.currRoomX + 1] == 21 || 
				game.floor[game.currRoomY][game.currRoomX + 1] == 22):
					$TileMap.set_cell(0, Vector2(7, 0), 80, Vector2i(0, 0))
			if(game.currRoomX - 1 >= 0):
				if(game.floor[game.currRoomY][game.currRoomX - 1] == 2 ||
				game.floor[game.currRoomY][game.currRoomX - 1] == 21 || 
				game.floor[game.currRoomY][game.currRoomX - 1] == 22):
					$TileMap.set_cell(0, Vector2(-9, 0), 81, Vector2i(0, 0))
		
		#boss zewnatrz
		if(game.floor_number == 1):
			if(game.currRoomY - 1 >= 0):
				if(game.floor[game.currRoomY - 1][game.currRoomX] == 4 
				|| game.floor[game.currRoomY - 1][game.currRoomX] == 9):
					$TileMap.set_cell(0, Vector2(-1, -4), 31, Vector2i(0, 0))
			if(game.currRoomY + 1 <= 5):
				if(game.floor[game.currRoomY + 1][game.currRoomX] == 4 
				|| game.floor[game.currRoomY + 1][game.currRoomX] == 9):
					$TileMap.set_cell(0, Vector2(-1, 4), 32, Vector2i(0, 0))
			if(game.currRoomX + 1 <= 5):
				if(game.floor[game.currRoomY][game.currRoomX + 1] == 4 
				|| game.floor[game.currRoomY][game.currRoomX + 1] == 9):
					$TileMap.set_cell(0, Vector2(7, 0), 34, Vector2i(0, 0))
			if(game.currRoomX - 1 >= 0):
				if(game.floor[game.currRoomY][game.currRoomX - 1] == 4 
				|| game.floor[game.currRoomY][game.currRoomX - 1] == 9):
					$TileMap.set_cell(0, Vector2(-9, 0), 33, Vector2i(0, 0))
		elif(game.floor_number == 2):
			if(game.currRoomY - 1 >= 0):
				if(game.floor[game.currRoomY - 1][game.currRoomX] == 4 
				|| game.floor[game.currRoomY - 1][game.currRoomX] == 9):
					$TileMap.set_cell(0, Vector2(-1, -4), 53, Vector2i(0, 0))
			if(game.currRoomY + 1 <= 5):
				if(game.floor[game.currRoomY + 1][game.currRoomX] == 4 
				|| game.floor[game.currRoomY + 1][game.currRoomX] == 9):
					$TileMap.set_cell(0, Vector2(-1, 4), 54, Vector2i(0, 0))
			if(game.currRoomX + 1 <= 5):
				if(game.floor[game.currRoomY][game.currRoomX + 1] == 4 
				|| game.floor[game.currRoomY][game.currRoomX + 1] == 9):
					$TileMap.set_cell(0, Vector2(7, 0), 55, Vector2i(0, 0))
			if(game.currRoomX - 1 >= 0):
				if(game.floor[game.currRoomY][game.currRoomX - 1] == 4 
				|| game.floor[game.currRoomY][game.currRoomX - 1] == 9):
					$TileMap.set_cell(0, Vector2(-9, 0), 56, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if(game.currRoomY - 1 >= 0):
				if(game.floor[game.currRoomY - 1][game.currRoomX] == 4 
				|| game.floor[game.currRoomY - 1][game.currRoomX] == 9):
					$TileMap.set_cell(0, Vector2(-1, -4), 70, Vector2i(0, 0))
			if(game.currRoomY + 1 <= 5):
				if(game.floor[game.currRoomY + 1][game.currRoomX] == 4 
				|| game.floor[game.currRoomY + 1][game.currRoomX] == 9):
					$TileMap.set_cell(0, Vector2(-1, 4), 71, Vector2i(0, 0))
			if(game.currRoomX + 1 <= 5):
				if(game.floor[game.currRoomY][game.currRoomX + 1] == 4 
				|| game.floor[game.currRoomY][game.currRoomX + 1] == 9):
					$TileMap.set_cell(0, Vector2(7, 0), 72, Vector2i(0, 0))
			if(game.currRoomX - 1 >= 0):
				if(game.floor[game.currRoomY][game.currRoomX - 1] == 4 
				|| game.floor[game.currRoomY][game.currRoomX - 1] == 9):
					$TileMap.set_cell(0, Vector2(-9, 0), 73, Vector2i(0, 0))
		
		#boss wewnatrz
		if(game.floor_number == 1):
			if(game.floor[game.currRoomY][game.currRoomX] == 4 || game.floor[game.currRoomY][game.currRoomX] == 9):
				if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 3):		#gora
					$TileMap.set_cell(0, Vector2(-1, -4), 43, Vector2i(0, 0)) 	
				if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 2):	 	#dol
					$TileMap.set_cell(0, Vector2(-1, 4), 44, Vector2i(0, 0))
				if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 4):	 	#lewo
					$TileMap.set_cell(0, Vector2(-9, 0), 45, Vector2i(0, 0))
				if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 5):		 	#prawo
					$TileMap.set_cell(0, Vector2(7, 0), 46, Vector2i(0, 0))
		elif(game.floor_number == 2):
			if(game.floor[game.currRoomY][game.currRoomX] == 4 || game.floor[game.currRoomY][game.currRoomX] == 9):if(game.floor[game.currRoomY][game.currRoomX] == 4 || game.floor[game.currRoomY][game.currRoomX] == 9):
				if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 49):		#gora
					$TileMap.set_cell(0, Vector2(-1, -4), 57, Vector2i(0, 0)) 	
				if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 50):	 	#dol
					$TileMap.set_cell(0, Vector2(-1, 4), 58, Vector2i(0, 0))
				if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 52):	 	#lewo
					$TileMap.set_cell(0, Vector2(-9, 0), 60, Vector2i(0, 0))
				if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 51):		 	#prawo
					$TileMap.set_cell(0, Vector2(7, 0), 59, Vector2i(0, 0))
		elif(game.floor_number == 3):
			if(game.floor[game.currRoomY][game.currRoomX] == 4 || game.floor[game.currRoomY][game.currRoomX] == 9):
				if($TileMap.get_cell_source_id(0, Vector2(-1, -4)) == 65):		#gora
					$TileMap.set_cell(0, Vector2(-1, -4), 74, Vector2i(0, 0)) 	
				if($TileMap.get_cell_source_id(0, Vector2(-1, 4)) == 66):	 	#dol
					$TileMap.set_cell(0, Vector2(-1, 4), 75, Vector2i(0, 0))
				if($TileMap.get_cell_source_id(0, Vector2(-9, 0)) == 69):	 	#lewo
					$TileMap.set_cell(0, Vector2(-9, 0), 77, Vector2i(0, 0))
				if($TileMap.get_cell_source_id(0, Vector2(7, 0)) == 68):		 	#prawo
					$TileMap.set_cell(0, Vector2(7, 0), 76, Vector2i(0, 0))

			
func npc_spawn(room_number):
	var filepath = "res://npcs_layout/" + str(room_number) + ".txt"
	var file = FileAccess.open(filepath, FileAccess.READ)
	var j = 0
	if file == null:
		return
	while(!file.eof_reached()):
		var i = 0
		var line = file.get_line()
		while(i < line.length()):
			match line[i]:
				'2':
					if(!current_user_data.load_map):
						vendor = vendor_scene.instantiate()
						vendor.global_position = Vector2((i-9) * 32, (j-6) * 32)
						add_child(vendor)
				'3':
					enemy = enemy_scene.instantiate()
					enemy.global_position = Vector2((i-9) * 32, (j-6) * 32)
					add_child(enemy)
				'4':
					enemy1 = enemy1_scene.instantiate()
					enemy1.global_position = Vector2((i-9) * 32, (j-6) * 32)
					add_child(enemy1)
				'5':
					necromorph = necromorph_scene.instantiate()
					necromorph.global_position = Vector2((i-9) * 32, (j-6) * 32)
					add_child(necromorph)
				'6':
					if(randi_range(1,6) == 1):
						chest = chest_scene.instantiate()
						chest.global_position = Vector2((i-9) * 32, (j-6) * 32)
						add_child(chest)
				'7':
					artorias = boss_scene.instantiate()
					artorias.global_position = Vector2((i-9) * 32, (j-6) * 32)
					add_child(artorias)
				'8':
					barbarian = barbarian_scene.instantiate()
					barbarian.global_position = Vector2((i-9) * 32, (j-6) * 32)
					add_child(barbarian)
			i += 1
		j += 1
	
func room_generate(room_number):
	var filepath = "res://rooms_layout/" + str(room_number) + ".txt"
	var file = FileAccess.open(filepath, FileAccess.READ)
	var j = 0
	if file == null:
		return
	while(!file.eof_reached()):
		var i = 0
		var line = file.get_line()
		while(i < line.length()):
			match line[i]:
				'0':		#gray brick block
					if(game.floor_number == 1):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 1, Vector2i(0, 0))
					elif(game.floor_number == 3):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 47, Vector2i(0, 0))
					elif(game.floor_number == 2):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 48, Vector2i(0, 0))
				'1':		#black background
					$TileMap.set_cell(0, Vector2(i-10, j-6), 0, Vector2i(0, 0))
				'3':		#bottom doors
					if(game.floor_number == 1):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 2, Vector2i(0, 0))
					elif(game.floor_number == 3):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 66, Vector2i(0, 0))
					elif(game.floor_number == 2):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 50, Vector2i(0, 0))
				'4':		#top doors
					if(game.floor_number == 1):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 3, Vector2i(0, 0))
					elif(game.floor_number == 3):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 65, Vector2i(0, 0))
					elif(game.floor_number == 2):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 49, Vector2i(0, 0))
				'5':		#right doors
					if(game.floor_number == 1):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 4, Vector2i(0, 0))
					elif(game.floor_number == 3):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 69, Vector2i(0, 0))
					elif(game.floor_number == 2):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 52, Vector2i(0, 0))
				'6':		#left doors
					if(game.floor_number == 1):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 5, Vector2i(0, 0))
					elif(game.floor_number == 3):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 68, Vector2i(0, 0))
					elif(game.floor_number == 2):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 51, Vector2i(0, 0))
				'A':		#left vendors rug
					if(current_user_data.load_map == false):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 12, Vector2i(0, 0))
					else:
						$TileMap.set_cell(0, Vector2(i-10, j-6), 0, Vector2i(0, 0))
				'B':		#middle vendors rug 1
					if(current_user_data.load_map == false):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 13, Vector2i(0, 0))
					else:
						$TileMap.set_cell(0, Vector2(i-10, j-6), 0, Vector2i(0, 0))
				'C':		#middle vendors rug 2
					if(current_user_data.load_map == false):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 14, Vector2i(0, 0))
					else:
						$TileMap.set_cell(0, Vector2(i-10, j-6), 0, Vector2i(0, 0))
				'D':		#middle  vendors rug 3
					if(current_user_data.load_map == false):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 15, Vector2i(0, 0))
					else:
						$TileMap.set_cell(0, Vector2(i-10, j-6), 0, Vector2i(0, 0))
				'E':		#right vendors rug
					if(current_user_data.load_map == false):
						$TileMap.set_cell(0, Vector2(i-10, j-6), 16, Vector2i(0, 0))
					else:
						$TileMap.set_cell(0, Vector2(i-10, j-6), 0, Vector2i(0, 0))
				'F':		#left table 1
					$TileMap.set_cell(0, Vector2(i-10, j-6), 18, Vector2i(0, 0))
					create_collision(i,j, false, 30, 15, 1)
				'G':		#left table 2
					$TileMap.set_cell(0, Vector2(i-10, j-6), 19, Vector2i(0, 0))
					create_collision(i,j, false, 30, 15, 1)
				'H':		#right table 1
					$TileMap.set_cell(0, Vector2(i-10, j-6), 20, Vector2i(0, 0))
					create_collision(i,j, true, 30, 15, 1)
				'I':		#right table 2
					$TileMap.set_cell(0, Vector2(i-10, j-6), 21, Vector2i(0, 0))
					create_collision(i,j, true, 30, 15, 1)
				'J':		#stairs
					$TileMap.set_cell(0, Vector2(i-10, j-6), 11, Vector2i(0, 0))
				'K':		#pot
					$TileMap.set_cell(0, Vector2(i-10, j-6), 24, Vector2i(0, 0))
					create_collision(i,j, true, 20, 28, 0)
				'L':		#beczka
					$TileMap.set_cell(0, Vector2(i-10, j-6), 67, Vector2i(0, 0))
				'M':		#pudlo
					$TileMap.set_cell(0, Vector2(i-10, j-6), 92, Vector2i(0, 0))
				'N':		#zelazna dziewica
					$TileMap.set_cell(0, Vector2(i-10, j-6), 115, Vector2i(0, 0))
					create_collision(i,j, true, 20, 32, 0)
				'O':		#dyby
					$TileMap.set_cell(0, Vector2(i-10, j-6), 116, Vector2i(0, 0))
				'P':		#bronie 1
					$TileMap.set_cell(0, Vector2(i-10, j-6), 117, Vector2i(0, 0))
				'R':		#bronie 2
					$TileMap.set_cell(0, Vector2(i-10, j-6), 118, Vector2i(0, 0))
				'S':		#swiecznik
					$TileMap.set_cell(0, Vector2(i-10, j-6), 119, Vector2i(0, 0))
					create_collision(i,j, true, 20, 27, 2)
			i += 1
		j += 1

func item_spawn(room_number):
	if(current_user_data.load_map == false):
		var filepath = "res://items_layout/" + str(room_number) + ".txt"
		var file = FileAccess.open(filepath, FileAccess.READ)
		var j = 0
		if file == null:
			return
		while(!file.eof_reached()):
			var i = 0
			var line = file.get_line()
			var present_items = []
			while(i < line.length()):
				match line[i]:
					'x':
						var rand_item = randi_range(2,12)
						var counter = 0
						while(present_items.size() != 0 && counter < 4):
							for curr_item in present_items:
								if(rand_item == curr_item):
									rand_item = randi_range(2,12)
								else:
									counter += 1
						match rand_item:
							2:
								var belt = belt_scene.instantiate()
								single_item_spawn(belt, i, j, room_number)
							3:
								var heart_con = heart_container_scene.instantiate()
								single_item_spawn(heart_con, i, j, room_number)
							4:
								var shoes = shoes_scene.instantiate()
								single_item_spawn(shoes, i, j, room_number)
							5:
								var adrenaline = adrenaline_scene.instantiate()
								single_item_spawn(adrenaline, i, j, room_number)
							6:
								var berserker_armor = berserker_armor_scene.instantiate()
								single_item_spawn(berserker_armor, i, j, room_number)
							7:
								var chainmail = chainmail_scene.instantiate()
								single_item_spawn(chainmail, i, j, room_number)
							8:
								var dice = dice_scene.instantiate()
								single_item_spawn(dice, i, j, room_number)
							9:
								var hunters_coat = hunters_coat_scene.instantiate()
								single_item_spawn(hunters_coat, i, j, room_number)
							10:
								var morphine = morphine_scene.instantiate()
								single_item_spawn(morphine, i, j, room_number)
							11:
								var small_heart = small_heart_scene.instantiate()
								single_item_spawn(small_heart, i, j, room_number)
							12:
								var visier = visier_scene.instantiate()
								single_item_spawn(visier, i, j, room_number)
						present_items.append(rand_item)
					'2':
						var belt = belt_scene.instantiate()
						single_item_spawn(belt, i, j, room_number)
					'3':
						var heart_con = heart_container_scene.instantiate()
						single_item_spawn(heart_con, i, j, room_number)
					'4':
						var shoes = shoes_scene.instantiate()
						single_item_spawn(shoes, i, j, room_number)
				i += 1
			j += 1
	else:
		single_item_spawn(vendor_note, 9, 5, room_number)
		
		

func single_item_spawn(item, i, j, room_number):
	item.position = Vector2((i-9) * 32, (j-6) * 32)
	if (room_number == 2 || room_number == 21 || room_number == 22):
		item.price = randi_range(5,15)
		add_child(item) 
		item.show_price()

func set_doors(up, down, left, right):
	if not up:
		if(game.floor_number == 1):		#gora
			$TileMap.set_cell(0, Vector2(-1, -4), 1, Vector2i(0, 0))
		elif(game.floor_number == 3):
			$TileMap.set_cell(0, Vector2(-1, -4), 47, Vector2i(0, 0))
		elif(game.floor_number == 2):
			$TileMap.set_cell(0, Vector2(-1, -4), 48, Vector2i(0, 0))
	if not down:
		if(game.floor_number == 1):		#dol
			$TileMap.set_cell(0, Vector2(-1, 4), 1, Vector2i(0, 0))
		elif(game.floor_number == 3):
			$TileMap.set_cell(0, Vector2(-1, 4), 47, Vector2i(0, 0))
		elif(game.floor_number == 2):
			$TileMap.set_cell(0, Vector2(-1, 4), 48, Vector2i(0, 0))
	if not right:
		if(game.floor_number == 1):		#prawo
			$TileMap.set_cell(0, Vector2(7, 0), 1, Vector2i(0, 0))
		elif(game.floor_number == 3):
			$TileMap.set_cell(0, Vector2(7, 0), 47, Vector2i(0, 0))
		elif(game.floor_number == 2):
			$TileMap.set_cell(0, Vector2(7, 0), 48, Vector2i(0, 0))
	if not left:
		if(game.floor_number == 1):		#lewo
			$TileMap.set_cell(0, Vector2(-9, 0), 1, Vector2i(0, 0))
		elif(game.floor_number == 3):
			$TileMap.set_cell(0, Vector2(-9, 0), 47, Vector2i(0, 0))
		elif(game.floor_number == 2):
			$TileMap.set_cell(0, Vector2(-9, 0), 48, Vector2i(0, 0))

func _on_top_door_body_entered(body: Node2D) -> void:
	if body is Player && !body.get_node("CollisionShape2D").disabled:
		game.change_room(0, -1)
	if body.is_in_group("projectile"):
		body.queue_free()
func _on_bottom_door_body_entered(body: Node2D) -> void:
	if body is Player && !body.get_node("CollisionShape2D").disabled:
		game.change_room(0, 1)
	if body.is_in_group("projectile"):
		body.queue_free()
func _on_left_door_body_entered(body: Node2D) -> void:
	if body is Player && !body.get_node("CollisionShape2D").disabled:
		game.change_room(-1, 0)
	if body.is_in_group("projectile"):
		body.queue_free()
func _on_right_door_body_entered(body: Node2D) -> void:
	if body is Player && !body.get_node("CollisionShape2D").disabled:
		game.change_room(1, 0)
	if body.is_in_group("projectile"):
		body.queue_free()

func _on_stairs_body_entered(body: Node2D) -> void:
	if body is Player && !body.get_node("CollisionShape2D").disabled && !stairs.disabled:
		current_user_data.load_map = false
		if(game.floor_number < 3):
			game.reset_map = true
		if(game.floor_number == 3):
			current_user_data.load_map = false
			current_user_data.save_map = false
			current_user_data.dead = true
			current_user_data.curr_visited_floor = [
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0],
				[0, 0, 0, 0, 0, 0]
			]
			get_tree().change_scene_to_file("res://scenes/Menus/menu_gameover.tscn")
		stairs.disabled = true

func create_collision(i, j, right, size_x, size_y, type):
	var body = StaticBody2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(size_x, size_y)
	#shape.size = Vector2(32, 32)
	
	var collision = CollisionShape2D.new()
	collision.set_shape(shape)
	
	body.global_position = Vector2((i-9)*32, (j-6)*32)
	if(type == 1):
		if(right):
			body.global_position.x -= 0.5
		else:
			body.global_position.x += 1.5
		body.global_position.y -= 3.5
	elif(type == 2):
		body.global_position.y += 1.7
		
	body.add_child(collision)
	add_child(body)
	
	body.add_to_group("navigation")
