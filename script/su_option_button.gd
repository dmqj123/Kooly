extends OptionButton

var p : String

func _ready() -> void:
	if OS.is_debug_build():
		p = system.project_path
	else:
		p = OS.get_executable_path() + "\\..\\exp\\"

func _process(delta: float) -> void:
	var tool_path : String
	var tool_name : String
	#下面匹配该列表的每一项，找出指定名称的一项，并将其正在选中的项更改为该项
	match setup_ui.now_choose_tool:
		1:
			tool_path = system.setup_info.tool1_path
		2:
			tool_path = system.setup_info.tool2_path
		3:
			tool_path = system.setup_info.tool3_path
		4:
			tool_path = system.setup_info.tool4_path
	
	var ttt : Tool
	if tool_path == "":
		tool_name = "无"
	else :
		ttt = get_des_tool(setup_ui.now_choose_tool)
		tool_name = ttt.program_name #获取现在所需显示的工具名称
	for i in range(0,self.item_count):
		if get_item_text(i) == tool_name:
			self.selected = i
	if(ttt != null):
		ttt.queue_free()
	
	

func get_des_tool(sn : int):
	match sn:
		1:
			return system.get_info_from_expini(p + system.setup_info.tool1_path)
		2:
			return system.get_info_from_expini(p + system.setup_info.tool2_path)
		3:
			return system.get_info_from_expini(p + system.setup_info.tool3_path)
		4:
			return system.get_info_from_expini(p + system.setup_info.tool4_path)

func _on_item_selected(index: int) -> void:
	#接下来遍历setup_ui.tools找到匹配当前选中项的名字
	if get_item_text(index) == "无":
		match setup_ui.now_choose_tool:
			1:
				system.setup_info.tool1_path = ""
			2:
				system.setup_info.tool2_path = ""
			3:
				system.setup_info.tool3_path = ""
			4:
				system.setup_info.tool4_path = ""
	else:
		for i in setup_ui.tools:
			if i.program_name == get_item_text(index):
				match setup_ui.now_choose_tool:
					1:
						system.setup_info.tool1_path = i.program_name + '\\' + "exp.ini"
					2:
						system.setup_info.tool2_path = i.program_name + '\\' + "exp.ini"
					3:
						system.setup_info.tool3_path = i.program_name + '\\' + "exp.ini"
					4:
						system.setup_info.tool4_path = i.program_name + '\\' + "exp.ini"

#
#                       _oo0oo_
#                      o8888888o
#                      88" . "88
#                      (| -_- |)
#                      0\  =  /0
#                    ___/`---'\___
#                  .' \\|     |// '.
#                 / \\|||  :  |||// \
#                / _||||| -:- |||||- \
#               |   | \\\  -  /// |   |
#               | \_|  ''\---/''  |_/ |
#               \  .-\__  '-'  ___/-. /
#             ___'. .'  /--.--\  `. .'___
#          ."" '<  `.___\_<|>_/___.' >' "".
#         | | :  `- \`.;`\ _ /`;.`/ - ` : | |
#         \  \ `_.   \_ __\ /__ _/   .-` /  /
#     =====`-.____`.___ \_____/___.-`___.-'=====
#                       `=---='
#
#
#     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#
#               佛祖保佑         永无BUG
	
