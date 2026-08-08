extends Node
## 全局模块类型只读表。启动时从 module_types.tres 加载。
## 该表在运行时不可变；不要在这里存任何可变状态。
## module_types.tres 尚未创建（属于 S1 数据层任务），本文件目前是空壳。

const MODULE_TYPES_PATH := "res://levels/module_types.tres"

var _types: Dictionary = {}  # id: String -> ModuleType

func _ready() -> void:
	_load_types()

func _load_types() -> void:
	# TODO(S1): module_types.tres 建好后在这里加载并填充 _types。
	if not ResourceLoader.exists(MODULE_TYPES_PATH):
		return
	# 占位：具体加载逻辑等 ModuleType/ModuleTypeTable 资源类定义后再实现。

func get_type(id: String) -> Resource:
	return _types.get(id, null)

func all_types() -> Array:
	return _types.values()
