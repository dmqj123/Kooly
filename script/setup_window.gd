extends Window
class_name setup_window
static var sn : Window

func _ready() -> void:
	sn=self

func _on_close_requested() -> void:
	self.hide()
	system.save_setup() #保存更改
	robot.tool_init() #刷新小工具配置
