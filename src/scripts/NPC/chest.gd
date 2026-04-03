extends CharacterBody2D
class_name Chest
var random_item_scene := preload("res://scenes/RandomItem.tscn")
var mimic_scene := preload("res://scenes/NPC/mimic.tscn")

@onready var player: CharacterBody2D = get_tree().get_nodes_in_group("player")[0]
@onready var deal_dmg_timer = $DealDmgTimer
@onready var immunity_timer = $ImmunityTimer
@onready var sprite = $AnimatedSprite2D  
var immune = false
var curr_immunity_time = 0
const dmg = 0
var health = 1
var animation_timer = 10
var is_dead = false

var paralysis

func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	pass



func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int):
	if area.is_in_group("player_weapon"):
		take_dmg(player.total_dmg)

var count = 0
func take_dmg(dmg):
	health -= dmg
	
	if health <= 0:
		die()

func die():
	is_dead = true
	if randf() < 0.05:
		var mimic = mimic_scene.instantiate()
		mimic.position = position
		get_parent().add_child(mimic) 
	else:
		var item = random_item_scene.instantiate()
		item.position = position
		get_parent().add_child(item) 
	queue_free()	
	
