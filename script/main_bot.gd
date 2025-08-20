extends CharacterBody2D
class_name robot

var is_head_on_float : bool = false
var is_mouse_on_head : bool = false

static var this : Node2D

static var is_icon_ta : bool

var RemoteServiceThread : Thread = null

func _ready() -> void:
	this=self
	get_window().always_on_top = true
	system.get_globalpath()
	system.temp_info = system.get_temp_info()  #初始化读取user文件夹
	system.setup_info = system.get_setup_info()  #初始化设置信息，更新设置
	system.dssetup = system.deepseek_setup.get_setup() #初始化Ai设置
	using_setup();
	system.is_ok = true
	is_icon_ta = (system.setup_info.icon == "icon/koolyrobot.png") || (system.setup_info.icon == "icon/bot1.png")
	if !is_icon_ta:
		$AnimationPlayer.play("close_eye")
	
func _process(delta: float) -> void:
	$Area2D_head/MeshInstance2D.visible = is_mouse_on_head
	$right_window.position = Vector2(get_window().position.x +130,get_window().position.y - 200)
	if Input.is_action_pressed("mouse_left"):
		if is_head_on_float:
			if $right_window.visible == false && !system.is_mouse_on_rm:
				$AnimationPlayer.play("close_eye")
				get_window().position += Vector2i(get_global_mouse_position().x - 125,get_global_mouse_position().y - 80)
			elif $right_window.visible == true:
				if !system.is_mouse_on_rm:
					$right_window.visible = false
	if Input.is_action_just_released("mouse_left"):
		if is_icon_ta:
			$AnimationPlayer.play("blink")
			
	if Input.is_action_just_pressed("mouse_right"):
		$right_window.visible = true
func on_mouse_touth(area : Area2D):
	match area.name:
		"Area2D_head":
			is_head_on_float = true
			is_mouse_on_head = true
		"Area2D_all":
			var anipl : AnimationPlayer = $Control.get_node("Node").get_node("AnimationPlayer") as AnimationPlayer
			anipl.play("enter")
			
func exit_mouse(area : Area2D):
	match area.name:
		"Area2D_all":
			is_head_on_float = false
			if is_icon_ta:
				$AnimationPlayer.play("blink")
			var anipl : AnimationPlayer = $Control.get_node("Node").get_node("AnimationPlayer") as AnimationPlayer
			if anipl.is_playing():
				if anipl.current_animation == "enter":
					var i = anipl.get_current_animation_position()
					anipl.play("exit")
					anipl.seek(i)
			else:
				anipl.play("exit",true)
		"Area2D_head":
			is_mouse_on_head = false

static func tool_init():
	var ti1 : TextureButton = dock.this.get_node("Node").get_node("MeshInstance2D").get_node("TextureButton") as TextureButton
	var ti2 : TextureButton = dock.this.get_node("Node").get_node("MeshInstance2D2").get_node("TextureButton") as TextureButton
	var ti3 : TextureButton = dock.this.get_node("Node").get_node("MeshInstance2D3").get_node("TextureButton") as TextureButton
	var ti4 : TextureButton = dock.this.get_node("Node").get_node("MeshInstance2D4").get_node("TextureButton") as TextureButton
	
	var p : String
	if OS.is_debug_build():
		p = "J:\\zzx\\Code\\Godot\\Kooly\\kooly\\exp\\"
	else:
		p = OS.get_executable_path() + "\\..\\exp\\"
		
	const ICON_SIZE : float = 70.00000000000000000000000000000000 #工具图标的大小
	if system.setup_info.tool1_path != null:
		if(Image.load_from_file(p + system.setup_info.tool1_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool1_path).icon_path) != null):
			ti1.texture_normal = ImageTexture.create_from_image(Image.load_from_file(p + system.setup_info.tool1_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool1_path).icon_path))
			ti1.scale = Vector2(ICON_SIZE / float(ti1.texture_normal.get_width()),ICON_SIZE / float(ti1.texture_normal.get_height()))
	if system.setup_info.tool2_path != null:
		if(Image.load_from_file(p + system.setup_info.tool2_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool2_path).icon_path) != null):
			ti2.texture_normal = ImageTexture.create_from_image(Image.load_from_file(p + system.setup_info.tool2_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool2_path).icon_path))
			ti2.scale = Vector2(ICON_SIZE / float(ti2.texture_normal.get_width()),ICON_SIZE / float(ti2.texture_normal.get_height()))
		
	if system.setup_info.tool3_path != null:
		if(Image.load_from_file(p + system.setup_info.tool3_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool3_path).icon_path) != null):
			ti3.texture_normal = ImageTexture.create_from_image(Image.load_from_file(p + system.setup_info.tool3_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool3_path).icon_path))
			ti3.scale = Vector2(ICON_SIZE / float(ti3.texture_normal.get_width()),ICON_SIZE / float(ti3.texture_normal.get_height()))
	
	if system.setup_info.tool4_path != null:
		if(Image.load_from_file(p + system.setup_info.tool4_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool4_path).icon_path) != null):
			ti4.texture_normal = ImageTexture.create_from_image(Image.load_from_file(p + system.setup_info.tool4_path + "/../" + system.get_info_from_expini(p + system.setup_info.tool4_path).icon_path))
			ti4.scale = Vector2(ICON_SIZE / float(ti4.texture_normal.get_width()),ICON_SIZE / float(ti4.texture_normal.get_height()))
		
func using_setup():
	self.get_window().position = system.temp_info.last_pos
	tool_init() #加载小工具
	icon_init() #加载图标
	size_init()
	
	#内置小工具的操作
	
	if(system.setup_info.if_poss_rs):
		var p : String
		if OS.is_debug_build():
			p = system.project_path+"exp\\KoolyRemoteService\\KoolyAppBackGround.exe"
		else:
			p = OS.get_executable_path() + "\\..\\exp\\KoolyRemoteService\\KoolyAppBackGround.exe"
	
		#如果p存在
		if FileAccess.file_exists(p):
			RemoteServiceThread = Thread.new()
			var callable = Callable(self, "run_remote_back")
			RemoteServiceThread.start(callable)
		
		
func run_remote_back():
	var p : String
	if OS.is_debug_build():
		p = system.project_path+"exp\\KoolyRemoteService\\KoolyAppBackGround.exe"
	else:
		p = OS.get_executable_path() + "\\..\\exp\\KoolyRemoteService\\KoolyAppBackGround.exe"
	var output = []
	OS.execute(p, ["-h"], output)

func _exit_tree() -> void:
	system.save()
	print("out:")
	print(system.cmd_out_list)

func icon_init():
	const ICON_SIZE : float = 65
	var bottex_node : Sprite2D = self.get_node("BotTex") as Sprite2D
	var p : String
	if OS.is_debug_build():
		p = system.project_path
	else:
		p = OS.get_executable_path() + "\\..\\"
	bottex_node.texture = ImageTexture.create_from_image(Image.load_from_file(p+system.setup_info.icon))
	bottex_node.scale = Vector2(ICON_SIZE / float(bottex_node.texture.get_width()),ICON_SIZE / float(bottex_node.texture.get_height()))

func size_init():
	var si : int = system.setup_info.size
	var vec2 : Vector2
	match si:
		1:
			vec2 = Vector2(150,150)
		2:
			vec2 = Vector2(250,250)
		3:
			vec2 = Vector2(350,350)
		_:
			system.setup_info.size = 2
			vec2 = Vector2(250,250)
	self.get_window().size = vec2
