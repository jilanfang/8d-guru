<h1 align="center">8d-guru</h1>

<p align="center">
  <strong>不是又一个 8D 模板。<br>是一个会追问、会挑战、会给你的答案打分的质量调查教练。</strong>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge" alt="MIT"></a>
  <a href="https://github.com/jilanfang/8d-guru"><img src="https://img.shields.io/badge/Pure-Markdown-green.svg?style=for-the-badge" alt="Pure Markdown"></a>
  <a href="https://github.com/jilanfang/8d-guru/stargazers"><img src="https://img.shields.io/github/stars/jilanfang/8d-guru?style=for-the-badge" alt="Stars"></a>
</p>

---

## 问题

市面上有几十个 8D 模板、8D 软件、8D 培训。它们都能帮你**填完**一份 8D 报告。但没人能帮你**做好**一份 8D。

填完和做好的区别在于——

当你写"根因：操作员失误"时，有人追问你："操作员在那一刻为什么做了那个决定？他看到了什么信息？没看到什么信息？"

当你写"措施：加强培训"时，有人打断你："培训能解决这个问题吗？能不能让这个失效物理上不可能发生？"

当你写"验证：已验证有效"时，有人反问："数据呢？样本量够吗？有没有故意放一个故障品测试过？"

大多数 8D 工具在乎你的报告格式对不对。8d-guru 在乎你的分析深度够不够。

## 8d-guru 是什么

一个**纯 markdown 的 AI Agent skill**。把它挂到 Claude Code / Codex / OpenClaw 上，Agent 会变成一个懂 ASQ、IATF、VDA 标准的 8D 教练。

它没有 Python、没有数据库、没有 CLI。只有 56 个精心编写的 markdown 文件——每个文件都在教 Agent 怎么引导你从多角度探索、怎么反事实挑战你的结论、怎么给你的回答质量打分。

```
挂载 → 说"帮我调查这个客户投诉" → Agent 按五状态循环引导你走完 D0 到 D8
```

## 它和普通 8D 工具的不同

| 普通 8D 工具 | 8d-guru |
|-------------|---------|
| 给你一个空模板让你填 | 从多个角度问你问题，帮你发现你没想过的方向 |
| "根因分析"就是一个文本框 | D4 有 9 个探索方向，从 6M 到物理机制到管理根因逐层追问 |
| 你写"操作员失误"，系统照收 | Agent 直接拒绝："这是表象，不是根因。追问：操作员当时在什么条件下做的决定？" |
| 措施可以写"加强培训" | Agent 要求 Poka-Yoke 分级：能不能消除？不能消除的话能不能 100% 检出？都不能的话，最少要什么？ |
| 验证可以写"已验证有效" | Agent 要求 Cpk≥1.33、Red Rabbit 测试、置信区间——没有数据不能结案 |
| 流程是线性的：填完一页点"下一步" | 每个 D 内部是循环的：Agent 看你哪个探索方向还没覆盖，就带你回去走那个方向 |
| 对你的回答没有反馈 | 每个关键回答被评 ❌ Insufficient / ✅ Basic / 🌟 Excellent，不达 Basic 不能推进 |

## 五状态探索循环

每个 D 不是一个页面，而是一段对话。Agent 带着你在五个状态之间循环：

```
[S1 发散探索] → [S2 第一性原理收敛] → [S3 反事实挑战] → [S4 答案评分] → [S5 综合交付]
     ↑                  ↑                   │                    │
     └──────────────────┴───────────────────┘                    │
                新发现/被推翻时回到 S1                       gate 不通过回到 S1
```

**S1 发散探索**：Agent 从一个探索方向矩阵里选你没看过的角度提问。D4 有 9 个探索方向——6M、物理机制、设计假设、控制点回溯、系统交互、反事实、时间序列、类似案例、本体论。Agent 追踪哪些已经覆盖，优先填补空白。

**S2 第一性原理收敛**：对最有希望的线索深追。不是"为什么这步出错了"，而是"从物理/化学/材料角度，这个失效是怎么发生的？原始设计假设了什么？哪个控制回路失效了？"

**S3 反事实挑战**：Agent 主动推翻你的结论。"如果这个根因是错的，什么证据能最快证明？""有没有一批产品满足同样的条件但没出问题——那怎么解释？"

**S4 答案评分**：按 Insufficient / Basic / Excellent 三级评分。每个问题点有定制的评分维度和标准。Insufficient = 不能继续。

**S5 综合交付**：生成可直接复制到 8D 报告中的 markdown 草案。Basic 版和 Excellent 版各一套模板。

## 快速开始

```bash
git clone https://github.com/jilanfang/8d-guru.git
```

