extends Control

@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
@onready var bar_health = $Boss_health
var bar_health_size = 486
@onready var bar_back = $boss_healthbar_background
@onready var hearts = [$half_heart1,$Heart1,$half_heart2, $Heart2,$half_heart3, $Heart3, 
$half_heart4,$Heart4,$half_heart5, $Heart5,$half_heart6, $Heart6]
@onready var empty_hearts = [$Empty_heart1,$Empty_heart2,$Empty_heart3,$Empty_heart4,$Empty_heart5, $Empty_heart6]
@onready var coins = $Coins
@onready var coin_amount = $Coins/CoinAmount
@onready var armor_amount = $Armor/ArmorAmount
@onready var sprite = $Active_Item
@onready var active_usage = $Active_Item/Active_Item_usage
@onready var fps_counter = $FPSCounter
@onready var Direction_projectile = $Direction_projectile
@onready var weapon_sprite = $Weapon
@onready var spell_sprite = $Spell
var counter_reload = 0.75
var shown_fps = -1 # -1 - false, 1 - true
#@onready var tilemap = $TileMap

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#print(minimap_room.global_position)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in range(len(hearts)):
		hearts[i].visible = player.health > i
	for i in range(len(empty_hearts)):
		empty_hearts[i].visible = player.max_health > i*2
		
	coin_amount.text = "x" + str(player.coins)
	armor_amount.text = str(player.armor)
	
	if (player.active_item_usage!=0):
		active_usage.text = str(player.active_item_usage)
	else:
		active_usage.text = ""
	
	if player.active_item_id == 1:
		sprite.texture = preload("res://assets/Items/morphine.png")
	elif player.active_item_id == 2:
		sprite.texture =preload("res://assets/Items/Dice.png")
	else:
		sprite.texture = null
	
	if get_parent().floor[get_parent().currRoomY][get_parent().currRoomX] == 9:
		bar_health.visible = true
		bar_back.visible = true
		bar_health.size.x = bar_health_size * player.boss_health/50
	else:
		bar_health.visible = false
		bar_back.visible = false
	
	if(get_parent().minimap_start):
		var y = 0 
		for f in get_parent().floor:
			var x = 0
			for r in f:
				#print(get_parent().floorRooms)
				#print(get_parent().visited_floor)
				#print("visited ", get_parent().floorRooms.visited)
				#print("y ", y, "   x ", x)
				if((get_parent().floorRooms[y][x] != null) && (get_parent().floorRooms[y][x].visited)):
					if(get_parent().floor[y][x] != 2 || get_parent().floor[y][x] != 3 
					|| get_parent().floor[y][x] != 4):
						$TileMap.set_cell(-1, Vector2(x-3, y-3), 0, Vector2i(0, 0))
						
					if(y-1 >= 0 && get_parent().floor[y-1][x] != 0 && !get_parent().floorRooms[y-1][x].visited):
						$TileMap.set_cell(-1, Vector2(x-3, y-4), 4, Vector2i(0, 0))
						if(get_parent().floor[y-1][x] == 2 || get_parent().floor[y-1][x] == 21 || get_parent().floor[y-1][x] == 22):
							$TileMap.set_cell(-1, Vector2(x-3, y-4), 5, Vector2i(0, 0))
						if(get_parent().floor[y-1][x] == 4 || get_parent().floor[y-1][x] == 9):
							$TileMap.set_cell(-1, Vector2(x-3, y-4), 6, Vector2i(0, 0))
							
					if(y+1 <= 5 && get_parent().floor[y+1][x] != 0 && !get_parent().floorRooms[y+1][x].visited):
						$TileMap.set_cell(-1, Vector2(x-3, y-2), 4, Vector2i(0, 0))
						if(get_parent().floor[y+1][x] == 2 || get_parent().floor[y+1][x] == 21 || get_parent().floor[y+1][x] == 22):
							$TileMap.set_cell(-1, Vector2(x-3, y-2), 5, Vector2i(0, 0))
						if(get_parent().floor[y+1][x] == 4 || get_parent().floor[y+1][x] == 9):
							$TileMap.set_cell(-1, Vector2(x-3, y-2), 6, Vector2i(0, 0))
							
					if(x-1 >= 0 && get_parent().floor[y][x-1] != 0 && !get_parent().floorRooms[y][x-1].visited):
						$TileMap.set_cell(-1, Vector2(x-4, y-3), 4, Vector2i(0, 0))
						if(get_parent().floor[y][x-1] == 2 || get_parent().floor[y][x-1] == 21 || get_parent().floor[y][x-1] == 22):
							$TileMap.set_cell(-1, Vector2(x-4, y-3), 5, Vector2i(0, 0))
						if(get_parent().floor[y][x-1] == 4 || get_parent().floor[y][x-1] == 9):
							$TileMap.set_cell(-1, Vector2(x-4, y-3), 6, Vector2i(0, 0))
							
					if(x+1 <= 5 && get_parent().floor[y][x+1] != 0 && !get_parent().floorRooms[y][x+1].visited):
						$TileMap.set_cell(-1, Vector2(x-2, y-3), 4, Vector2i(0, 0))
						if(get_parent().floor[y][x+1] == 2 || get_parent().floor[y][x+1] == 21 || get_parent().floor[y][x+1] == 22):
							$TileMap.set_cell(-1, Vector2(x-2, y-3), 5, Vector2i(0, 0))
						if(get_parent().floor[y][x+1] == 4 || get_parent().floor[y][x+1] == 9):
							$TileMap.set_cell(-1, Vector2(x-2, y-3), 6, Vector2i(0, 0))
						
					match get_parent().floor[y][x]:
						2:
							$TileMap.set_cell(-1, Vector2(x-3, y-3), 2, Vector2i(0, 0))
						3:
							$TileMap.set_cell(-1, Vector2(x-3, y-3), 0, Vector2i(0, 0))
							#$TileMap.set_cell(-1, Vector2(x-3, y-3), 3, Vector2i(0, 0))
						4:
							$TileMap.set_cell(-1, Vector2(x-3, y-3), 1, Vector2i(0, 0))
						9:
							$TileMap.set_cell(-1, Vector2(x-3, y-3), 1, Vector2i(0, 0))
						21:
							$TileMap.set_cell(-1, Vector2(x-3, y-3), 2, Vector2i(0, 0))
						22:
							$TileMap.set_cell(-1, Vector2(x-3, y-3), 2, Vector2i(0, 0))
				
				$TileMap.set_cell(-1, Vector2(get_parent().currRoomX -3, get_parent().currRoomY -3),
				3, Vector2i(0, 0))
				x += 1
			y += 1
	
	if(get_parent().reset_minimap):
		get_parent().reset_minimap = false
		$TileMap.clear()
			
	weapon_sprite.rotation = PI/2
	if player.weapon == 1 && player.melee_type == 0:
		weapon_sprite.texture=preload("res://assets/Weapons/zweihander.png")
		spell_sprite.visible = false 
	elif player.weapon == 1 && player.melee_type == 1:
		weapon_sprite.texture=preload("res://assets/Weapons/dagger.png")
		spell_sprite.visible = false
		weapon_sprite.rotation = 0
	elif player.weapon == 2:
		spell_sprite.visible = true 
		weapon_sprite.texture=preload("res://assets/Weapons/wand.png")
		match player.projectile_type:
			0:
				spell_sprite.texture=preload("res://assets/Weapons/fireball/fireball_1.png")
				spell_sprite.flip_h = true
			1:
				spell_sprite.texture=preload("res://assets/Weapons/magic_bolt/magic_bolt.png")
			2:
				spell_sprite.texture=preload("res://assets/Weapons/lighting_strike/flying/l_s1.png")
	
	Direction_projectile.rotation=player.direction.angle()
	
	if Input.is_action_just_pressed("show_fps"):
		shown_fps = -shown_fps
			
	if(shown_fps == 1):
		fps_counter.text = "fps: " + str(Engine.get_frames_per_second())
	else:
		fps_counter.text = ""
	#licznik czasu reloada
	var reload_help = player.weapon_timer.wait_time - player.weapon_timer.time_left
	if reload_help == 0:
		for i in range (-4, 4):
			$TileMap2.set_cell(-1, Vector2(i,-1), 7, Vector2i(0, 0))
	else:
		for i in range (-4, 4):
			$TileMap2.set_cell(-1, Vector2(i,-1), 0, Vector2i(0, 0))
	
	
	if(reload_help > 0):
		$TileMap2.set_cell(-1, Vector2(-4,-1), 7, Vector2i(0, 0))
		if(reload_help >= 2*player.weapon_timer.wait_time/8):
			$TileMap2.set_cell(-1, Vector2(-3,-1), 7, Vector2i(0, 0))
			if(reload_help >= 3*player.weapon_timer.wait_time/8):
				$TileMap2.set_cell(-1, Vector2(-2,-1), 7, Vector2i(0, 0))
				if(reload_help >= 4*player.weapon_timer.wait_time/8):
					$TileMap2.set_cell(-1, Vector2(-1,-1), 7, Vector2i(0, 0))
					if(reload_help >= 5*player.weapon_timer.wait_time/8):
						$TileMap2.set_cell(-1, Vector2(0,-1), 7, Vector2i(0, 0))
						if(reload_help >= 6*player.weapon_timer.wait_time/8):
							$TileMap2.set_cell(-1, Vector2(1,-1), 7, Vector2i(0, 0))
							if(reload_help >= 7*player.weapon_timer.wait_time/8):
								$TileMap2.set_cell(-1, Vector2(2,-1), 7, Vector2i(0, 0))
								if(reload_help >= 8*player.weapon_timer.wait_time/8):
									$TileMap2.set_cell(-1, Vector2(3,-1), 7, Vector2i(0, 0))
