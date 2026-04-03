extends Node2D

var input = 0		# 1 - up, 2 - down, 3- left, 4 - right, 5 - use item

func _ready() -> void:
	$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = str(InputMap.action_get_events("go_up")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = str(InputMap.action_get_events("go_down")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = str(InputMap.action_get_events("go_left")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = str(InputMap.action_get_events("go_right")[0]).get_slice("(", 1).get_slice(")", 0)
	$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = str(InputMap.action_get_events("use_active_item")[0]).get_slice("(", 1).get_slice(")", 0)
	

func _unhandled_input(event):
	if event is InputEventKey:
		#print(event.keycode)
		if((event.keycode >= 32 && event.keycode <= 127) || (event.keycode >= 4194319 && event.keycode <= 4194322)):
			match input:
				1:
					InputMap.action_erase_events("go_up")
					InputMap.action_add_event("go_up", event)
					$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = String.chr(event.keycode)
					match event.keycode:
						32:
							$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = "Space"
						4194319:
							$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = "Left"
						4194320:
							$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = "Up"
						4194321:
							$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = "Right"
						4194322:
							$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = "Down"
					input = 0
				2:
					InputMap.action_erase_events("go_down")
					InputMap.action_add_event("go_down", event)
					$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = String.chr(event.keycode)
					match event.keycode:
						32:
							$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = "Space"
						4194319:
							$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = "Left"
						4194320:
							$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = "Up"
						4194321:
							$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = "Right"
						4194322:
							$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = "Down"
					input = 0
				3:
					InputMap.action_erase_events("go_left")
					InputMap.action_add_event("go_left", event)
					$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = String.chr(event.keycode)
					match event.keycode:
						32:
							$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = "Space"
						4194319:
							$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = "Left"
						4194320:
							$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = "Up"
						4194321:
							$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = "Right"
						4194322:
							$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = "Down"
					input = 0
				4:
					InputMap.action_erase_events("go_right")
					InputMap.action_add_event("go_right", event)
					$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = String.chr(event.keycode)
					match event.keycode:
						32:
							$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = "Space"
						4194319:
							$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = "Left"
						4194320:
							$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = "Up"
						4194321:
							$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = "Right"
						4194322:
							$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = "Down"
					input = 0
				5:
					InputMap.action_erase_events("use_active_item")
					InputMap.action_add_event("use_active_item", event)
					$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = String.chr(event.keycode)
					match event.keycode:
						32:
							$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = "Space"
						4194319:
							$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = "Left"
						4194320:
							$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = "Up"
						4194321:
							$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = "Right"
						4194322:
							$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = "Down"
					input = 0
					
	elif event is InputEventMouseButton:
		match input:
			1:
				$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = str(InputMap.action_get_events("go_up")[0]).get_slice("(", 1).get_slice(")", 0)
			2:
				$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = str(InputMap.action_get_events("go_down")[0]).get_slice("(", 1).get_slice(")", 0)
			3:
				$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = str(InputMap.action_get_events("go_left")[0]).get_slice("(", 1).get_slice(")", 0)
			4:
				$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = str(InputMap.action_get_events("go_right")[0]).get_slice("(", 1).get_slice(")", 0)
			5:
				$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = str(InputMap.action_get_events("use_active_item")[0]).get_slice("(", 1).get_slice(")", 0)
	
				

func _on_key_bind_go_up_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = "[...]"
	$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = str(InputMap.action_get_events("go_down")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = str(InputMap.action_get_events("go_left")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = str(InputMap.action_get_events("go_right")[0]).get_slice("(", 1).get_slice(")", 0)
	$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = str(InputMap.action_get_events("use_active_item")[0]).get_slice("(", 1).get_slice(")", 0)
	input = 1


func _on_key_bind_go_down_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = "[...]"
	$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = str(InputMap.action_get_events("go_up")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = str(InputMap.action_get_events("go_left")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = str(InputMap.action_get_events("go_right")[0]).get_slice("(", 1).get_slice(")", 0)
	$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = str(InputMap.action_get_events("use_active_item")[0]).get_slice("(", 1).get_slice(")", 0)
	input = 2


func _on_key_bind_go_left_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = "[...]"
	$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = str(InputMap.action_get_events("go_up")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = str(InputMap.action_get_events("go_down")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = str(InputMap.action_get_events("go_right")[0]).get_slice("(", 1).get_slice(")", 0)
	$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = str(InputMap.action_get_events("use_active_item")[0]).get_slice("(", 1).get_slice(")", 0)
	input = 3


func _on_key_bind_go_right_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = "[...]"
	$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = str(InputMap.action_get_events("go_up")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = str(InputMap.action_get_events("go_down")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = str(InputMap.action_get_events("go_left")[0]).get_slice("(", 1).get_slice(")", 0)
	$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = str(InputMap.action_get_events("use_active_item")[0]).get_slice("(", 1).get_slice(")", 0)
	input = 4


func _on_key_bind_use_item_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	$UseItemTextBackground4/KeyBindUseItemBackground2/KeyBindUseItem.text = "[...]"
	$GoUpTextBackground/KeyBindGoUpBackground/KeyBindGoUp.text = str(InputMap.action_get_events("go_up")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoDownTextBackground/KeyBindGoDownBackground/KeyBindGoDown.text = str(InputMap.action_get_events("go_down")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoLeftTextBackground2/KeyBindGoLeftBackground2/KeyBindGoLeft.text = str(InputMap.action_get_events("go_left")[0]).get_slice("(", 1).get_slice(")", 0)
	$GoRightTextBackground3/KeyBindGoRightBackground2/KeyBindGoRight.text = str(InputMap.action_get_events("go_right")[0]).get_slice("(", 1).get_slice(")", 0)
	input = 5


func _on_go_back_button_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/options_menu.tscn")
