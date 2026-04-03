extends Control

@onready var w_sound = $weaponsSound
@onready var p_wsound = $playerwalkSound
@onready var p_hsound = $playerhurtSound
@onready var e_hsound = $enemyhurtSound

var sound_direct = preload("res://scenes/sound_direct.tscn")

var sounds = [ preload("res://assets/SFX-Music/weapons/Dagger.wav"),		#0
				preload("res://assets/SFX-Music/weapons/Zweihander.wav"), 		#1
				preload("res://assets/SFX-Music/weapons/Wand.wav"), 		#2
				preload("res://assets/SFX-Music/weapons/magic/fireball/flying.mp3"), 		#3
				preload("res://assets/SFX-Music/weapons/magic/fireball/explode.mp3"), 		#4
				preload("res://assets/SFX-Music/weapons/magic/magicbolt/magicbolt.mp3"), 		#5
				preload("res://assets/SFX-Music/weapons/magic/lightningstrike/flying.mp3"), 		#6
				preload("res://assets/SFX-Music/weapons/magic/lightningstrike/hit.mp3"), 		#7
				preload("res://assets/SFX-Music/entity/player/death/taco-bell-bong-sfx.mp3"), 		#8
				preload("res://assets/SFX-Music/entity/player/death/lego-yoda-death-sound-effect.mp3")] 		#9

var p_walking_sounds = [
				preload("res://assets/SFX-Music/entity/player/walking/walking1.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking2.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking3.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking4.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking5.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking6.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking7.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking8.mp3"),
				preload("res://assets/SFX-Music/entity/player/walking/walking9.mp3")	]

var hurt_sounds = [
				preload("res://assets/SFX-Music/entity/taking dmg/Hit_flesh1.mp3"),		#0
				preload("res://assets/SFX-Music/entity/taking dmg/Hit_flesh2.mp3"),		#1
				preload("res://assets/SFX-Music/entity/taking dmg/Hit_flesh.mp3"),		#2
				preload("res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh1.mp3"),		#3
				preload("res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh2.mp3"),		#4
				preload("res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh3.mp3"),		#5
				preload("res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh4.mp3"),		#6
				preload("res://assets/SFX-Music/entity/taking dmg/Sword_hit_flesh.mp3"),		#7
				preload("res://assets/SFX-Music/entity/taking dmg/Sword_hit_metal1.mp3"),		#8
				preload("res://assets/SFX-Music/entity/taking dmg/Sword_hit_metal.wav") ]		#9

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func weapon_playsound(a):
	if !w_sound.is_playing():
		w_sound.stream = sounds[a]
		w_sound.play()
		
func weapon_changesound(a):
	print(a)
	w_sound.stream = sounds[a]
	w_sound.play()

func weapon_stop():
	w_sound.set_playing(false)
	
func player_walk_playsound():
	if !p_wsound.is_playing():
		var rand = randi_range(0, 8)
		p_wsound.stream = p_walking_sounds[rand]
		p_wsound.play()
		
func player_hurt_playsound(enemy_type):
	if !p_hsound.is_playing():
		match enemy_type:
			0:
				var rand = randi_range(3, 7)
				p_hsound.stream = hurt_sounds[rand]
			1:
				var rand = randi_range(0, 8)
				p_hsound.stream = hurt_sounds[rand]
			2:
				var rand = randi_range(0, 2)
				p_hsound.stream = hurt_sounds[rand]
			3:
				var rand = randi_range(3, 7)
				p_hsound.stream = hurt_sounds[rand]
			4:
				var rand = randi_range(3, 7)
				p_hsound.stream = hurt_sounds[rand]
			5:
				var rand = randi_range(0, 2)
				p_hsound.stream = hurt_sounds[rand]
			6:
				var rand = randi_range(0, 7)
				p_hsound.stream = hurt_sounds[rand]
			7:
				var rand = randi_range(0, 2)
				p_hsound.stream = hurt_sounds[rand]
		p_hsound.play()

func playsound_multiple(path):
	var sound = sound_direct.instantiate()
	add_child(sound)
	sound.play_sound(path)
