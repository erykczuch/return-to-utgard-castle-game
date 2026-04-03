extends Node2D

var main_menu = true


func _on_keybinds_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/keybinds_menu.tscn")
	

func _on_sound_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/sound_menu.tscn")


func _on_credits_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/credits_menu.tscn")


func _on_go_back_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	if(main_menu):
		get_tree().change_scene_to_file("res://scenes/Menus/main_menu.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/game.tscn")
		
		main_menu = true
		
