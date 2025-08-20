extends Control
class_name tools_manage

var p : String

var msg_t : Thread = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if OS.is_debug_build():
		p = system.project_path
	else:
		p = OS.get_executable_path() + "\\..\\exp\\"
	_on_shuaxin_button_pressed()


func _on_shuaxin_button_pressed() -> void:
	setup_ui.tools = system.check_tools()
	ren_tools()
	
func ren_tools():
	#刷新小工具
	$MeshInstance2D/ItemList.clear() #删除所有项
	for i in setup_ui.tools:
		$MeshInstance2D/ItemList.add_item(i.program_name)


func _on_add_tool_button_pressed() -> void:
	msg_t = Thread.new()
	var callable : Callable = Callable(self,"show_msg_addtool")
	msg_t.start(callable)

func _on_del_tool_button_pressed() -> void:
	msg_t = Thread.new()
	var callable : Callable = Callable(self,"show_msg_deltool")
	msg_t.start(callable)
	
	var n = $MeshInstance2D/ItemList.get_selected_items()
	if len(n) != 0:
		var now_choose : String = $MeshInstance2D/ItemList.get_item_text(n[0])
		#system.run_cmd("del " + p + now_choose) #BUG
	else:
		pass #当前没有选中项


func _on_download_tool_button_pressed() -> void:
	OS.shell_open("https://kooly.us.kg/")

func show_msg_deltool():
	system.show_msg("请自行前往文件夹删除小工具","Kooly小工具管理")
	OS.shell_open(p)

func show_msg_addtool():
	system.show_msg("请自行前往文件夹添加小工具","Kooly小工具管理")
	OS.shell_open(p)
