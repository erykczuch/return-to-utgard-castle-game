extends Node2D


@onready var enemy_sprite = [$Enemies/GlossaryFrame_Enemies/Enemy,
			$Enemies/GlossaryFrame2_Enemies/Enemy1,
			$Enemies/GlossaryFrame3_Enemies/Mimic,
			$Enemies/GlossaryFrame4_Enemies/Necromorph,
			$Enemies/GlossaryFrame5_Enemies/Barbarian,
			$Enemies/GlossaryFrame6_Enemies/Artorias,]
@onready var enemy_button = [$Enemies/GlossaryFrame_Enemies/Button,
			$Enemies/GlossaryFrame2_Enemies/Button,
			$Enemies/GlossaryFrame3_Enemies/Button,
			$Enemies/GlossaryFrame4_Enemies/Button,
			$Enemies/GlossaryFrame5_Enemies/Button,
			$Enemies/GlossaryFrame6_Enemies/Button]


@onready var items_sprite = [$Items/GlossaryFrame_Items/Enemy,
			$Items/GlossaryFrame_Items2/Enemy,
			$Items/GlossaryFrame_Items3/Enemy,
			$Items/GlossaryFrame_Items4/Enemy,
			$Items/GlossaryFrame_Items5/Enemy,
			$Items/GlossaryFrame_Items6/Enemy,
			$Items/GlossaryFrame_Items7/Enemy,
			$Items/GlossaryFrame_Items8/Enemy,
			$Items/GlossaryFrame_Items9/Enemy,
			$Items/GlossaryFrame_Items10/Enemy,
			$Items/GlossaryFrame_Items11/Enemy,
			$Items/GlossaryFrame_Items12/Enemy,
			$Items/GlossaryFrame_Items13/Enemy,
			$Items/GlossaryFrame_Items14/Enemy,
			$Items/GlossaryFrame_Items15/Enemy]
@onready var items_buttons = [$Items/GlossaryFrame_Items/Button,
			$Items/GlossaryFrame_Items2/Button,
			$Items/GlossaryFrame_Items3/Button,
			$Items/GlossaryFrame_Items4/Button,
			$Items/GlossaryFrame_Items5/Button,
			$Items/GlossaryFrame_Items6/Button,
			$Items/GlossaryFrame_Items7/Button,
			$Items/GlossaryFrame_Items8/Button,
			$Items/GlossaryFrame_Items9/Button,
			$Items/GlossaryFrame_Items10/Button,
			$Items/GlossaryFrame_Items11/Button,
			$Items/GlossaryFrame_Items12/Button,
			$Items/GlossaryFrame_Items13/Button,
			$Items/GlossaryFrame_Items14/Button,
			$Items/GlossaryFrame_Items15/Button]

@onready var books_sprite = [$Lore/GlossaryFrame_lore/Enemy,
			$Lore/GlossaryFrame_lore2/Enemy,
			$Lore/GlossaryFrame_lore3/Enemy,
			$Lore/GlossaryFrame_lore4/Enemy,
			$Lore/GlossaryFrame_lore5/Enemy,]

@onready var books_buttons = [$Lore/GlossaryFrame_lore/Button,
			$Lore/GlossaryFrame_lore2/Button,
			$Lore/GlossaryFrame_lore3/Button,
			$Lore/GlossaryFrame_lore4/Button,
			$Lore/GlossaryFrame_lore5/Button,]

