extends Area2D

var price = 0


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if(price == 0):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/pickup.mp3")
		if (price <= body.coins):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/buy.mp3") 
			body.coins -= price
			if body.items_effects[1]==0:
				body.items_effects[0]=1
			Stats_auto.items[3] +=1
			queue_free()

func show_price():
	$price_text.text = str(price) + "$"
