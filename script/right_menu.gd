extends Control

func _on_button_pressed() -> void:
	system.save()
	get_tree().quit()


func _on_area_2d_ui_area_entered(area: Area2D) -> void:
	if area.name == "Area2D_mouse":
		system.is_mouse_on_rm = true


func _on_area_2d_ui_area_exited(area: Area2D) -> void:
	if area.name == "Area2D_mouse":
		system.is_mouse_on_rm = false


func _on_button_setup_pressed() -> void:
	setup_window.sn.show()
