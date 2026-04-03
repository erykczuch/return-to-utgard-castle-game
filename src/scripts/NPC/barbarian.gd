extends CharacterBody2D
class_name Barbarian
var coin_scene := preload("res://scenes/Items/coin.tscn")
var heart_scene := preload("res://scenes/Items/small_heart.tscn")

@onready var pivot: Node2D = $ChainPivot
@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
@onready var deal_dmg_timer = $DealDmgTimer
@onready var immunity_timer = $ImmunityTimer
@onready var bleed_timer = $Bleed_timer
@onready var sprite = $AnimatedSprite2D
@onready var health_bar_back = $health_bar_background
@onready var health_bar =$health_bar
@onready var bleed_icon = $Bleed_icon
@onready var paralyse_timer = $ParalyseTimer

@onready var nav_agent = $NavigationAgent2D
@onready var walking_sound_timer = $WalkingSoundTimer

var health_bar_length = 18 
var SPEED = 50.0  
const dmg_time = 0.8
var immunity_time = 0.35
var immune = false
var curr_immunity_time = 0
const dmg = 1
var max_health = 8
var health = 8
var animation_timer = 10
var is_dead = false

var bleed_time = 1
var bleed_count = 0
var bleed_dmg=0

var ROT_SPEED := 4.0  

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
	
	bleed_timer.wait_time = bleed_time
	bleed_timer.timeout.connect(_on_bleed_timer_timeout)
	bleed_icon.visible = false
	
	if player.items_effects[3]==1:
		$health_bar_background.visible = true
		$health_bar.visible = true
	else:
		$health_bar_background.visible = false
		$health_bar.visible = false


func _physics_process(delta: float) -> void:
	pivot.rotation += ROT_SPEED * -delta

	if immune:
		curr_immunity_time += delta
		if animation_timer%5 == 0:
			$AnimatedSprite2D.modulate = Color(0.5, 0.5, 0.5, 1.0)
			animation_timer = 0
		animation_timer += 	1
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
		body.enemy_type = 7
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
		bleed_dmg = 0
		take_dmg(player.total_dmg)

var count = 0
func take_dmg(dmg):
	health -= dmg
	health_bar.size.x = health_bar_length * health/max_health
	
	if bleed_dmg==0:
		var dir = (global_position - player.global_position).normalized()
		knockback_velocity = dir * knockback_force
	
	if player.items_effects[1] == 1:
		count+=1
		if count==2:
			SPEED = 0
	if player.items_effects[0] == 1:
		SPEED = 15
	
	if player.bleed_on == 1 && bleed_count < 4:
		bleed_icon.visible = true
		bleed_count +=1
		bleed_timer.start()

	if bleed_count == 4:
		bleed_count = 0
		bleed_timer.stop()
		bleed_icon.visible = false

	if !immune:
		immune = true
		immunity_timer.start()
	
	if health <= 0:
		die()

func _on_ChainBladeArea_body_entered(body):
	if body is Player:
		body.enemy_type = 4
		body.takeDamage(1)

func _on_immunity_timer_timeout():
	curr_immunity_time = 0
	immune = false

func die():
	is_dead = true
	var rand = randi_range(1,3)
	var path = "res://assets/SFX-Music/entity/enemies/death/monster_scream" + str(rand) + ".mp3"
	Soundbox_auto.playsound_multiple(path)
	if randf() < 0.1:
		var heart = heart_scene.instantiate()
		heart.position = position
		get_parent().add_child(heart) 
	elif randf() < 0.5:
		var coin = coin_scene.instantiate()
		coin.position = position
		get_parent().add_child(coin) 
	Stats_auto.enemy_kill[4]+=1
	call_deferred("_safe_free")

func _safe_free():
	queue_free()


func _on_bleed_timer_timeout() -> void:
	bleed_dmg=1
	take_dmg(player.bleed_dmg)


func _on_paralyse_timer_timeout() -> void:
	paralysis = false

func _on_navigation_timer_timeout() -> void:
	nav_agent.target_position = player.global_position

func _on_walking_sound_timer_timeout() -> void:
	if(input_vector != Vector2.ZERO):
		var rand = randi_range(1,7)
		var path = "res://assets/SFX-Music/entity/enemies/walking/walking_light/" + str(rand) + ".mp3"
		Soundbox_auto.playsound_multiple(path)
	walking_sound_timer.start()

func _on_flail_sound_timer_timeout() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/entity/enemies/barbarian/flail.mp3")
	$FlailSoundTimer.start()
