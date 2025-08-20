extends Node
class_name system

static var project_path = "J:\\zzx\\Code\\Godot\\Kooly\\kooly\\"

static var cmd_out_list : Array[String]

static var is_mouse_on_rm

static var setup_info : Setup_info
static var dssetup : deepseek_setup = deepseek_setup.new()

static var temp_info : Temp_info

static var is_ok : bool = false

static var global_path : String

static var tool1 : Tool = Tool.new()
static var tool2 : Tool = Tool.new()
static var tool3 : Tool = Tool.new()
static var tool4 : Tool = Tool.new()

static func get_globalpath():
	if OS.is_debug_build():
		global_path = "res://"
	else:
		global_path = OS.get_executable_path() + "\\..\\"

static func Shutdown():
	run_cmd("shutdown -s -t 0")

static func run_cmd(command : String):
	OS.execute("CMD.exe", ["/C", command], cmd_out_list)

static func check_tools()->Array[Tool]:
	#扫描目录下存在的小工具
	var tools : Array[Tool] = []
	if is_ff_ex():
		var toolfelist = get_folder_names_with_diraccess(global_path + "exp/")
		for i in toolfelist:
			var program_path
			var icon_path
			var program_name
			var dp : String = global_path + "exp/" + i
			if (FileAccess.file_exists(dp + "/exp.ini")):
				#如果存在配置文件
				var ini_string = load_from_file(dp + "/exp.ini")
				var info_list = ini_string.split("\n")
				for i2 in info_list:
					var infol2 = i2.split('"')
					match infol2[0]:
						"program_path : ":
							program_path = infol2[1]
						"icon_path : ":
							icon_path = infol2[1]
						"program_name : ":
							program_name = infol2[1]
				var tool : Tool = Tool.new()
				tool.program_name = program_name
				tool.program_path = program_path
				tool.icon_path = icon_path
				tools.append(tool)
			else:
				pass
	else:
		#TODO
		pass#没有配置文件的错误处理
		
	
	return tools
	
static func is_ff_ex():
	get_globalpath()
	#是否存在exp文件夹
	return DirAccess.open(global_path).dir_exists("exp")

static func is_deploy_ex()->bool:
	#deploy.ini是否存在
	return FileAccess.file_exists(global_path + "deploy.ini")

static func get_folder_names_with_diraccess(path):
	#查找指定目录下的文件夹
	var folder_names = []
	var dir_access = DirAccess.open(path)
	if dir_access:
		dir_access.list_dir_begin()
		var file_name = dir_access.get_next()
		while file_name != "":
			if dir_access.current_is_dir():
				folder_names.append(file_name)
			file_name = dir_access.get_next()
		dir_access.list_dir_end()
	else:
		print("无法打开路径: " + path)
	return folder_names

static func load_from_file(path : String):
	#扫描文本文件的字符串
	var file = FileAccess.open(path, FileAccess.READ)
	var content = file.get_as_text()
	return content

static func save_to_file(path,content):
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(content)

static func get_setup_info()->Setup_info:
	#获取设置信息
	var ini_info : String
	var setup_info1 : Setup_info = Setup_info.new()
	
	ini_info = load_from_file(global_path + "deploy.ini")
	
	var info_list = ini_info.split("\n")
	
	for i in info_list:
		var thisline = i.split(":")
		match thisline[0]:
			"poss ":
				match thisline[1]:
					" true":
						setup_info1.poss = true
					" false":
						setup_info1.poss = false
			"size ":
				match thisline[1]:
					" 1":
						setup_info1.size = 1
					" 2":
						setup_info1.size = 2
					" 3":
						setup_info1.size = 3
			"tool1 ":
				var t = str(thisline[1])
				#检查是否存在引号分隔的内容
				var split_result = t.split('"')
				if split_result.size() == 2 && split_result[1] != "null":
					setup_info1.tool1_path = t
			"tool2 ":
				var t = str(thisline[1]).split('"')[1]
				if t == "null":
					pass
				else:
					setup_info1.tool2_path = t
			"tool3 ":
				var t = str(thisline[1]).split('"')[1]
				if t == "null":
					pass
				else:
					setup_info1.tool3_path = t
			"tool4 ":
				var t = str(thisline[1]).split('"')[1]
				if t == "null":
					pass
				else:
					setup_info1.tool4_path = t
			"icon ":
				var t = str(thisline[1]).split('"')[1]
				if t == "null":
					pass
				else:
					setup_info1.icon = t
			"if_poss_rs ":
				match thisline[1]:
					" true":
						setup_info1.if_poss_rs = true
					" false":
						setup_info1.if_poss_rs = false
	print(setup_info1)
	return setup_info1

