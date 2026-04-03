extends Node2D

@onready var sprite = $Sprite2D
@onready var text = $Label
@onready var text_name = $Item_name
@onready var text_short = $short_description

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Stats_auto.item_glossary_show == 1:
		sprite.texture = preload("res://assets/Items/coin.png")
		text_name.text = "Coin"
		text_short.text = "Few grams of silver"
		text.text = "Used in stores to buy items.\n\nAn old coin, minted in times long past.\n\nThe obverse bears the likeness of one of the ancient rulers; the reverse depicts a deity—according to some, the most zealous of the faithful."
	elif Stats_auto.item_glossary_show == 2:
		sprite.texture = preload("res://assets/Items/small_heart.png")
		text_name.text = "Small Piece of Philosopher's Stone"
		text_short.text = "In your veins"
		text.text = "Heals for half a heart.\n\nA reddish, thick, and sticky substance. Neither stone nor liquid. Abundant in the dungeon.\n\nThis particular sample has been sealed in an ampoule to minimize the risk."
	elif Stats_auto.item_glossary_show == 3:
		sprite.texture = preload("res://assets/Items/health_big.png")
		text_name.text = "Large Piece of Philosopher's Stone"
		text_short.text = "In your veins"
		text.text = "Heals for a full heart.\n\nA reddish, thick, and sticky substance. Neither stone nor liquid. Abundant in the dungeon.\n\nThe bubble that has formed gurgles and corrodes everything non-living it touches."
	elif Stats_auto.item_glossary_show == 4:
		sprite.texture = preload("res://assets/Items/heart_container.png")
		text_name.text = "Spine Worm"
		text_short.text = "Gets inside"
		text.text = "Increses maximum Health.\n\nThe remains of one of the unfortunates, slightly putrid.\n\nYou have seen how they are made."
	elif Stats_auto.item_glossary_show == 5:
		sprite.texture = preload("res://assets/Items/Adrenaline.png")
		text_name.text = "Adrenaline"
		text_short.text = "Artificial"
		text.text = "Heals for half a hearth and increases speed.\n\nA syringe filled with a transparent liquid, synthesized on site.\n\nThe process of obtaining the fluid through alchemy is not particularly complicated. Thanks to this, it was distributed to the builders and the staff."
	elif Stats_auto.item_glossary_show == 6:
		sprite.texture = preload("res://assets/Items/speed_shoes.png")
		text_name.text = "Sturdy Boots"
		text_short.text = "Protection for toes"
		text.text = "Increases speed\n\nIt’s better to run in shoes, isn’t it?"
	elif Stats_auto.item_glossary_show == 7:
		sprite.texture = preload("res://assets/Items/Hunters_coat.png")
		text_name.text = "Hunters Coat"
		text_short.text = "Sweet smell"
		text.text = "Increases healing effects.\n\nA thick, black cloak coated with special wax, from distant lands—how it came to be here is unknown.\n\nDespite its elegant cut, the garment was meant for hard labor."
	elif Stats_auto.item_glossary_show == 8:
		sprite.texture = preload("res://assets/Items/mining_equipment.png")
		text_name.text = "Mining Equipment"
		text_short.text = "Hit the rock bottom"
		text.text = "Slows enemies when attacking.\n\nAn iron pickaxe and a few other trinkets, the set was used in constructing the lower sections of the castle.\n\nEven after years, it still holds up quite well."
	elif Stats_auto.item_glossary_show == 9:
		sprite.texture = preload("res://assets/Items/chainmail.png")
		text_name.text = "Chainmail"
		text_short.text = "Lightweight"
		text.text = "Increases armor.\n\nOne of the chainmails used by the castle’s garrison, nothing out of the ordinary."
	elif Stats_auto.item_glossary_show == 10:
		sprite.texture = preload("res://assets/Items/visier.png")
		text_name.text = "Enchanted Glasses"
		text_short.text = "See more"
		text.text = "Show enemies’ health.\n\nEnchanted lenses set in a blue frame, one of the castle instruments used by alchemists."
	elif Stats_auto.item_glossary_show == 11:
		sprite.texture = preload("res://assets/Items/morphine.png")
		text_name.text = "Morphine"
		text_short.text = "Overdose"
		text.text = "Restores life when used.\n\nA small metal container filled with tablets, occasionally used by builders and the garrison.\n\nIt is by no means a local product, yet it remains relatively common in these parts, considering its price."
	elif Stats_auto.item_glossary_show == 12:
		sprite.texture = preload("res://assets/Items/Dice.png")
		text_name.text = "Dice"
		text_short.text = "Always bet on nothing"
		text.text = "When used, it transforms into a random item.\n\nAn ordinary gaming die, rough to the touch; when squeezed, you can feel that it is soft inside.\n\nIs it bleeding?"
	elif Stats_auto.item_glossary_show == 13:
		sprite.texture = preload("res://assets/Items/belt_of_strength.png")
		text_name.text = "Belt of Strength"
		text_short.text = "Fitting for a woman"
		text.text = "Doubles strength.\n\nA popular keepsake from the north—favored across all social classes.\n\nThough extremely practical, they have one flaw: they are often too large."
	elif Stats_auto.item_glossary_show == 14:
		sprite.texture = preload("res://assets/Items/advanced_mining_equipment.png")
		text_name.text = "Advanced Mining Equipment"
		text_short.text = "Full of Bad Ideas"
		text.text = "Stops an enemy after attacking twice.\n\nTop-tier mining equipment, reinforced with magic, worth several villages.\n\nImagine this: you’re an ordinary, gray miner somewhere underground, and you see this. It’s tempting to let it “accidentally”… well, accidents underground are everyday bread, and the company only cares about the result."
	elif Stats_auto.item_glossary_show == 15:
		sprite.texture = preload("res://assets/Items/berserker_armor.png")
		text_name.text = "Berserker Armor"
		text_short.text = "Darkness imprisoning me"
		text.text = "Increases armor, attack power, and speed, but at the cost of maximum health and two hearts.\n\nA black, heavy armor, infused with the darkness of its previous owner, a family heirloom.\n\nWearing this armor, you feel it becoming a part of you."

