extends CharacterBody2D
class_name Boss


@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
@onready var sword_pivot: Node2D = $SwordPivot
@onready var sword_sprite: Sprite2D = $SwordPivot/SwordSprite
@onready var sword_area: Area2D = $SwordPivot/SwordArea
@onready var wait_timer: Timer = $WaitTimer
@onready var state_timer: Timer = $StateTimer
@onready var immunity_timer: Timer = $ImmunityTimer
@onready var slash_timer: Timer = $SlashTimer
@onready var charge_timer: Timer = $Charge_col
@onready var retreat_effect: Node2D = $RetreatEffect
@onready var retreat_effect_sprite: Sprite2D = $RetreatEffect/Sprite2D

enum State {
	IDLE,
	CHASE,
	SLASH,
	RETREAT,
	CHARGE,
	ENRAGE_MOVE,
	ENRAGED
}
var state: State = State.IDLE

# ===================== STATY =====================
var max_health := 50
var health := 50
var is_dead := false

var SPEED := 80.0
var ENRAGED_SPEED := 130.0
var CHARGE_SPEED := 160.0

var charge_count = 0
var charge_ready = true

var immunity_time = 0.35
var immune = false
var curr_immunity_time = 0
var animation_timer = 10

var SLASH_DISTANCE := 48.0
var DECISION_DISTANCE := 120.0


var slash_active := false
var slash_angle := 0.0
var slash_range := PI * 1.2
var SLASH_SPEED_PHASE_1 := 4.5
var SLASH_SPEED_PHASE_2 := 8.5
var slash_ready = true

var enraged := false
var charge_dir := Vector2.ZERO
var retreat_point := Vector2.ZERO
var rng := RandomNumberGenerator.new()

func _ready():
	add_to_group("boss")
	rng.randomize()
	hide_sword()
	wait_timer.wait_time = 2.0
	wait_timer.timeout.connect(_on_wait_timeout)
	state_timer.timeout.connect(_on_state_timeout)
	charge_timer.timeout.connect(_on_charge_timeout)
	slash_timer.timeout.connect(_on_slash_timeout)
	immunity_timer.wait_time = immunity_time
	immunity_timer.timeout.connect(_on_immunity_timer_timeout)
	wait_timer.start()

func _physics_process(delta):
	if is_dead:
		return
	
	if immune:
		curr_immunity_time += delta
		if animation_timer%5 == 0:
			$AnimatedSprite2D.modulate = Color(0.0, 0.0, lerp(0.0, 1.0, curr_immunity_time/immunity_time), 1.0)
			animation_timer = 0
		animation_timer += 	1
	else:
		$AnimatedSprite2D.modulate = Color(1.0, 1.0, 1.0, 1.0)
		
	match state:
		State.IDLE:
			velocity = Vector2.ZERO

		State.CHASE:
			move_towards_player(SPEED)
			check_decision_trigger()

		State.SLASH:
			velocity = Vector2.ZERO
			process_slash(delta)

		State.RETREAT:
			move_to_point(retreat_point, SPEED)

		State.CHARGE:
			velocity = charge_dir * CHARGE_SPEED

		State.ENRAGE_MOVE:
			move_to_point(retreat_point, SPEED)

		State.ENRAGED:
			move_towards_player(ENRAGED_SPEED)
			check_decision_trigger()

	move_and_slide()


func move_towards_player(speed: float):
	var dir = (player.global_position - global_position)
	if dir.length() > 1:
		velocity = dir.normalized() * speed
	else:
		velocity = Vector2.ZERO

func move_to_point(point: Vector2, speed: float):
	var dir = point - global_position
	if dir.length() < 8:
		_on_state_timeout()
		return
	velocity = dir.normalized() * speed


func check_decision_trigger():
	var dist = global_position.distance_to(player.global_position)
	if dist <= DECISION_DISTANCE:
		choose_next_action()


func start_slash():
	state = State.SLASH
	slash_active = true
	slash_angle = -slash_range / 2
	
	show_sword()
	
	
	var dir = (player.global_position - global_position).normalized()
	sword_pivot.rotation = dir.angle() + slash_angle

