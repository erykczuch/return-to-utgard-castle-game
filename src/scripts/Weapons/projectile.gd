extends CharacterBody2D

@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
var SPEED  # Prędkość ruchu projectile'a
var direction = Vector2.RIGHT  # Kierunek początkowy ruchu (można ustawić LEFT)
var dmg
var time_alive
var timer_a_start = true
var timer_l_start = true
var hit = false
@onready var fireball_sprite = $FireballSprite
@onready var magic_bolt_sprite = $MagicBoltSprite
@onready var lightning_strike_sprite = $LightningStrikeSprite
@onready var lightning_timer = $LightningTimer
@onready var collision = $Area2D/CollisionShape2D
@onready var alive_timer = $AliveTimer

var paralysed_body
var sound_stop = false

func _ready():
	fireball_sprite.visible = false
	magic_bolt_sprite.visible = false
	lightning_strike_sprite.visible = false
	
	add_to_group("projectile")
	if direction != Vector2.ZERO:
		match player.projectile_type:
			0:		#fireball
				fireball_sprite.visible = true
				fireball_sprite.rotation = direction.angle() + PI
				fireball_sprite.position += 42*direction
				SPEED = 200.0
				dmg = 1.6
				time_alive = 0.75
				
				collision.shape.size = Vector2(16, 3)
				collision.position += 43*direction
			1:		#magic bolt
				magic_bolt_sprite.visible = true
				magic_bolt_sprite.rotation = direction.angle() + PI
				magic_bolt_sprite.position += 42*direction
				SPEED = 0.0
				dmg = 1.3
				time_alive = 0.4
				
				#kolizja
				if(get_local_mouse_position().x >= 0):
					collision.position.y = 0.5
				else:
					collision.position.y = -0.5
				collision.shape.size = Vector2(550, 2)
				collision.position += 300*direction
				
				#sprite
				var sprite_size = 2
				var counter = 13
				var x = 100		#wartosci startowe, zeby weszlo do petli
				var y = 100
	
				while(x < 542 && y < 287 && x > 66 && y > 66):
					var sprite_node = Sprite2D.new()
					sprite_node.texture = load("res://assets//Weapons//magic_bolt//m_b" + str(randi_range(1,3)) + ".png")
					sprite_node.global_position = Vector2(counter * sprite_size * direction.x, counter * sprite_size * direction.y)
					sprite_node.rotation = direction.angle() + PI
					add_child(sprite_node)
					x = sprite_node.global_position.x
					y = sprite_node.global_position.y
					counter += 1
			2:		#lightning strike
				lightning_strike_sprite.visible = true
				lightning_strike_sprite.rotation = direction.angle() + PI
				lightning_strike_sprite.position += 42*direction
				SPEED = 150.0
				dmg = 1.3
				time_alive = 1.5
				
				collision.shape.size = Vector2(20, 16)
				collision.position += 43*direction
				collision.position.y += 1.5
				collision.position.x += 1.5
		collision.rotation = direction.angle() + PI
	alive_timer.wait_time = time_alive

func _physics_process(delta: float) -> void:
	if total_game_time.room_changed:
		queue_free()
	# Poruszanie projectile'a
	match player.projectile_type:
		0:
			if(!hit):# && !sound_stop):
				Soundbox_auto.weapon_playsound(3)
				fireball_sprite.play("fireball")
		1:
				Soundbox_auto.weapon_playsound(5)
		2:
			if(!hit && !sound_stop):
				Soundbox_auto.weapon_playsound(6)
				lightning_strike_sprite.play("lightning_strike_flying")
			else:
				lightning_strike_sprite.play("lightning_strike_hit")

	#print(time_paralysis)
	velocity = direction * SPEED
	if(timer_a_start):
		alive_timer.start()
		timer_a_start = false
	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		return
	if body.is_in_group("enemies") || body.is_in_group("chest") || body.is_in_group("vendor"):
		body.take_dmg(dmg)
		match player.projectile_type:
			0:
				Soundbox_auto.weapon_changesound(4)
			1:
				Soundbox_auto.playsound_multiple("res://assets/SFX-Music/weapons/magic/magicbolt/hit.mp3")
			2:
				Soundbox_auto.weapon_changesound(7)
				SPEED = 0
				hit = true
				if(!body.is_in_group("boss") && !body.is_in_group("chest")):
					body.input_vector = Vector2.ZERO
					body.paralysis = true
					paralysed_body = body
					body.paralyse_timer.start()
					$LightningTimer.start()
					return
				
	if player.projectile_type != 1:
		if(player.projectile_type == 2):
			Soundbox_auto.weapon_stop()
		sound_stop = true
		queue_free()


func _on_alive_timer_timeout() -> void:
	timer_a_start = true
	queue_free()


func _on_lightning_timer_timeout() -> void:
	hit = false
	queue_free()
