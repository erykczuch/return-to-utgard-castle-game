extends Button

@onready var ays_button = $AreYouSureButton
@onready var gb_button = $GoBackButton
@onready var real_ays_button = $aysButton

#func _ready() -> void:
	#ays_button.disabled = true
	#ays_button.hide()

func _on_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	
	get_parent().resume_button.disabled = true
	get_parent().resume_button.hide()
	get_parent().options_button.disabled = true
	get_parent().options_button.hide()
	disabled = true
	modulate = Color(1,1,1,0)
	#hide()
	
	real_ays_button.disabled = false
	real_ays_button.show()
	
	ays_button.disabled = false
	ays_button.show()
	
	gb_button.disabled = false
	gb_button.show()
	#get_tree().paused = false
	#get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_are_you_sure_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	
	#ays_button.disabled = true
	#ays_button.hide()
	current_user_data.curr_floor = get_parent().floor
	current_user_data.curr_visited_floor = get_parent().visited_floor
	current_user_data.curr_floor_number = get_parent().floor_number
	current_user_data.curr_last_room.x = get_parent().last_room.y
	current_user_data.curr_last_room.y = get_parent().last_room.x
	current_user_data.curr_time = get_parent().game_time_total
	current_user_data.changed = true
	current_user_data.dead = false
	get_tree().paused = false
	if Stats_auto.logged == true:
		Stats_auto.append_stats()
	Stats_auto.reset()
	Stats_auto.used_reset()
	get_tree().change_scene_to_file("res://scenes/Menus/main_menu.tscn")


func _on_go_back_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_parent().resume_button.disabled = false
	get_parent().resume_button.show()
	get_parent().options_button.disabled = false
	get_parent().options_button.show()
	disabled = false
	modulate = Color(1,1,1,1)
	
	real_ays_button.disabled = true
	real_ays_button.hide()
	
	ays_button.disabled = true
	ays_button.hide()

	gb_button.disabled = true
	gb_button.hide()
