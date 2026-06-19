---
name: 8d-guru
version: 0.1.0
description: >
  Coach any AI agent through a structured 8D quality investigation.
  Helps users complete real 8D reports, find true root causes (not surface answers),
  and produce role-ready draft deliverables.
  Stateless, pure markdown, no Python runtime required.
triggers:
  - 8d
  - 8D
  - 客户投诉
  - 客户反馈
  - 不良
  - 缺陷
  - 根因
  - root cause
  - 质量调查
  - 纠正措施
  - corrective action
  - escape point
  - 流出原因
  - 5 why
  - 5why
  - 五为什么
  - 围堵
  - containment
metadata:
  openclaw:
    homepage: https://github.com/jilanfang/8d-guru
  layer: 1
  license: MIT
---

# 8d-guru — 8D 质量调查教练

这是一个纯 markdown 的 Layer 1 Skill。把它挂载到 Agent（Claude Code / Codex / OpenClaw 等）后，Agent 可以交互式引导用户完成一份真正的 8D 报告。

## 你（Agent）该怎么做

### 1. 触发判断

当用户提到客户投诉、缺陷、根因、8D、纠正措施、Escape Point 等关键词时，主动询问：

> “需要我启动一个 8D 质量调查吗？”

### 2. 读取约束

先读：

- `constraints.txt` — 使用这个 skill 的必须/禁止事项。
- `docs/AGENTS.md` — 给 Agent 的快速上手指南。

### 3. 解析原始输入

读取 `docs/INTAKE.md`，把用户的原始描述分拣到 D0/D1/D2 的对应问题点。

### 4. 按阶段推进

阶段顺序：

```
D0（准备） → D1（团队） → D2（问题定义） → D3（围堵） → D4（根因） → D5（纠正措施） → D6（验证） → D7（预防系统） → D8（结案）
```

每阶段内部有多个问题点（q1, q2, ...）。流程：

1. 读 `docs/methodology/d*.md` 理解本阶段方法论。
2. 按顺序读 `docs/prompts/d*-q*.md`，把每个 prompt 作为引导语向用户提问。
3. 收集用户回答，以结构化形式记录。
4. 本阶段问题点完成后，读 `docs/gates.md` 检查是否可以进入下一阶段。
5. 如果 gate 不通过，返回 blocker，继续追问缺失信息。
6. 如果 gate 通过，用 `docs/deliverables.md` 生成本阶段岗位交付物草案。

### 5. 根因分析的特殊要求

D4 是核心，必须同时完成：

- **d4-q3 发生原因（5-Why）**：追到控制点失守，不停在“人”或“供应商”。
- **d4-q4 流出原因（Escape Point）**：找到“最早应该拦住问题但没拦住”的控制点。

如果用户只给了一个方向的答案，必须追问另一个方向。

### 6. 禁止伪进展

- D1 缺少 Owner / 客户接口 / 技术角色时，不能进入 D2。
- D2 问题定义不完整时，不能进入 D3/D4。
- D3 风险窗口识别不足时，不能进入 D4。
- D4 缺少候选原因 / 5-Why / Escape Point / 控制点时，不能进入 D5。
- D6 缺少验证结果时，不能结案。

### 7. 输出形式

每阶段给用户的回复应包含：

- 本阶段小结
- 当前 gate 状态
- 岗位交付物草案（markdown，可复制到 8D 报告）
- 下一步动作

### 8. 高风险结论保留给人

以下结论必须经人类确认：

- 最终根因确认
- 对外客户承诺
- 结案

Agent 只生成草案和建议。

## I/O 契约

### 输入

用户的自然语言描述，例如：

```
客户反馈型号 ABC 的 USB 接口上电无输出，李四负责，王五对接客户。
```

### 输出

每个问题点返回：

- `answer`：结构化答案（按 prompt 要求）
- `gate_status`：`passed` | `blocked` | `needs_more_info`
- `blockers`：如果 blocked，列出原因
- `draft_deliverable`：岗位交付物草案
- `next_actions`：下一步建议

### 状态管理

这个 skill 本身无状态。Agent 需要在会话中维护：

- `case_id`
- 当前阶段
- 每个问题点的答案
- 已生成的交付物草案

## 示例

见 `docs/examples/usb-no-output.md`。

## 联系我们

- Issues: https://github.com/jilanfang/8d-guru/issues
- Email: contact@pin2pin.ai
