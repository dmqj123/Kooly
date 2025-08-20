extends Control
class_name setup_ui

static var ui_scene : int = 1

static var tools : Array[Tool]

static var icons : Array

static var now_choose_tool : int = 1

enum { #当前设置里面类型枚举
	tools_setup = 1,
	pl_setup = 2, #个性化设置
	other_setup = 3,
	about = 4,
	aboutai = 5
}
func _process(delta: float) -> void:
	match ui_scene:
		tools_setup:
			$VScrollBar2/Control1.visible = true
			$VScrollBar2/Control2.visible = false
			$VScrollBar2/Control3.visible = false
			$VScrollBar2/Control4.visible = false
			$VScrollBar2/Control5.visible = false
		pl_setup:
			$VScrollBar2/Control1.visible = false
			$VScrollBar2/Control2.visible = true
			$VScrollBar2/Control3.visible = false
			$VScrollBar2/Control4.visible = false
			$VScrollBar2/Control5.visible = false
		other_setup:
			$VScrollBar2/Control1.visible = false
			$VScrollBar2/Control2.visible = false
			$VScrollBar2/Control3.visible = true
			$VScrollBar2/Control4.visible = false
			$VScrollBar2/Control5.visible = false
		about:
			$VScrollBar2/Control1.visible = false
			$VScrollBar2/Control2.visible = false
			$VScrollBar2/Control3.visible = false
			$VScrollBar2/Control5.visible = false
			$VScrollBar2/Control4.visible = true
		aboutai:
			$VScrollBar2/Control1.visible = false
			$VScrollBar2/Control2.visible = false
			$VScrollBar2/Control3.visible = false
			$VScrollBar2/Control4.visible = false
			$VScrollBar2/Control5.visible = true
	$VScrollBar2/Control1/Label.text = "小工具"+str(now_choose_tool)+":"
	
func _enter_tree() -> void:
	setup_ui.now_choose_tool = 1
	ui_scene = tools_setup
	ui_init()

func _on_button1_pressed() -> void:
	ui_scene = tools_setup
	setup_ui.now_choose_tool = 1

func _on_button2_pressed() -> void:
	ui_scene = pl_setup

func _on_button3_pressed() -> void:
	ui_scene = other_setup

func _on_button4_pressed() -> void:
	ui_scene = about
	
func _on_button_4_pressed() -> void:
	$VScrollBar2/Control5/Label/LineEdit.text = system.dssetup.api_key
	$VScrollBar2/Control5/Label2/LineEdit.text = system.dssetup.api_url
	ui_scene = aboutai

func ui_init():
	#icons = system.check_icons() #BUG
	tools = system.check_tools()
	for i in range($VScrollBar2/Control1/OptionButton.item_count):
		$VScrollBar2/Control1/OptionButton.remove_item(i-1)
	for i in tools:
		$VScrollBar2/Control1/OptionButton.add_item(i.program_name)
	$VScrollBar2/Control1/OptionButton.add_item("无")
	$VScrollBar2/Control4/Label/Label2.text = ProjectSettings.get_setting("application/config/version")


func _on_poss_check_box_toggled(toggled_on: bool) -> void:
	system.setup_info.poss = $VScrollBar2/Control3/CheckBox.button_pressed
	system.save()

func _on_control_2_visibility_changed() -> void:
	var icon_p : String
	if OS.is_debug_build():
		icon_p = system.project_path
	else:
		icon_p = OS.get_executable_path() + "\\..\\"
	const  PHOTO_SIZE = 120
	if $VScrollBar2/Control2/Label/Sprite2D != null:
		$VScrollBar2/Control2/Label/Sprite2D.texture = ImageTexture.create_from_image(Image.load_from_file(icon_p+system.setup_info.icon))
		$VScrollBar2/Control2/Label/Sprite2D.scale =  Vector2(PHOTO_SIZE / float($VScrollBar2/Control2/Label/Sprite2D.texture.get_height()),PHOTO_SIZE / float($VScrollBar2/Control2/Label/Sprite2D.texture.get_width()))
	if system.is_ok:
		match system.setup_info.size:
			1:
				$VScrollBar2/Control2/Label2/OptionButton.selected = 0
			2:
				$VScrollBar2/Control2/Label2/OptionButton.selected = 1
			3:
				$VScrollBar2/Control2/Label2/OptionButton.selected = 2

func _on_resume_button_pressed() -> void:
	var ini_path : String
	if OS.is_debug_build():
		ini_path = "res://deploy.ini"
	else:
		ini_path = OS.get_executable_path() + "\\..\\deploy.ini"
	system.save_to_file(ini_path,'poss : false\nsize : 2\ntool1 : "null"\ntool2 : "null"\ntool3 : "null"\ntool4 : "null"\nicon : "icon/bot1.png"\nif_poss_rs : false')
	system.setup_info = system.get_setup_info()
	ui_init()

func _on_change_size_button_item_selected(index: int) -> void:
	match $VScrollBar2/Control2/Label2/OptionButton.get_item_text(index):
		"大":
			system.setup_info.size = 3
		"中":
			system.setup_info.size = 2
		"小":
			system.setup_info.size = 1

func _on_manage_tools_button_pressed() -> void:
	$Tool_manage_window.visible = true


func _on_tool_manage_window_close_requested() -> void:
	$Tool_manage_window.visible = false


func _on_guanwang_button_pressed() -> void:
	OS.shell_open("https://kooly.faistudio.top/")


func on_aisetup_RTD() -> void:
	#当Ai设置的恢复默认选项被按下
	system.dssetup.model_name = "deepseek-chat"
	system.dssetup.api_key = ""
	system.dssetup.api_url = "https://apideepseekcom/v1/chat/completions"
	system.deepseek_setup.save_aisetup(system.dssetup)


func change_api_key(new_text: String) -> void:
	system.dssetup.api_key = new_text
	system.dssetup.save_aisetup(system.dssetup)

func change_api_url(new_text: String) -> void:
	system.dssetup.api_url = new_text
	system.dssetup.save_aisetup(system.dssetup)
