extends Node2D

@onready var Enemy_label = $Enemy/Label
@onready var Enemy1_label = $Enemy1/Label
@onready var Necromorph_label = $Necromorph/Label
@onready var Mimic_label = $Mimic/Label
@onready var Barbarian_label = $Barbarian/Label
@onready var total_enemy_label = $Total_Enemy_Killed

@onready var total_items_label = $Total_items_col
@onready var wins_label = $Wins
@onready var Total_games = $Total_games

func _ready() -> void:
	Enemy_label.text = str(Stats_auto.enemy_kill[0])  
	Enemy1_label.text = str(Stats_auto.enemy_kill[1])
	Necromorph_label.text = str(Stats_auto.enemy_kill[2]) 
	Mimic_label.text = str(Stats_auto.enemy_kill[3]) 
	Barbarian_label.text = str(Stats_auto.enemy_kill[4])
	total_enemy_label.text = "Total Enemy kill count: " + str(Stats_auto.sum_list(Stats_auto.enemy_kill))
	total_items_label.text = "Total items collected:\n" + str(Stats_auto.sum_list(Stats_auto.items)+0)
	wins_label.text = "Total Wins:\n" + str(Stats_auto.wins+0)
	Total_games.text = "Total games:\n" + str(Stats_auto.deaths + Stats_auto.wins+0)

func _process(delta: float) -> void:
	pass



func _on_return_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	Stats_auto.reset()
	Stats_auto.used_reset()
	get_tree().change_scene_to_file("res://scenes/Menus/menu_choise.tscn")
