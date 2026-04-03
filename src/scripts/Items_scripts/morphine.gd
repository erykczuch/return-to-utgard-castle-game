extends Area2D
var price = 0 

var usage = 3

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if(price == 0):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/pickup.mp3")
		if (price <= body.coins):
			Soundbox_auto.playsound_multiple("res://assets/SFX-Music/items/buy.mp3") 
			body.active_item = self
			body.active_item_id = 1
			body.active_item_usage = 3
			Stats_auto.items[8] +=1
			queue_free()

func use(player):
	usage -=1
	player.active_item_usage-=1
	if player.health < player.max_health:
		player.health+=2
	if player.health > player.max_health:
		player.health = player.max_health
	if usage == 0:
		player.active_item_id = 0
		player.active_item = null


func show_price():
	$price_text.text = str(price) + "$"
