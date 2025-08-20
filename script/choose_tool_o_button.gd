extends Node

func on_button_pressed():
	match self.name:
		"Button1":
			setup_ui.now_choose_tool = 1
		"Button2":
			setup_ui.now_choose_tool = 2
		"Button3":
			setup_ui.now_choose_tool = 3
		"Button4":
			setup_ui.now_choose_tool = 4