static func get_info_from_expini(path : String)->Tool:
	#通过exp.ini获取Tool
	var tool : Tool = Tool.new()
	if FileAccess.file_exists(path):
		var ini_string = load_from_file(path)
		var info_list = ini_string.split("\n")
		var program_path : String
		var icon_path : String
		var program_name : String
		for i2 in info_list:
			var infol2 = i2.split('"')
			match infol2[0]:
				"program_path : ":
					program_path = infol2[1]
				"icon_path : ":
					icon_path = infol2[1]
				"program_name : ":
					program_name = infol2[1]
		tool.program_name = program_name
		tool.program_path = program_path
		tool.icon_path = icon_path
	else:
		print('找不到路径"' + path + '"')
	
	return tool

static func get_temp_info()->Temp_info:
	var tinfo : Temp_info = Temp_info.new()
	var temp_path : String = "user://temp.ini"
	if FileAccess.file_exists(temp_path):
		var lines = load_from_file(temp_path).split("\n")
		for line in lines:
			var li = line.split(":")
			match li[0]:
				"last_pos ":
					tinfo.last_pos.x = float(str(line.split(" ")[2]).split(",")[0])
					tinfo.last_pos.y = float(str(line.split(" ")[2]).split(",")[1])
	else:
		tinfo.last_pos = robot.this.get_window().position
	return tinfo

static func save():
	temp_info.last_pos = robot.this.get_window().position
	save_to_file("user://temp.ini","last_pos : " + str(temp_info.last_pos.x) + "," + str(temp_info.last_pos.y))
	if setup_info.poss:
		if file_exists("%AppData%\\Microsoft\\Windows\\Start Menu\\Programs\\Startup\\Kooly"):
			pass
		else:
			run_cmd('mklink "%AppData%\\Microsoft\\Windows\\Start Menu\\Programs\\Startup\\Kooly" "' + OS.get_executable_path()+'"')
	else:
		if file_exists("%AppData%\\Microsoft\\Windows\\Start Menu\\Programs\\Startup\\Kooly"):
			run_cmd('del "'+"%AppData%\\Microsoft\\Windows\\Start Menu\\Programs\\Startup\\Kooly"+'"')
		else:
			pass
	if setup_info != get_setup_info():
		save_setup()
	
static func save_setup():
	#保存设置配置
	
	deepseek_setup.save_aisetup(dssetup) #保存Ai设置
	var st : String
	var ini_path : String = global_path + "deploy.ini"
	var t1p : String
	var t2p : String
	var t3p : String
	var t4p : String
	var icp : String
	if setup_info.tool1_path == "":
		t1p = "null"
	else:
		t1p = setup_info.tool1_path
	if setup_info.tool2_path == "":
		t2p = "null"
	else:
		t2p = setup_info.tool2_path
	if setup_info.tool3_path == "":
		t3p = "null"
	else:
		t3p = setup_info.tool3_path
	if setup_info.tool4_path == "":
		t4p = "null"
	else:
		t4p = setup_info.tool4_path
	if setup_info.icon == "" || setup_info.icon == null:
		icp = "null"
	else:
		icp = setup_info.icon
	st = "poss : "+str(setup_info.poss)+"\n"+"size : "+str(setup_info.size)+"\n"+"tool1 : "+'"'+t1p+'"\n'+"tool2 : "+'"'+t2p+'"\n'+"tool3 : "+'"'+t3p+'"\n'+"tool4 : "+'"'+t4p+'"\n'+'icon : "'+icp+'"\n'+"if_poss_rs : "+str(setup_info.poss)
	save_to_file(ini_path,st)

static func file_exists(path : String):
	var out_l : Array
	OS.execute("CMD.exe", ["/C", '@echo "' + path + '"'], out_l)
	var p : String = out_l[0] as String
	p = p.split('"')[1]
	return FileAccess.file_exists(p)

"""
static func check_icons():
	var p : String
	var p2 : String
	if OS.is_debug_build():
		p = "res://icon"
	else:
		p = OS.get_executable_path() + "\\..\\icon\\"
	if OS.is_debug_build():
		p2 = "res://"
	else:
		p2 = OS.get_executable_path() + "\\.."
	
	if DirAccess.open(p2).dir_exists("icon"):
		var file_list
		for i in file_list:
			pass
			#TODO
"""
	
static func show_msg(text : String,title : String):
	#弹出对话框
	run_cmd('mshta vbscript:msgbox("' + text + '",64,"' + title + '")(window.close)')

class deepseek_setup:
	var api_key : String
	var api_url : String
	var model_name : String
	static func get_setup():
		var settings_text : String = system.load_from_file(system.global_path + "exp\\settings\\settings.json")
		#将其转换为json对象
		var settings_json : Dictionary = JSON.parse_string(settings_text)
		var dss : deepseek_setup = deepseek_setup.new()
		dss.api_key = settings_json["model"]["api_key"]
		dss.api_url = settings_json["model"]["url"]
		dss.model_name = settings_json["model"]["name"]
		return dss
	static func save_aisetup(ds : deepseek_setup):
		var setup_string : String = '{\n"model": {\n"name": "'+ds.model_name+'",\n"url": "'+ds.api_url+'",\n"api_key" : "'+ds.api_key+'"\n}\n}'
		system.save_to_file(system.global_path + "exp\\settings\\settings.json",setup_string)
