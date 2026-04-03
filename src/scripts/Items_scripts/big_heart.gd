extends Area2D

var price = 0

func _on_body_entered(body: Node2D) -> void:
	if body is Player && (price <= body.coins):
		Soundbox_auto.playsound_multiple("res://assets/SFX-Music/entity/taking dmg/Hit_flesh1.mp3")
		body.coins -= price
		if body.max_health > body.health:
			body.health += 2 + body.items_effects[2]
		if body.health > body.max_health:
			body.health = body.max_health
		queue_free()

func show_price():
	$price_text.text = str(price) + "$"
