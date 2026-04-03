extends AudioStreamPlayer2D


func remove_self():
	queue_free()

func play_sound(path):
	#print(path)
	var sfx = load(path)
	self.finished.connect(remove_self)
	self.bus = "sound"
	set_stream(sfx)
	play()
