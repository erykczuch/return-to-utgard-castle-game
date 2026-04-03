extends Node2D

@onready var scoreboard = $ScoreboardBackground/ScoreboardLabel 


func _ready() -> void:
	for counter in 10:
		scoreboard.text += str(counter+1) + ". " 
		if(counter != 9):
			scoreboard.text += "  "
		if(total_game_time.best_times.size()-1 < counter || total_game_time.best_times.size() == 0):
			scoreboard.text += "00:00:00     Name: -\n"
		else:
			scoreboard.text += '%02d:%02d:%02d' % [
			total_game_time.best_times[counter]/3600,
			(total_game_time.best_times[counter]/60-total_game_time.best_times[counter]/3600 * 60),
			total_game_time.best_times[counter] - (total_game_time.best_times[counter]/60 -
			total_game_time.best_times[counter]/3600 * 60) * 60 - 
			total_game_time.best_times[counter]/3600 * 3600] + "     Name: "
			if(!total_game_time.usernames.is_empty()):
				if((total_game_time.usernames[counter] != "")
				&& (total_game_time.usernames[counter] != null)):
					scoreboard.text += total_game_time.usernames[counter] + "\n"
				else:
					scoreboard.text += "Guest\n"
			else:
				scoreboard.text += "-\n"
		total_game_time.change = false

func _physics_process(delta: float) -> void:
	if(total_game_time.change):
		scoreboard.text = ""
		_ready()


func _on_go_back_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/menu_choise.tscn")
