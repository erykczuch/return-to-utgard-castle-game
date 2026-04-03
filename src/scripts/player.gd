extends CharacterBody2D
class_name Player

var total_dmg = 2 #domyślnie 2
var max_max_health = 12
var max_health = 6
var health = 6 #domyślnie 6

var coins = 0

var max_armor = 50
var armor = 0

var SPEED = 120.0 #domyślnie 120
var immunity_time = 0.75
var immune = false
var curr_immunity_time = 0
var animation_timer = 0

var attacking = false
var weapon = 1 # 1 = broń biała, 2 = różdżka
var melee_type = 0 #0 = miecz, 1 = sztylet
var melee_weapon = 1 # zmiena do modyfikacji łuku przy ataku (żeby sztylet pchał a nie machał)
var weapon_amount = 2 # ilosc broni

var projectile_type = 0		# 0 - fireball, 1 - magic bolt, 2 - lightning strike, 3 - wind push, 4 - total paralysis

var direction = Vector2.RIGHT

var bleed_on = 0
var bleed_dmg = 1
var bleed_count = 0

var enemy_type

@onready var projectile_scene = preload("res://scenes/Weapons/projectile.tscn")

@export var swing_angle := 120.0
@export var swing_time := 0.2

#@export var sword_cooldown := 60  # ile sekund po ataku nie można atakować
var can_attack := true

var weapon_time = 0.75		# czas ile nie mozna atakowac mieczem
var weapon_time2 = 1.2		# czas ile nie mozna atakowac strzala

var is_boss = 0
var boss_health = 50

#itemy
#----------------------------------
var items_effects = [0, 0, 0, 0]
var active_item_id = 0
var active_item = null
var active_item_usage = 0
var morphine = preload("res://scenes/Items/morphine.tscn").instantiate()
var random_item_scene := preload("res://scenes/RandomItem.tscn")
#----------------------------------



@onready var sprite = $AnimatedSprite2D
@onready var immunity_timer = $ImmunityTimer

@onready var sword = $WeaponPivot/Sword
@onready var dagger = $WeaponPivot/Dagger
@onready var melee_weapon_sprite = $WeaponPivot/Sword
@onready var wand = $WeaponPivot/Wand
@onready var weapon_pivot = $WeaponPivot

@onready var weapon_collision: Area2D = $"WeaponPivot/Dagger/WeaponCollision" 
@onready var weapon_shape: CollisionShape2D = $"WeaponPivot/Dagger/WeaponCollision/CollisionShape2D"

@onready var weapon_collision_sword: Area2D = $"WeaponPivot/Sword/WeaponCollision"
@onready var weapon_collision_dagger: Area2D = $"WeaponPivot/Dagger/WeaponCollision"

@onready var weapon_shape_sword: CollisionShape2D = $"WeaponPivot/Sword/WeaponCollision/CollisionShape2D"
@onready var weapon_shape_dagger: CollisionShape2D = $"WeaponPivot/Dagger/WeaponCollision/CollisionShape2D"

@onready var weapon_timer = $WeaponTimer
#@onready var weapon_timer2 = $WeaponTimer2

func _ready() -> void:
	if(current_user_data.load_map && !current_user_data.dead):
		health = current_user_data.player_health
		max_health = current_user_data.player_max_health
		armor = current_user_data.player_armor
		SPEED = current_user_data.player_speed
		total_dmg = current_user_data.player_dmg
		active_item = current_user_data.player_active_item
		active_item_usage = current_user_data.player_active_item_usage
		active_item_id = current_user_data.player_active_item_id
		coins = current_user_data.player_coins
		items_effects = current_user_data.items
	
	add_to_group("player")
	disable_all_weapon_collisions()
	weapon_collision_sword.add_to_group("player_weapon")
	weapon_collision_dagger.add_to_group("player_weapon")
	immunity_timer.wait_time = immunity_time

	weapon_timer.wait_time = weapon_time
	weapon_timer.one_shot = true

	#weapon_collision.monitoring = false
	weapon_shape.disabled = true


func _physics_process(delta: float) -> void:
	if(current_user_data.save_map):
		current_user_data.player_health = health
		current_user_data.player_max_health = max_health
		current_user_data.player_armor = armor
		current_user_data.player_speed = SPEED
		current_user_data.player_dmg = total_dmg
		current_user_data.player_active_item = active_item
		current_user_data.player_active_item_usage = active_item_usage
		current_user_data.player_active_item_id = active_item_id
		current_user_data.player_coins = coins
		current_user_data.items = items_effects
	
	var input_vector = Vector2.ZERO
	
	input_vector.x = Input.get_action_strength("go_right") - Input.get_action_strength("go_left")
	input_vector.y = Input.get_action_strength("go_down") - Input.get_action_strength("go_up")

	if input_vector != Vector2.ZERO:
		input_vector = input_vector.normalized()

	velocity = input_vector * SPEED
	move_and_slide()

	if(input_vector != Vector2.ZERO):
		Soundbox_auto.player_walk_playsound()
	
	# immunity blink
	if immune:
		curr_immunity_time += delta
		if animation_timer % 5 == 0:
			sprite.modulate = Color(
				1,
				lerp(0.0, 1.0, curr_immunity_time / immunity_time),
				lerp(0.0, 1.0, curr_immunity_time / immunity_time),
				1
			)
		animation_timer += 1
	else:
		sprite.modulate = Color.WHITE
	
	direction = get_local_mouse_position()
	if direction != Vector2.ZERO:
		direction = direction.normalized()
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if weapon == 1 && melee_type == 0:
			weapon_time = 0.75
			attack()
		elif weapon == 2:
			fire_projectile()
		elif weapon == 1 && melee_type == 1:
			weapon_time = 0.50
			attack()
	
	if Input.is_action_just_pressed("change_weapon_up"):
		weapon += 1
		if weapon >= weapon_amount+1:
			weapon = 1
	if Input.is_action_just_pressed("change_weapon_down"):
		weapon -= 1
		if weapon <= 0:
			weapon = weapon_amount
	if weapon == 2 or (weapon == 1 && melee_type==0):
		bleed_on = 0
	if weapon == 1 && melee_type==1:
		bleed_on = 1
	if Input.is_action_just_pressed("change_spell"):
		if weapon == 1:
			if melee_type == 0:
				melee_type = 1
				total_dmg -= 1
				melee_weapon = 0
				melee_weapon_sprite = dagger
				weapon_collision = weapon_collision_dagger
				weapon_shape = weapon_shape_dagger
			else:
				melee_type = 0
				total_dmg += 1
				melee_weapon = 1
				melee_weapon_sprite = sword
				weapon_collision = weapon_collision_sword
				weapon_shape = weapon_shape_sword
		elif weapon == 2:
			projectile_type += 1
			if projectile_type >= 3:
				projectile_type = 0
			
	if Input.is_action_just_pressed("money"):
		get_money()
		print("ye")
	if Input.is_action_just_pressed("use_active_item")  && (active_item_id != 0): #uzycie pod spacją
		if active_item_id == 1:
			morphine.use(self)
		elif active_item_id == 2:
			active_item_usage = 0
			active_item_id = 0
			var item = random_item_scene.instantiate()
			item.global_position = global_position + Vector2(0,-30)
			get_parent().add_sibling(item)
			Stats_auto.test_print()
			
	
	#print(self.global_position)
		
