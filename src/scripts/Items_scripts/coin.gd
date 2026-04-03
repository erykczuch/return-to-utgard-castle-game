extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/buy.mp3") 
		body.coins += 1
		queue_free()
