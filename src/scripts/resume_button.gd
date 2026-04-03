extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause_menu") && !get_parent().p_timer && get_parent().can_unpause:
		get_tree().paused = false
		get_parent().options_button.disabled = true
		get_parent().options_button.hide()
		get_parent().quit_button.real_ays_button.disabled = true
		get_parent().quit_button.real_ays_button.hide()
		get_parent().quit_button.ays_button.disabled = true
		get_parent().quit_button.ays_button.hide()
		get_parent().quit_button.gb_button.disabled = true
		get_parent().quit_button.gb_button.hide()
		get_parent().quit_button.disabled = true
		get_parent().quit_button.hide()
		disabled = true
		hide()
		
	
func _on_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().paused = false
	disabled = true
	hide()
	get_parent().quit_button.disabled = true
	get_parent().quit_button.hide()
	get_parent().options_button.disabled = true
	get_parent().options_button.hide()
