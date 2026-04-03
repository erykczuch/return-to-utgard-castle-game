extends Node2D

@onready var text = $RichTextLabel

func _ready() -> void:
	current_user_data.dead = true
	if Stats_auto.wins == 1:
		text.text = "You Won"
		text.modulate = Color(0.723, 0.722, 0.0, 1.0)
	elif Stats_auto.deaths == 1:
		text.text = "You Died"
		text.modulate = Color(0.729, 0.023, 0.012, 1.0)


func _process(delta: float) -> void:
	pass


func _on_return_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/menu_choise.tscn")
	if Stats_auto.logged == true:
		Stats_auto.append_stats()


func _on_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	if Stats_auto.wins == 0 and Stats_auto.deaths == 0:
		Stats_auto.print_mode = 1
	else:
		Stats_auto.print_mode = 0
	get_tree().change_scene_to_file("res://scenes/Menus/stats_menu.tscn")
