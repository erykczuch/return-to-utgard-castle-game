extends Area2D
var price = 0

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if(price == 0):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/pickup.mp3")
		if (price <= body.coins):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/buy.mp3") 
			if body.max_max_health > body.max_health:
				body.max_health += 2
				body.health += 2
			else:
				body.health += 2
			if body.health > body.max_health:
				body.health = body.max_health
			body.coins -= price
			queue_free()

func show_price():
	$price_text.text = str(price) + "$"
