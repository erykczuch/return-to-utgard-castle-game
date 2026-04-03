extends Area2D


var items = [
	preload("res://scenes/Items/belt_of_strength.tscn"),           # 0
	preload("res://scenes/Items/speed_shoes.tscn"),                # 1
	preload("res://scenes/Items/heart_container.tscn"),            # 2
	preload("res://scenes/Items/mining_equipment.tscn"),           # 3
	preload("res://scenes/Items/chainmail.tscn"),                  # 4
	
	preload("res://scenes/Items/advanced_mining_equipment.tscn"),  # 5
	preload("res://scenes/Items/adrenaline.tscn"),                 # 6
	preload("res://scenes/Items/berserker_armor.tscn"),            # 7
	preload("res://scenes/Items/morphine.tscn"),                   # 8
	preload("res://scenes/Items/visier.tscn"),                     # 9
	
	preload("res://scenes/Items/Hunters_coat.tscn"),               # 10
	preload("res://scenes/Items/Dice.tscn")                        # 11
]


var rare_items = [3, 11]        # 1 ponowne losowanie
var very_rare_items = [0, 7, 5]     # 2 ponowne losowania

var hit_counter := {}

func _ready():
	spawn_random_item()


func required_hits(item_id: int) -> int:
	if item_id in very_rare_items:
		return 3
	elif item_id in rare_items:
		return 2
	return 1


func spawn_random_item():
	var available := []

	for i in range(items.size()):
		if Stats_auto.used_items[i] == 0:
			available.append(i)

	if available.is_empty():
		return

	while true:
		var item_id: int = available.pick_random()

		if not hit_counter.has(item_id):
			hit_counter[item_id] = 0

		hit_counter[item_id] += 1

		if hit_counter[item_id] >= required_hits(item_id):
			var instance = items[item_id].instantiate()
			add_child(instance)

			Stats_auto.used_items[item_id] = 1
			hit_counter.erase(item_id)
			break
