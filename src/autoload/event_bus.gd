extends Node
## 全局信号中枢。只声明 signal，不存状态、不写逻辑。
## 跨层/跨模块通信走这里；同层父子之间直连 signal，不走这里。
## 完整契约见 PROJECT_NOTES.md 第四部分 · 第 6 节。

# —— 网格与模块 ——
signal grid_changed(reason: String)
signal module_placed(slot_id: String)
signal module_removed(slot_id: String)

# —— 约束与泡泡图 ——
signal constraint_status_updated(status: Array)
signal all_constraints_satisfied()

# —— 评分 ——
signal submit_requested()
signal score_ready(result: Resource)
signal diagnostic_focused(cells: Array)

# —— 编辑与模式 ——
signal history_changed(can_undo: bool, can_redo: bool)
signal edit_mode_changed(mode: int)

# —— 流程 ——
signal level_loaded(level_data: Resource)
signal level_exited()