func _ready() -> void:
	if Stats_auto.items[0]>0:
		items_sprite[12].visible = true
		items_buttons[12].disabled = false
	if Stats_auto.items[1]>0:
		items_sprite[6].visible = true
		items_buttons[6].disabled = false
	if Stats_auto.items[2]>0:
		items_sprite[3].visible = true
		items_buttons[3].disabled = false
	if Stats_auto.items[3]>0:
		items_sprite[7].visible = true
		items_buttons[7].disabled = false
	if Stats_auto.items[4]>0:
		items_sprite[8].visible = true
		items_buttons[8].disabled = false
	if Stats_auto.items[5]>0:
		items_sprite[13].visible = true
		items_buttons[13].disabled = false
	if Stats_auto.items[6]>0:
		items_sprite[4].visible = true
		items_buttons[4].disabled = false
	if Stats_auto.items[7]>0:
		items_sprite[14].visible = true
		items_buttons[14].disabled = false
	if Stats_auto.items[8]>0:
		items_sprite[10].visible = true
		items_buttons[10].disabled = false
	if Stats_auto.items[9]>0:
		items_sprite[9].visible = true
		items_buttons[9].disabled = false
	if Stats_auto.items[10]>0:
		items_sprite[6].visible = true
		items_buttons[6].disabled = false
	if Stats_auto.items[11]>0:
		items_sprite[11].visible = true
		items_buttons[11].disabled = false

	if Stats_auto.enemy_kill[0] > 0:
		enemy_sprite[0].visible = true
		enemy_button[0].disabled = false
	if Stats_auto.enemy_kill[1] > 0:
		enemy_sprite[1].visible = true
		enemy_button[1].disabled = false
	if Stats_auto.enemy_kill[2] > 0:
		enemy_sprite[3].visible = true
		enemy_button[3].disabled = false
	if Stats_auto.enemy_kill[3] > 0:
		enemy_sprite[2].visible = true
		enemy_button[2].disabled = false
	if Stats_auto.enemy_kill[4] > 0:
		enemy_sprite[4].visible = true
		enemy_button[4].disabled = false
	if Stats_auto.wins > 0:
		enemy_sprite[5].visible = true
		enemy_button[5].disabled = false
		
		books_sprite[0].visible = true
		books_buttons[0].disabled = false

	if Stats_auto.wins > 4:
		books_sprite[1].visible = true
		books_buttons[1].disabled = false
	if Stats_auto.wins > 9:
		books_sprite[2].visible = true
		books_buttons[2].disabled = false
	if Stats_auto.wins > 14:
		books_sprite[3].visible = true
		books_buttons[3].disabled = false
	if Stats_auto.wins > 19:
		books_sprite[4].visible = true
		books_buttons[4].disabled = false


func _process(delta: float) -> void:
	pass



func _on_return_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/menu_choise.tscn")
	Stats_auto.reset()




func _on_button_pressed(button_id) -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	match button_id:
		1:
			Stats_auto.item_glossary_show = 1
		2:
			Stats_auto.item_glossary_show = 2
		3:
			Stats_auto.item_glossary_show = 3
		4:
			Stats_auto.item_glossary_show = 4
		5:
			Stats_auto.item_glossary_show = 5
		6:
			Stats_auto.item_glossary_show = 6
		7:
			Stats_auto.item_glossary_show = 7
		8:
			Stats_auto.item_glossary_show = 8
		9:
			Stats_auto.item_glossary_show = 9
		10:
			Stats_auto.item_glossary_show = 10
		11:
			Stats_auto.item_glossary_show = 11
		12:
			Stats_auto.item_glossary_show = 12
		13:
			Stats_auto.item_glossary_show = 13
		14:
			Stats_auto.item_glossary_show = 14
		15:
			Stats_auto.item_glossary_show = 15
		100:
			Stats_auto.item_glossary_show = 100
		101:
			Stats_auto.item_glossary_show = 101
		111:
			Stats_auto.item_glossary_show = 111
		112:
			Stats_auto.item_glossary_show = 112
		113:
			Stats_auto.item_glossary_show = 113
		114:
			Stats_auto.item_glossary_show = 114
		115:
			Stats_auto.item_glossary_show = 115
		116:
			Stats_auto.item_glossary_show = 116
		-1:
			Stats_auto.item_glossary_show = -1
		-2:
			Stats_auto.item_glossary_show = -2
		-3:
			Stats_auto.item_glossary_show = -3
		-4:
			Stats_auto.item_glossary_show = -4
		-5:
			Stats_auto.item_glossary_show = -5
	get_tree().change_scene_to_file("res://scenes/Menus/glossary_description_menu.tscn")
