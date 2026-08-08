extends Node
## 存读玩家进度：已解锁关卡、每关最佳分数与等级。
## 只关心"关卡编号 -> 进度数据"，不关心关卡内容细节。
## 实际存读逻辑属于 S7（外壳与存档），本文件目前是空壳。

const SAVE_PATH := "user://progress.save"

var _unlocked_levels: Array[String] = ["level_01"]
var _best_scores: Dictionary = {}  # level_id: String -> {total: float, grade: String}

func _ready() -> void:
	load_progress()

func is_unlocked(level_id: String) -> bool:
	return _unlocked_levels.has(level_id)

func unlock_level(level_id: String) -> void:
	if not _unlocked_levels.has(level_id):
		_unlocked_levels.append(level_id)

func record_score(level_id: String, total: float, grade: String) -> void:
	var prev: Dictionary = _best_scores.get(level_id, {})
	if prev.is_empty() or total > float(prev.get("total", 0.0)):
		_best_scores[level_id] = {"total": total, "grade": grade}

func best_score_for(level_id: String) -> Dictionary:
	return _best_scores.get(level_id, {})

func save_progress() -> void:
	# TODO(S7): 序列化 _unlocked_levels / _best_scores 写入 SAVE_PATH。
	pass

func load_progress() -> void:
	# TODO(S7): 从 SAVE_PATH 读回并校验（配合 ModuleRegistry 已加载的类型表）。
	pass
