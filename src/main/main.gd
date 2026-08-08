extends Node
## 启动入口。只做初始化跳转，不持有任何画面逻辑。
## ScreenContainer 是 SceneRouter 挂载/切换当前画面的位置。

func _ready() -> void:
	SceneRouter.goto_main_menu()
