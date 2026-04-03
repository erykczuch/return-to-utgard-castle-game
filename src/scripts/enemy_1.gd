extends CharacterBody2D
class_name Enemy1
var coin_scene := preload("res://scenes/Items/coin.tscn")
var heart_scene := preload("res://scenes/Items/small_heart.tscn")

@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
@onready var deal_dmg_timer = $DealDmgTimer
@onready var immunity_timer = $ImmunityTimer
@onready var move_timer_start = $MoveTimerStart
@onready var bleed_timer = $Bleed_timer
@onready var move_timer_stop = $MoveTimerStop
@onready var sprite = $AnimatedSprite2D
@onready var health_bar_back = $health_bar_background
@onready var health_bar =$health_bar
@onready var bleed_icon = $Bleed_icon
@onready var paralyse_timer = $ParalyseTimer

@onready var nav_agent = $NavigationAgent2D

var health_bar_length = 18 
var SPEED = 2.6  # mniejsza prędkość
const dmg_time = 0.8
var immunity_time = 0.35
var immune = false
var curr_immunity_time = 0
const dmg = 1
var max_health = 3
var health = 3
var animation_timer = 10
var moveFlagStart = false
var playerpos_x = 0
var playerpos_y = 0
var input_vector = Vector2.ZERO
var self_x = 0
var self_y = 0
var is_dead = false

var bleed_time = 1
var bleed_count = 0
var bleed_dmg=0

var knockback_force := 200.0
var knockback_decay := 800.0
var knockback_velocity := Vector2.ZERO

var paralysis = false

var move_vector
var next_pos

func _ready() -> void:
	
	immunity_timer.wait_time = immunity_time
	immunity_timer.timeout.connect(_on_immunity_timer_timeout)
	
	deal_dmg_timer.wait_time = dmg_time
	deal_dmg_timer.timeout.connect(_on_deal_dmg_timer_timeout)
	
	move_timer_start.timeout.connect(_on_move_timer_start_timeout)
	
	move_timer_start.start()
	move_timer_stop.timeout.connect(_on_move_timer_stop_timeout)
	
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

	next_pos = nav_agent.get_next_path_position()
	move_vector = global_position.direction_to(next_pos)

	if immune:
		curr_immunity_time += delta
		if animation_timer%5 == 0:
			$AnimatedSprite2D.modulate = Color(0.0, lerp(0.0, 1.0, curr_immunity_time/immunity_time), 0.0, 1.0)
			animation_timer = 0
		animation_timer += 	1
	else:
		$AnimatedSprite2D.modulate = Color(1.0, 1.0, 1.0, 1.0)
	
	# normalizujemy wektor, żeby ruch po skosie nie był szybszy
	if input_vector != Vector2.ZERO:
		input_vector = input_vector.normalized()
	
	if(!paralysis):
		if knockback_velocity.length() > 1:
			velocity = knockback_velocity
			knockback_velocity = knockback_velocity.move_toward(
			Vector2.ZERO,
			knockback_decay * delta
		)
		elif moveFlagStart:
			if velocity.x > 0:
				velocity.x -= 0.045 * abs(self_x)#abs(self.global_position.x - playerpos_x)
			if velocity.y > 0:
				velocity.y -= 0.045 * abs(self_y)#abs(self.global_position.y - playerpos_y)
			if velocity.x < 0:
				velocity.x += 0.045 * abs(self_x)#abs(self.global_position.x - playerpos_x)
			if velocity.y < 0:
				velocity.y += 0.045 * abs(self_y)#abs(self.global_position.y - playerpos_y)
			if velocity.x < 0.045 * abs(self_x) && velocity.x > 0:
				velocity.x = 0
			if velocity.y < 0.045 * abs(self_y) && velocity.y > 0:
				velocity.y = 0
				
		#print("x ", abs(self_x),"  ", velocity.x)
		#print("y ", abs(self_y),"  ", velocity.y)
		
		move_and_slide()
	
func _on_move_timer_start_timeout() -> void:
		
	if self.global_position.x < next_pos.x:
		self_x = abs(self.global_position.x - next_pos.x)
	if self.global_position.x > next_pos.x:
		self_x = -abs(self.global_position.x - next_pos.x)
	if self.global_position.y > next_pos.y:
		self_y = -abs(self.global_position.y - next_pos.y)
	if self.global_position.y < next_pos.y:
		self_y = abs(self.global_position.y - next_pos.y)
	self_x *= 2.5
	self_y *= 2.5
	
	input_vector = Vector2(abs(move_vector.x) * self_x, abs(move_vector.y) * self_y)
	
	if(input_vector != Vector2.ZERO):
		var rand = randi_range(1,3)
		var path = "res://assets/SFX-Music/entity/enemies/walking/whoosh/" + str(rand) + ".mp3"
		Soundbox_auto.playsound_multiple(path)
		
	velocity = input_vector * SPEED
	
	moveFlagStart = true
	
	move_timer_start.stop()
	move_timer_stop.start()
	
func _on_move_timer_stop_timeout() -> void:
	moveFlagStart = false
	move_timer_stop.stop()
	move_timer_start.start()
	
func _on_body_entered(body):
	if body is Player:
		body.enemy_type = 1
		body.takeDamage(dmg)
		deal_dmg_timer.start()
		moveFlagStart = false
		velocity = Vector2(0,0)

func _on_deal_dmg_timer_timeout() -> void:
	player.takeDamage(dmg)
		
func _on_body_exited(body):
	if body is Player:
		deal_dmg_timer.stop()

func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int):
	if area.is_in_group("player_weapon"):
		var path 
		var rand = randi_range(0, 1)
		match rand:
			0:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_metal.wav"
			1:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_metal1.mp3"
				
		Soundbox_auto.playsound_multiple(path)
		bleed_dmg = 0
		take_dmg(player.total_dmg)
	
func take_dmg(dmg):
	health -= dmg
	health_bar.size.x = health_bar_length * health/max_health
	
	var dir = (global_position - player.global_position).normalized()
	knockback_velocity = dir * knockback_force
	
	if player.items_effects[1] == 1:
		var count = 0
		count+=1
		if count==2:
			SPEED = 0
	elif player.items_effects[0] == 1:
		SPEED = 1.3
		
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

func _on_immunity_timer_timeout():
	curr_immunity_time = 0
	immune = false
	
func die():
	is_dead = true
	var rand = randi_range(1,2)
	var path
	match rand:
		1:
			path = "res://assets/SFX-Music/entity/enemies/death/monster_scream_high.mp3"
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
	Stats_auto.enemy_kill[1]+=1 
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
