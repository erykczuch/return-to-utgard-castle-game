extends CharacterBody2D
class_name Necromorph
var coin_scene := preload("res://scenes/Items/coin.tscn")
var heart_scene := preload("res://scenes/Items/big_heart.tscn")

@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
@onready var deal_dmg_timer = $DealDmgTimer
@onready var immunity_timer = $ImmunityTimer
@onready var healing_timer = $healingTimer
@onready var sprite = $AnimatedSprite2D
@onready var health_bar_back = $health_bar_background
@onready var health_bar =$health_bar
@onready var paralyse_timer = $ParalyseTimer

@onready var nav_agent = $NavigationAgent2D
@onready var walking_sound_timer = $WalkingSoundTimer

var health_bar_length = 18 
var SPEED = 30.0
const dmg_time = 0.8
var immunity_time = 0.35
var immune = false
var curr_immunity_time = 0
const dmg = 2
var max_health = 10
var health = 10
var animation_timer = 10
var is_dead = false

var knockback_force := 200.0
var knockback_decay := 800.0
var knockback_velocity := Vector2.ZERO

var paralysis = false
var input_vector = Vector2.ZERO

func _ready() -> void:

	immunity_timer.wait_time = immunity_time
	immunity_timer.timeout.connect(_on_immunity_timer_timeout)
	
	deal_dmg_timer.wait_time = dmg_time
	deal_dmg_timer.timeout.connect(_on_deal_dmg_timer_timeout)

	if player.items_effects[3]==1:
		$health_bar_background.visible = true
		$health_bar.visible = true
	else:
		$health_bar_background.visible = false
		$health_bar.visible = false

func _physics_process(delta: float) -> void:
	# ... (twoja istniejąca logika ruchu bez zmian) ...

	if immune:
		curr_immunity_time += delta
		if animation_timer % 5 == 0:
			$AnimatedSprite2D.modulate = Color(1.0, 0.0, lerp(0.0, 1.0, curr_immunity_time/immunity_time), 1.0)
			animation_timer = 0
		animation_timer += 1
	else:
		$AnimatedSprite2D.modulate = Color(1.0, 1.0, 1.0, 1.0)
		
	var next_pos = nav_agent.get_next_path_position()
	input_vector = global_position.direction_to(next_pos).normalized()
		
	if !paralysis:
		if knockback_velocity.length() > 1:
			velocity = knockback_velocity
			knockback_velocity = knockback_velocity.move_toward(
			Vector2.ZERO,
			knockback_decay * delta
		)
		else:
			velocity = input_vector * SPEED
		move_and_slide()

func _on_body_entered(body):
	if body is Player:
		body.enemy_type = 6
		body.takeDamage(dmg)
		deal_dmg_timer.start()

func _on_deal_dmg_timer_timeout() -> void:
	player.takeDamage(dmg)

func _on_body_exited(body):
	if body is Player:
		deal_dmg_timer.stop()

func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int):
	if area.is_in_group("player_weapon"):
		var path 
		var rand = randi_range(0, 4)
		match rand:
			0:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh.mp3"
			1:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh1.mp3"
			2:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh2.mp3"
			3:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh3.mp3"
			4:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh4.mp3"
				
		Soundbox_auto.playsound_multiple(path)
		take_dmg(player.total_dmg)

var count = 0
func take_dmg(dmg):
	health -= dmg
	health_bar.size.x = health_bar_length * health/max_health
	
	var dir = (global_position - player.global_position).normalized()
	knockback_velocity = dir * knockback_force
	
	if player.items_effects[1] == 1:
		count += 1
		if count == 2:
			SPEED = 0
	if player.items_effects[0] == 1:
		SPEED = 15
	
	if !immune:
		immune = true
		immunity_timer.start()
	
	# Restart timera leczenia (zaczynamy od zera po otrzymaniu obrażeń)
	if healing_timer:
		healing_timer.start()
	
	if health <= 0:
		die()

func _on_healing_timer_timeout():
	if health < max_health:
		health += 1
	else:
		healing_timer.stop()
	health_bar.size.x = health_bar_length * health/max_health
	print("leczenie")

func _on_immunity_timer_timeout():
	curr_immunity_time = 0
	immune = false

func die():
	is_dead = true
	var rand = randi_range(1,2)
	var path
	match rand:
		1:
			path = "res://assets/SFX-Music/entity/enemies/death/monster_scream_very_deep.mp3"
		2:
			path = "res://assets/SFX-Music/entity/enemies/death/monster_scream_deep.mp3"
	Soundbox_auto.playsound_multiple(path)
	if randf() < 0.1:
		var heart = heart_scene.instantiate()
		heart.position = position
		get_parent().add_child(heart)
	elif randf() < 0.5:
		var coin = coin_scene.instantiate()
		coin.position = position
		get_parent().add_child(coin)
	Stats_auto.enemy_kill[2] += 1
	call_deferred("_safe_free")

func _safe_free():
	queue_free()

func _on_paralyse_timer_timeout() -> void:
	paralysis = false

func _on_navigation_timer_timeout() -> void:
	nav_agent.target_position = player.global_position

func _on_walking_sound_timer_timeout() -> void:
	if(input_vector != Vector2.ZERO):
		var rand = randi_range(1,8)
		var path = "res://assets/SFX-Music/entity/enemies/walking/walking_heavy/" + str(rand) + ".mp3"
		Soundbox_auto.playsound_multiple(path)
	walking_sound_timer.start()