func process_slash(delta):
	var speed = SLASH_SPEED_PHASE_2 if enraged else SLASH_SPEED_PHASE_1
	slash_angle += speed * delta
	
	var dir = (player.global_position - global_position).normalized()
	sword_pivot.rotation = dir.angle() + slash_angle
	
	if slash_angle >= slash_range / 2:
		end_slash()

func end_slash():
	slash_active = false
	hide_sword()
	sword_pivot.rotation = 0
	state = State.RETREAT
	retreat_point = global_position - (player.global_position - global_position).normalized() * 100
	state_timer.start(0.6)
	slash_ready = false
	slash_timer.start(2.0)

func start_charge():
	state = State.CHARGE
	show_sword()
	charge_dir = (player.global_position - global_position).normalized()
	sword_pivot.rotation = charge_dir.angle()
	state_timer.start(0.8)


func choose_next_action():
	if state != State.CHASE and state != State.ENRAGED:
		return
	
	var dist = global_position.distance_to(player.global_position)
	var roll = rng.randi_range(0, 100)
	
	if dist <= SLASH_DISTANCE && slash_ready:
		start_slash()
	elif roll < 60 && charge_ready == true && dist >= SLASH_DISTANCE * 2:
		charge_count +=1
		start_charge()
		if charge_count == 3:
			charge_count = 0
			charge_ready = false
			charge_timer.start(10.0)
	else:
		state = State.CHASE
		#state_timer.start(3.0)


func start_enrage():
	if !enraged:
		enraged = true
		state = State.ENRAGE_MOVE
		retreat_point = global_position - (player.global_position - global_position).normalized() * 100
		state_timer.start(2.5)
		print("rage")


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int):
	if area is Area2D and area.is_in_group("player_weapon"):
		var path 
		var rand = randi_range(0, 1)
		match rand:
			0:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_metal.wav"
			1:
				path = "res://assets/SFX-Music/entity/taking dmg/Sword_hit_metal1.mp3"
				
		Soundbox_auto.playsound_multiple(path)
		take_dmg(player.total_dmg)

func take_dmg(dmg: float):
	if is_dead:
		return
	
	
	health -= dmg
	player.boss_health = health
	print("obr",health)
	if health <= max_health / 2 and !enraged:
		hide_sword()
		start_enrage()
	
	if !immune:
		immune = true
		immunity_timer.start()
		
	if health <= 0:
		die()

func die():
	is_dead = true
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/entity/enemies/boss/boss_death.mp3")
	Stats_auto.wins+=1
	hide_sword()
	queue_free()

func _on_wait_timeout():
	if health <= max_health/2:
		state = State.ENRAGED
	else:
		state = State.CHASE
	player.is_boss=1


func _on_state_timeout():
	if state == State.CHARGE:
		hide_sword()
		state = State.CHASE
	elif state == State.ENRAGE_MOVE:
		state = State.IDLE
		wait_timer.start()
		spawn_retreat_effect()
	else:
		state = State.CHASE
	

func _on_charge_timeout():
	charge_ready=true
	print("szar got")

func _on_slash_timeout():
	slash_ready=true

func _on_immunity_timer_timeout():
	curr_immunity_time = 0
	immune = false


func show_sword():
	sword_sprite.visible = true
	sword_area.monitoring = true

func hide_sword():
	sword_sprite.visible = false
	sword_area.monitoring = false


func _on_SwordArea_body_entered(body):
	if body is Player:
		body.enemy_type = 3
		body.takeDamage(2)
		
func spawn_retreat_effect():
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/entity/enemies/boss/boss_retreat.mp3")
	retreat_effect_sprite.visible = true
	retreat_effect.global_position = global_position
	retreat_effect_sprite.scale = Vector2(0.2, 0.2)
	retreat_effect_sprite.modulate.a = 1.0
	retreat_effect.visible = true

	var tween = create_tween()
	tween.tween_property(retreat_effect_sprite, "scale", Vector2(3.2, 3.2), 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(retreat_effect_sprite, "modulate:a", 0.0, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	await tween.finished
	retreat_effect.visible = false

func _on_walking_sound_timer_timeout() -> void:
	if(velocity != Vector2.ZERO):
		var rand = randi_range(1,12)
		var path = "res://assets/SFX-Music/entity/enemies/walking/armor2s/" + str(rand) + ".mp3"
		Soundbox_auto.playsound_multiple(path)
	$WalkingSoundTimer.start()
