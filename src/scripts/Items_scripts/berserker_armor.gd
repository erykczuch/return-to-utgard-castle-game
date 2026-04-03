extends Area2D

var price = 0

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if(price == 0):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/pickup.mp3")
		if (price <= body.coins):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/buy.mp3") 
			body.coins -= price
			var a = body.armor
			body.armor = 0
			body.takeDamage(2)
			body.armor = a 
			if body.armor +30 > body.max_armor:
				body.armor = 50
			else:
				body.armor+=30
			body.max_health-=1
			body.SPEED += 40
			body.total_dmg+=2
			body.weapon_time2-=0.15
			Stats_auto.items[7] +=1
			queue_free()
		
func show_price():
	$price_text.text = str(price) + "$"
