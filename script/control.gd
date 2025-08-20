extends Control
class_name dock

static var is_dock_on : bool  = false #是否打开工具栏

var tool1_t : Thread = null
var tool2_t : Thread = null
var tool3_t : Thread = null
var tool4_t : Thread = null

static var this : Control

func _on_area_2d_ui_area_entered(area: Area2D) -> void:
	if area.name == "Area2D_mouse":
		system.is_mouse_on_rm = true

func _on_area_2d_ui_area_exited(area: Area2D) -> void:
	if area.name == "Area2D_mouse":
		system.is_mouse_on_rm = false

var p : String
var output = []

func _ready() -> void:
	this = self as Control
	if OS.is_debug_build():
		p = system.project_path+"exp\\"
	else:
		p = OS.get_executable_path() + "\\..\\exp\\"
	

func run_tool1():
	OS.execute(p + system.setup_info.tool1_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool1_path).program_path, [], output)

func run_tool2():
	OS.execute(p + system.setup_info.tool2_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool2_path).program_path, [], output)

func run_tool3():
	OS.execute(p + system.setup_info.tool3_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool3_path).program_path, [], output)

func run_tool4():
	OS.execute(p + system.setup_info.tool4_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool4_path).program_path, [], output)


func _on_button1_pressed() -> void:
	if system.is_mouse_on_rm:
		print("工具1触发")
		if system.setup_info.tool1_path != "":
			tool1_t = Thread.new()
			var callable = Callable(self, "run_tool1")
			tool1_t.start(callable)

func _on_button2_pressed() -> void:
	if system.is_mouse_on_rm:
		print("工具2触发")
		if system.setup_info.tool2_path != "":
			tool2_t = Thread.new()
			var callable = Callable(self, "run_tool2")
			tool2_t.start(callable)

func _on_button3_pressed() -> void:
	if system.is_mouse_on_rm:
		print("工具3触发")
		if system.setup_info.tool3_path != "":
			tool3_t = Thread.new()
			var callable = Callable(self, "run_tool3")
			tool3_t.start(callable)

func _on_button4_pressed() -> void:
	if system.is_mouse_on_rm:
		print("工具4触发")
		if system.setup_info.tool1_path != "":
			tool4_t = Thread.new()
			var callable = Callable(self, "run_tool4")
			tool4_t.start(callable)
