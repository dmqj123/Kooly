extends CheckBox

func _process(delta: float) -> void:
	if system.setup_info != null:
		self.button_pressed = system.setup_info.poss
		set_process(false)
