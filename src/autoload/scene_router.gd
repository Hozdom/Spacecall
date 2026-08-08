extends Node
## 唯一负责画面切换的节点：MainMenu / LevelSelect / LevelSession 互斥切换。
## 只关心"切到哪个画面"，不关心画面内部结构。
## 三个画面场景本身尚未创建（属于 S7），本文件目前是空壳。

const SCREEN_CONTAINER_PATH := "/root/Main/ScreenContainer"

var _current_screen: Node = null

func goto_main_menu() -> void:
	push_warning("SceneRouter.goto_main_menu(): MainMenu 场景尚未创建 (S7 任务)")

func goto_level_select() -> void:
	push_warning("SceneRouter.goto_level_select(): LevelSelect 场景尚未创建 (S7 任务)")

func goto_level(level_id: String) -> void:
	push_warning("SceneRouter.goto_level(%s): LevelSession 场景尚未创建 (S7 任务)" % level_id)

func _clear_current_screen() -> void:
	if is_instance_valid(_current_screen):
		_current_screen.queue_free()
	_current_screen = null
