# 自动战斗脚本升级方案（5技能 + HP/PP恢复 + 自定义任务）

> 仅用于离线测试与自动化学习。

## 你这次的新需求

- 没有普攻，只有 **5个技能**。
- 增加 **HP 自动恢复**。
- 增加 **PP（技能次数）管理与恢复**。
- 支持 **自定义任务流程**（例如：接任务 -> 打怪 -> 领奖 -> 切图）。

## 核心思路

1. 用模板识别判断当前界面状态（战斗中、任务面板、完成弹窗等）。
2. 战斗时采用技能优先级队列：`skill1 > skill2 > skill3 > skill4 > skill5`。
3. 为每个技能维护 `max_pp` 与 `current_pp`，释放后扣减；不足则跳过。
4. 低血或低PP触发恢复动作：点击背包/药品按钮（模板优先，坐标兜底）。
5. 用任务状态机串起完整流程：`IDLE -> ACCEPT_TASK -> FARM -> TURN_IN -> NEXT_TASK`。

## 建议配置结构（YAML）

```yaml
battle:
  timeout_sec: 90
  hp_low_threshold: 0.30
  pp_low_threshold: 0.15

skills:
  - id: skill1
    priority: 1
    max_pp: 15
    pp_template: templates/pp_skill1.png
    ready_template: templates/skill1_ready.png
    fallback_click: [920, 620]
  - id: skill2
    priority: 2
    max_pp: 10
    pp_template: templates/pp_skill2.png
    ready_template: templates/skill2_ready.png
    fallback_click: [1000, 620]
  - id: skill3
    priority: 3
    max_pp: 10
    pp_template: templates/skill3_ready.png
    ready_template: templates/skill3_ready.png
    fallback_click: [1080, 620]
  - id: skill4
    priority: 4
    max_pp: 5
    pp_template: templates/pp_skill4.png
    ready_template: templates/skill4_ready.png
    fallback_click: [1160, 620]
  - id: skill5
    priority: 5
    max_pp: 5
    pp_template: templates/pp_skill5.png
    ready_template: templates/skill5_ready.png
    fallback_click: [1240, 620]

recover:
  hp_item_button: templates/hp_item_button.png
  pp_item_button: templates/pp_item_button.png
  backpack_button: templates/backpack_button.png
  fallback:
    hp_item: [1180, 130]
    pp_item: [1120, 130]

# 可自由扩展任务步骤
quests:
  daily_farm:
    - action: click_template
      target: task_board
      timeout_sec: 8
    - action: click_template
      target: accept_button
      timeout_sec: 8
    - action: wait_template
      target: battle_start
      timeout_sec: 20
    - action: run_battle_loop
      timeout_sec: 300
    - action: click_template
      target: submit_button
      timeout_sec: 10
```

## 战斗循环关键伪代码

```python
def battle_loop(ctx):
    battle_start = now()
    while True:
        detect = vision.detect_all()

        if detect.battle_end:
            return "BATTLE_END"

        if now() - battle_start > cfg.battle.timeout_sec:
            actions.go_back_retry()
            return "TIMEOUT"

        hp_ratio = vision.estimate_hp_ratio()
        if hp_ratio < cfg.battle.hp_low_threshold:
            actions.recover_hp()
            continue

        # 读取/估算总PP比例（可用OCR或数字模板）
        pp_ratio = pp_manager.estimate_total_pp_ratio(detect)
        if pp_ratio < cfg.battle.pp_low_threshold:
            actions.recover_pp()
            continue

        # 五技能优先级释放（无普攻分支）
        casted = False
        for sk in skills_sorted_by_priority:
            if pp_manager.has_pp(sk.id) and detect.skill_ready(sk.id):
                actions.cast_skill(sk)
                pp_manager.consume(sk.id, 1)
                casted = True
                break

        if not casted:
            # 没有可放技能时优先尝试补PP
            actions.recover_pp()
```

## 可复用的最小 Python 片段（PP 管理器）

```python
from dataclasses import dataclass

@dataclass
class SkillPP:
    skill_id: str
    max_pp: int
    current_pp: int


class PPManager:
    def __init__(self, skill_defs: list[dict]):
        self.skills = {
            s["id"]: SkillPP(s["id"], s["max_pp"], s["max_pp"])
            for s in skill_defs
        }

    def has_pp(self, skill_id: str) -> bool:
        return self.skills[skill_id].current_pp > 0

    def consume(self, skill_id: str, cost: int = 1):
        pp = self.skills[skill_id]
        pp.current_pp = max(0, pp.current_pp - cost)

    def restore_all(self):
        for pp in self.skills.values():
            pp.current_pp = pp.max_pp

    def restore_partial(self, amount: int):
        for pp in self.skills.values():
            pp.current_pp = min(pp.max_pp, pp.current_pp + amount)

    def total_ratio(self) -> float:
        total_cur = sum(s.current_pp for s in self.skills.values())
        total_max = sum(s.max_pp for s in self.skills.values())
        return (total_cur / total_max) if total_max else 0.0
```

## 自定义任务（Task DSL）建议

你可以把“自己做任务”抽象成步骤表，每个步骤支持：

- `click_template`：识别模板并点击
- `wait_template`：等待某模板出现
- `run_battle_loop`：进入战斗子循环
- `sleep`：固定等待
- `if_found_then`：条件分支（可选）

这样以后加新任务不用改主逻辑，只改 `config.yaml`。

## 稳定性建议

- 模板命名统一，按分辨率单独存放：`templates/1920x1080/...`。
- 所有动作都记录日志：`时间 + 状态 + 匹配得分 + 点击坐标 + PP/HP`。
- 连续失败 N 次自动暂停并截图，避免无限乱点。
- 加“紧急停止”热键（F10）和鼠标角落 fail-safe。
