extends CharacterBody2D
class_name Vendor
var coin_scene := preload("res://scenes/Items/coin.tscn")
var heart_scene := preload("res://scenes/Items/small_heart.tscn")

@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
@onready var deal_dmg_timer = $DealDmgTimer
@onready var immunity_timer = $ImmunityTimer
@onready var sprite = $AnimatedSprite2D
var SPEED = 0.0  # mniejsza prędkość
var attacked = false
const dmg_time = 0.8
var immunity_time = 0.35
var immune = false
var curr_immunity_time = 0
const dmg = 1
var health = 3
var animation_timer = 10
var is_dead = false

var input_vector = Vector2.ZERO

func _ready() -> void:
	
	
	immunity_timer.wait_time = immunity_time
	immunity_timer.timeout.connect(_on_immunity_timer_timeout)
	
	deal_dmg_timer.wait_time = dmg_time
	deal_dmg_timer.timeout.connect(_on_deal_dmg_timer_timeout)
	
func _physics_process(delta: float) -> void:
	

	if immune:
		curr_immunity_time += delta
		if animation_timer%5 == 0:
			$AnimatedSprite2D.modulate = Color(lerp(0.0, 1.0, curr_immunity_time/immunity_time),
			 lerp(0.0, 1.0, curr_immunity_time/immunity_time), 0.0 , 1.0)
			animation_timer = 0
		animation_timer += 	1
	else:
		$AnimatedSprite2D.modulate = Color(1.0, 1.0, 1.0, 1.0)
		
		
	if self.global_position.x < player.global_position.x:
		input_vector.x += abs(self.global_position.x - player.global_position.x)#self.global_position.x + 1
		
	if self.global_position.x > player.global_position.x:
		input_vector.x -= abs(self.global_position.x - player.global_position.x)#self.global_position.x - 1
		
	if self.global_position.y > player.global_position.y:
		input_vector.y -= abs(self.global_position.y - player.global_position.y)#self.global_position.y + 1
		
	if self.global_position.y < player.global_position.y:
		input_vector.y += abs(self.global_position.y - player.global_position.y)#self.global_position.y - 1
	
	
	# normalizujemy wektor, żeby ruch po skosie nie był szybszy
	if input_vector != Vector2.ZERO:
		input_vector = input_vector.normalized()
		
	velocity = input_vector * SPEED

	
	if(attacked):
		move_and_slide()
	
func _on_body_entered(body):
	if body is Player && attacked:
		body.enemy_type = 2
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
		attacked = true
		SPEED = 20
		self.add_to_group("enemies")
		take_dmg(player.total_dmg)
	
func take_dmg(dmg):
	health -= dmg
	
	if !immune:
		immune = true
		immunity_timer.start()
	
	if health <= 0:
		is_dead = true
		die()

func _on_immunity_timer_timeout():
	curr_immunity_time = 0
	immune = false
	
func die():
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
	queue_free()	
	
func _on_walking_sound_timer_timeout() -> void:
	if(input_vector != Vector2.ZERO && attacked):
		var rand = randi_range(1,7)
		var path = "res://assets/SFX-Music/entity/enemies/walking/walking_light/" + str(rand) + ".mp3"
		Soundbox_auto.playsound_multiple(path)
	$WalkingSoundTimer.start()