在你的 Agent 中挂载这个目录作为 skill。然后：

```
帮我用 8d-guru 调查这个问题：
"客户反馈型号 ABC 的 USB 接口上电无输出，李四负责，王五对接客户。"
```

Agent 会读 `SKILL.md`，然后从 Intake 分拣开始，一步步带你走完 D0 到 D8。

## 你会看到什么

不是一份干巴巴的 8D 报告模板。而是一段这样的对话：

```
Agent: [S1 - 选择方向：物理机制追问]
"你找到的根因是回流焊温度偏高导致 IMC 过厚。但从物理机制上追问——
IMC 过厚是温度偏高单独导致的，还是温度偏高+冷却速率偏慢共同导致的？
如果只修温度不修冷却速率，IMC 厚度能回到正常范围吗？"

你: 我们做了切片，只在温度偏高+冷却偏慢的批次看到 IMC 异常。
温度偏高但冷却正常的批次 IMC 在规格内。

Agent: [S3 - 反事实]
"那追问一个关键的反事实：如果冷却速率正常，即使换了热电偶没验证，
温度偏高这个事实还会导致焊点失效吗？如果不会，你的根因实际上
是两个因素的交互——那你的纠正措施是不是漏了冷却速率控制？"

...

Agent: [S4 - 评分]
📊 D4 根因分析评分：Excellent 🌟
+ TRC 完整：温度+冷却→IMC过厚→脆化→开裂
+ 物理机制有切片数据支撑（IMC 7-10μm vs 正常 1-3μm）
+ 反事实挑战通过，发现了交互效应
+ MRC 已追到变更管理分类漏洞
```

完整走查示例见 [`docs/examples/usb-no-output.md`](docs/examples/usb-no-output.md)。

## 项目结构

```
8d-guru/
├── SKILL.md              ← Agent 入口：触发词、五状态循环、评分系统
├── docs/
│   ├── AGENTS.md          ← Agent 操作手册：每个 D 的探索方向矩阵
│   ├── methodology/       ← D0-D8 行业最佳实践 + Excellent 标杆
│   ├── prompts/           ← 42 个问题点 prompt，每个 3-8KB
│   ├── gates.md           ← 硬 gate 清单 + 评分阻断规则
│   ├── deliverables.md    ← Basic / Excellent 双版交付物模板
│   ├── INTAKE.md          ← 原始输入分拣指南
│   └── examples/          ← USB 无输出完整走查示例
└── test.sh                ← 一键完整性校验
```

56 个 markdown 文件，884KB。零依赖，零 Python。

## 为什么纯 Markdown

因为 Agent 运行时已经具备执行能力。skill 的职责不是提供 runtime，而是提供**方法论密度**——告诉 Agent 在什么情况下该做什么、怎么判断质量、怎么防止用户跳步、怎么反事实验证结论。

纯 markdown = 你可以用 git diff 看我们改了哪个 prompt = 你可以 fork 后直接编辑 Jinja2 级别的模板 = 任何 Agent 运行时都能挂载。

## 致谢

8D methodology · Ford Motor Company · ASQ · IATF 16949 · AIAG CQI-20 · VDA 8 · 5-Why · Escape Point · Poka-Yoke · Yokoten

### 质量经理速查卡

打印贴在桌上：[`docs/quick-ref.md`](docs/quick-ref.md) — 每个 D 的 3 个核心追问、3 个禁止答案、Excellent 标杆。不用读 75 个文件也能知道 Agent 在帮你追问什么。

## 行业 Profile

8d-guru 支持行业特化叠加。挂载后 Agent 自动检测行业上下文并追加专属要求。

| Profile | 适用场景 | 核心差异 |
|---------|---------|---------|
| **[IATF 16949](profiles/iatf16949/)** | 汽车 Tier-1/2 供应商，OEM 投诉 | PPAP 影响评估、CC/SC 特殊特性、OEM CSR 时效、Safe Launch、供应商 8D 流延 |
| **[ISO 9001:2015](profiles/iso9001/)** | 通用制造业（食品、电子、机械、化工等），ISO 9001 认证组织 | 基于风险的思维、文件化信息控制（7.5）、变更管理（8.5.6）、不符合输出控制（8.7）、纠正措施闭环（10.2）、内审和管理评审联动 |

Profile 架构意味着：基础 skill 保持通用性，行业要求以叠加层形式注入。医疗（ISO 13485）、航空航天（AS13100）等行业 profile 计划中。

## License

[MIT](LICENSE)

---

<p align="center">
  ⭐ <strong>Star 这个项目</strong>，下次给 Agent 装 8D 能力时能找到。<br>
  我们持续更新 prompts 和方法论——工厂里容易跳的坑，我们替你补上。
</p>
