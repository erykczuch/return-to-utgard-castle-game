extends Button

func _on_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_parent().can_unpause = false
	get_parent().options_overlay.visible = true
	