func takeDamage(dmg: int) -> void:
	Soundbox_auto.player_hurt_playsound(enemy_type)
	
	if armor > randf() * 100:
		return

	if immune:
		return

	health -= dmg
	immune = true
	immunity_timer.start()

	if health <= 0:
		Stats_auto.deaths+=1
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
		Stats_auto.append_stats()
		get_tree().change_scene_to_file("res://scenes/Menus/menu_gameover.tscn")
		var rand = randi_range(0,20)
		if(rand == 0):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/entity/player/death/lego-yoda-death-sound-effect.mp3")
		else:
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/entity/player/death/taco-bell-bong-sfx.mp3")
		


func _on_immunity_timer_timeout() -> void:
	immune = false
	curr_immunity_time = 0
	animation_timer = 0


func get_base_angle() -> float:
	return atan2(get_local_mouse_position().y, get_local_mouse_position().x)


func attack() -> void:
	if attacking:
		return
	else:
		attacking = true
		if melee_type == 1:
			Soundbox_auto.weapon_playsound(0)
		elif melee_type == 0:
			Soundbox_auto.weapon_playsound(1)
			pass
		
		var base_angle = get_base_angle()
		var start_angle = base_angle - deg_to_rad(swing_angle / 2) * melee_weapon
		var end_angle = base_angle + deg_to_rad(swing_angle / 2) * melee_weapon

		melee_weapon_sprite.visible = true
		weapon_pivot.rotation = start_angle
		#weapon_collision.monitoring = true
		weapon_shape.disabled = false

		var sword_tween = create_tween()
		sword_tween.tween_property(
			weapon_pivot,
			"rotation",
			end_angle,
			swing_time
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

		sword_tween.finished.connect(func():
			melee_weapon_sprite.visible = false
			#weapon_collision.monitoring = false
			#weapon_shape.disabled = true
			attacking = true
			disable_all_weapon_collisions()
			weapon_timer.wait_time = weapon_time
			weapon_timer.start()
		)

func fire_projectile() -> void:
	if attacking:
		return
	else:
		Soundbox_auto.weapon_playsound(2)
		weapon_shape.disabled = true
		weapon_shape_sword.disabled = true
		weapon_shape_dagger.disabled = true
		var base_angle = get_base_angle()
		var start_angle = base_angle + deg_to_rad(swing_angle / 4)
		if(get_local_mouse_position().x < 0):
			start_angle = base_angle - deg_to_rad(swing_angle / 4)
			
		wand.visible = true
		weapon_pivot.rotation = start_angle
		#weapon_shape.disabled = false
		attacking = true

		var wand_tween = create_tween()
		wand_tween.tween_property(
			weapon_pivot,
			"rotation",
			base_angle,
			swing_time
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		
		wand_tween.finished.connect(func():
			match projectile_type:
				0:
					weapon_time = 1.0	#fireball
				1:
					weapon_time = 1.5	#magic_bolt
				2:
					weapon_time = 2.0	#lightning_strike
			
			weapon_timer.wait_time = weapon_time
			weapon_timer.start()
			
			var projectile = projectile_scene.instantiate()
			#projectile.sound_stop = false
			projectile.global_position = global_position
			projectile.direction = direction
			add_sibling(projectile)
			projectile.add_to_group("player_weapon")
					
			var wand1_tween = create_tween()
			weapon_pivot.rotation = base_angle
			wand1_tween.tween_property(
			weapon_pivot,
			"rotation",
			base_angle,
			swing_time
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
			wand1_tween.tween_interval(0.4)
			
			wand1_tween.finished.connect(func():
				wand.visible = false
				#weapon_collision.monitoring = false
				weapon_shape.disabled = true
				
			)
		)
	
func _on_weapon_timer_timeout() -> void:
	attacking = false
	Soundbox_auto.w_sound.stop()

func get_money() -> void:
	coins += 1

func disable_all_weapon_collisions():
	weapon_collision_sword.monitoring = false
	weapon_collision_dagger.monitoring = false
	weapon_shape_sword.disabled = true
	weapon_shape_dagger.disabled = true