#--------------------------------NPC--------------------------------------------

	elif Stats_auto.item_glossary_show == 100:
		sprite.texture = preload("res://assets/characters/pixil-frame-0.png")
		text_name.text = "Nostradamus"
		text_short.text = "That's you"
		text.text = "A walking corpse. The end is near."
	elif Stats_auto.item_glossary_show == 101:
		sprite.texture = preload("res://assets/characters/vendor.png")
		text_name.text = "Vendor"
		text_short.text = "???"
		text.text = "Someone you know, but you don’t know from where. Better to stick to business."

#--------------------------------Enemis-----------------------------------------
	elif Stats_auto.item_glossary_show == 111:
		sprite.texture = preload("res://assets/characters/enemy.png")
		text_name.text = "Knight"
		text_short.text = "Clunky"
		text.text = "An empty suit of armor animated by a stone. Slow in its movements, it does not pose a significant threat."
	elif Stats_auto.item_glossary_show == 112:
		sprite.texture = preload("res://assets/characters/enemy1.png")
		text_name.text = "Light Knight"
		text_short.text = "Swift-footed"
		text.text = "An empty suit of armor animated by a stone. Thanks to its lighter weight, it is capable of charging, but also easy to knock down. Annoying."
	elif Stats_auto.item_glossary_show == 113:
		sprite.texture = preload("res://assets/characters/mimic.png")
		text_name.text = "Mimic"
		text_short.text = "Who can it be now?"
		text.text = "A monster disguised as a chest, very dangerous when the victim is inattentive.\n\nThis dying and hunted species is a relic of the former abundance of the old world’s monstrosities. Unfortunately, the old ones have a tendency to make their presence known."
	elif Stats_auto.item_glossary_show == 114:
		sprite.texture = preload("res://assets/characters/necromorph.png")
		text_name.text = "Necromorph"
		text_short.text = "The bad idea"
		text.text = "Rather than calling it an organism, this specimen should be compared to an anthropomorphic mass of tissue. To call it a human—despite its origin—would be madness.\n\nFormer prisoners had a chance to transform into one of these eternally regenerating abominations. A true “great work.”"
	elif Stats_auto.item_glossary_show == 115:
		sprite.texture = preload("res://assets/characters/Barbarian.png")
		text_name.text = "Barbarian"
		text_short.text = "Abandoned"
		text.text = "Nomad: one of these groups chose an abandoned castle as their new home to wait out the convergence—they aren’t very intelligent."
	elif Stats_auto.item_glossary_show == 116:
		sprite.texture = preload("res://assets/characters/artorias.png")
		text_name.text = "Knight Artorias"
		text_short.text = "Not from here"
		text.text = "A knight from a faraway land… no, faraway, but in a different sense. One of the elite, likely a member of the monarch’s personal guard. In a way, similar to you.\n\nIt’s strange, isn’t it? You share a similar goal: to get out of this alive—so why fight? Ah, one of you has a worse temper."

	elif Stats_auto.item_glossary_show == -1:
		sprite.texture = preload("res://assets/Books/Book1.png")
		text_name.text = "Wynfryd’s Annal"
		text_short.text = ""
		text.text = "925 – The Margrave of Altdorf, after the fire, oversees the construction of the family’s new residence.\n926 – Construction begins; the Margrave supervises its progress.\n930 – The Margrave departs for the Hoftag; supervision of construction passes to his son, Otto.\n934 – Death of the Margrave on the Teutoburg expedition. Otto becomes head of the family.\n938 – Collapse of one of the towers. Massacre of heretics.\n941 – Illness of Margrave Otto; departure on a pilgrimage.\n947 – Announcement of Otto’s death—known as “the Cruel”; his son Otto becomes head of the family.\n948 – Completion of the Lower Castle. Settlement of the main family.\n949 – Arrival of an alchemist at the court. \n<<drenched in ink>>"
	elif Stats_auto.item_glossary_show == -2:
		sprite.texture = preload("res://assets/Books/Book2.png")
		text_name.text = "Act of Investiture"
		text_short.text = ""
		text.text = "I, the Emperor, lord of Gascony, Mogberg, the land of Renkwi, Upper and Lower Eswitania, the Marches, and all lands in between, hereby grant this land, and its rights, in perpetuity, into the possession of Aldorf and all his descendants."
	elif Stats_auto.item_glossary_show == -3:
		sprite.texture = preload("res://assets/Books/Book3.png")
		text_name.text = "Notes"
		text_short.text = ""
		text.text = "Day 24\nRemoving the organs doesn’t help—maybe more essence? No… that would be wasteful. At the current concentration, it won’t make any difference.\n\nDay 26\nThe wounds are healing worse and worse, despite increased doses.Possible resistance?\n\nDay 27\nA metallic fluid, looking like silver, drips from the heart and stomach.\n\nDay 28\nHE ESCA- <<a straight line of ink moving to the right>>"
	elif Stats_auto.item_glossary_show == -4:
		sprite.texture = preload("res://assets/Books/Book4.png")
		text_name.text = "Observations"
		text_short.text = ""
		text.text = "In the ninth year of the current assembly, a star appeared in the sky. It remained there for four days and four nights before vanishing.\n\nIn the first year of the current assembly, astronomers noticed a black void in the night sky; according to them, it moved sluggishly."
	elif Stats_auto.item_glossary_show == -5:
		sprite.texture = preload("res://assets/Books/Book5.png")
		text_name.text = "Prayer"
		text_short.text = ""
		text.text = "You, who on the firmament kindle your little lights for us. You, who invisibly watch over us. O Noble Flora.\n\nCome and extinguish the flame, so that it may ignite in your home."


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_return_button_2_pressed() -> void:
	Soundbox_auto.playsound_multiple("res://assets/SFX-Music/others/click.mp3")
	get_tree().change_scene_to_file("res://scenes/Menus/menu_glossary.tscn")
