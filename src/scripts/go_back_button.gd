extends Button



func _on_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_parent().get_parent().get_parent().can_unpause = true
	get_parent().get_parent().visible = false 
