extends Node2D
class_name MainMenu

#@onready var play_button = $PlayButton


func _process(delta: float) -> void:
	pass

func _on_play_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/menu_choise.tscn")
	
func _on_options_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/options_menu.tscn")

func _on_login_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/login_menu.tscn")
