# 示例：USB 上电无输出 8D 完整走查

> 这是一个从原始投诉走到结案的完整 8D 示例。Agent 应参照此例生成高质量输出。

## 原始输入

```
客户反馈型号 ABC 的 USB 接口上电无输出，李四负责，王五对接客户。
```

---

## Intake 分拣结果

```json
{
  "extracted": {
    "d0": {
      "q1": "客户反馈型号 ABC USB 接口上电无输出",
      "q2": "客户投诉邮件 / 王五收到",
      "q3": "待评估",
      "q4": "暂无"
    },
    "d1": {
      "q1": "李四",
      "q2": "王五",
      "q3": "待补充",
      "q4": "待补充",
      "q5": "待补充"
    },
    "d2": {
      "q1": "客户使用 ABC 产品时，USB 接口上电后无输出，产品无法正常使用",
      "q2": "待补充",
      "q3": "型号 ABC；时间待补充",
      "q4": "待补充",
      "q5": "待补充",
      "q6": {
        "facts": ["客户反馈型号 ABC USB 上电无输出", "李四负责", "王五对接客户"],
        "inferences": []
      }
    }
  },
  "triggered_questions": ["d0-q3", "d1-q3", "d1-q4", "d1-q5", "d2-q2", "d2-q3", "d2-q4"],
  "confidence": 0.75
}
```

---

## D0 — 准备与应急

### d0-q3 严重度判断

```json
{
  "need_full_8d": true,
  "priority": "高",
  "reason": "功能失效，客户无法使用产品，可能影响大批量订单。需要立即评估影响范围。",
  "confidence": 0.9
}
```

### D0 交付物草案

```markdown
## D0 — 准备与应急

- 现象：型号 ABC USB 接口上电无输出
- 发现来源：客户投诉邮件，王五对接
- 严重度/启动完整 8D：是，优先级高 — 功能失效影响客户使用
- 紧急处置：暂无，待确认影响范围后决定
```

---

## D1 — 团队成立

经过追问，补全团队：

```json
{
  "d1-q1": {"name": "李四", "role": "质量工程师", "confidence": 1.0},
  "d1-q2": {"name": "王五", "role": "客户接口/销售", "confidence": 1.0},
  "d1-q3": {"name": "张工", "role": "电子工程师", "technical_domain": "USB电路设计", "confidence": 0.9},
  "d1-q4": {"name": "赵工", "role": "生产工程师", "confidence": 0.9},
  "d1-q5": {"name": "李四", "role": "Owner兼任", "evidence_storage": "\\share\8d\CASE-001\evidence"}
}
```

### D1 交付物草案

```markdown
## D1 — 团队成立

| 角色 | 姓名/岗位 |
|------|----------|
| Owner | 李四（质量工程师） |
| 客户接口 | 王五（销售） |
| 技术角色 | 张工（电子工程师，USB 电路设计） |
| 现场执行 | 赵工（生产工程师） |
| 证据管理 | 李四（Owner 兼任，证据存 \\share\8d\CASE-001\evidence） |
```

### Gate D1→D2: ✅ 通过（团队齐全）

---

## D2 — 问题定义

经过追问，补全问题定义：

### d2-q2 厂内视角

```json
{
  "internal_description": "USB 接口模块出厂测试项"USB输出检测"未检出异常，怀疑间歇性故障或测试覆盖率不足",
  "process_step": "FCT（功能测试）站",
  "test_item": "USB 输出检测",
  "confidence": 0.7
}
```

### d2-q3 问题边界

```json
{
  "time_range": "2026年6月1日至6月15日生产批次",
  "batch_range": "批次 B20260601 ~ B20260615",
  "model_range": "仅 ABC 型号（DEF 型号使用不同USB模块，暂未受影响）",
  "customer_range": "客户 A（大陆）、客户 B（欧洲），共 2 家",
  "excluded": "DEF 型号、2026年6月前批次",
  "confidence": 0.8
}
```

### d2-q4 影响量化

```json
{
  "quantity": "3,200 台（其中客户 A 2,000 台，客户 B 1,200 台）",
  "defect_rate": "客户反馈 ~5%（客户 A 反馈约 100 台不良）",
  "financial_impact": "预估退货/返工/赔付 ≥ 50 万 RMB",
  "customer_impact": "客户 A 已暂停后续订单",
  "potential_risk": "客户 B 可能退单",
  "confidence": 0.75
}
```

### d2-q6 事实/推断区分

```json
{
  "facts": [
    "客户 A 反馈约 100 台 ABC 产品 USB 上电无输出，不良率 ~5%",
    "故障产品出厂经 FCT 站测试（含 USB 输出检测）并 Pass",
    "客户 B 同期出货 1,200 台，尚未收到投诉",
    "DEF 型号使用不同 USB 模块，未收到类似投诉"
  ],
  "inferences": [
    "故障可能是间歇性的，FCT 测试未覆盖间歇性故障",
    "可能与 USB 接口焊接或连接器可靠性有关",
    "客户 B 可能有问题但尚未反馈"
  ],
  "unverified_assumptions": [
    "USB 接口设计本身没问题（仅基于 DEF 正常推测）",
    "操作员未违反工艺（未经观察验证）"
  ]
}
```

### D2 交付物草案

```markdown
## D2 — 问题定义

### 客户视角
客户 A 反馈 2000 台 ABC 产品中约 100 台 USB 上电无输出（~5%），产品无法正常使用。客户已暂停后续订单。

### 厂内视角
故障产品出厂前经 FCT 站 USB 输出检测并通过。怀疑间歇性故障或测试覆盖率不足。

### 边界
- 时间：2026-06-01 ~ 2026-06-15
- 批次：B20260601 ~ B20260615
- 型号：仅 ABC
- 客户：客户 A（2000台）、客户 B（1200台）
- 排除：DEF 型号、6月前批次

### 影响量化
- 涉及数量：3,200 台
- 客户端不良率 ~5%
- 预估损失 ≥ 50 万 RMB
- 客户 A 已暂停后续订单

### 事实 vs 推断
**事实：**
- 100 台 ABC USB 上电无输出，不良率 ~5%
- 故障产品出厂 FCT 已 Pass
- DEF 型号未见类似投诉

**推断：**
- 可能是间歇性故障
- 可能与焊接或连接器可靠性有关

**待验证假设：**
- USB 设计无缺陷
- 操作员未违反工艺
```

### Gate D2→D3: ✅ 通过（问题定义完整，有事实）

---

## D3 — 围堵措施

```json
{
  "d3-q1": {
    "involved": true,
    "actions": [
      "通知客户 A 暂停使用未安装的库存产品",
      "对客户 A 已发现故障的 100 台产品进行退货/更换",
      "向客户 B 通报并询问是否有类似不良"
    ],
    "owner": "王五",
    "deadline": "2026-06-18"
  },
  "d3-q2": {
    "involved": true,
    "actions": ["拦截在途至客户 A 和客户 B 的 ABC 产品，总计 800 台，暂存于中转仓"],
    "owner": "王五",
    "deadline": "2026-06-17"
  },
  "d3-q3": {
    "involved": true,
    "actions": ["冻结厂内成品库存 1,500 台，全部重新测试 USB 输出"],
    "owner": "赵工",
    "deadline": "2026-06-20"
  },
  "d3-q4": {
    "involved": true,
    "actions": ["暂停 ABC 产线 USB 模块装配，待根因确认后恢复"],
    "owner": "赵工",
    "deadline": "2026-06-17"
  },
  "d3-q5": {
    "involved": false,
    "actions": ["USB 模块来自供应商 X，当前批次来料检验记录正常，暂不触发供应商端围堵"],
    "owner": "李四",
    "deadline": "持续监控"
  }
}
```

### Gate D3→D4: ✅ 通过（5 个风险窗口均已识别，至少 2 个有措施）

---

## D4 — 根因分析

### d4-q2 候选原因（6M）

```json
{
  "candidate_causes": [
    {
      "cause": "回流焊温度曲线异常导致 USB 连接器焊点强度不足",
      "category": "机",
      "evidence_for": ["返修时发现焊点有裂纹", "最近一个月回焊炉换了热电偶"],
      "evidence_against": ["同批其他焊点未见异常"],
      "confidence": 0.7
    },
    {
      "cause": "USB 连接器来料尺寸公差超标，导致焊接后接触不良",
      "category": "料",
      "evidence_for": ["供应商 X 同期有其他客户反馈连接器问题"],
      "evidence_against": ["来料检验尺寸记录正常"],
      "confidence": 0.4
    },
    {
      "cause": "FCT 测试程序对 USB 输出检测覆盖不足（仅测电压，未测负载下的输出稳定性）",
      "category": "测",
      "evidence_for": ["故障品在产线用实际负载复测时 ~30% 可复现异常"],
      "evidence_against": [],
      "confidence": 0.8
    }
  ]
}
```

### d4-q3 发生原因（5-Why）— 最高置信度候选

针对候选原因 1（回流焊温度曲线异常）：

```json
{
  "why_chain": [
    {
      "level": 1,
      "why": "为什么 USB 接口上电无输出？",
      "answer": "USB 连接器焊点开裂，接触不导通"
    },
    {
      "level": 2,
      "why": "为什么焊点会开裂？",
      "answer": "焊点强度不足，在运输/使用中受振动后开裂"
    },
    {
      "level": 3,
      "why": "为什么焊点强度不足？",
      "answer": "回流焊温度曲线中峰值温度和冷却速率超出规格"
    },
    {
      "level": 4,
      "why": "为什么温度曲线超出规格？",
      "answer": "上月更换热电偶后未重新验证温度曲线"
    },
    {
      "level": 5,
      "why": "为什么未重新验证？",
      "answer": "设备维护 SOP 中未规定更换热电偶后必须重新验证温度曲线"
    }
  ],
  "root_cause": "设备维护 SOP 缺少更换热电偶后温度曲线验证步骤，导致回流焊温度曲线偏离规格，USB 连接器焊点强度不足，在后续使用中开裂",
  "control_point_lost": "回流炉温度曲线控制（制造过程 — 工艺参数控制）",
  "confidence": 0.85
}
```

### d4-q4 流出原因（Escape Point）

```json
{
  "escape_chain": [
    {
      "location": "FCT 站",
      "why_escaped": "FCT USB 输出检测仅检查空载电压，未检测负载下的输出稳定性",
      "escape_point": "FCT 测试覆盖不足"
    }
  ],
  "primary_escape_point": "FCT USB 输出检测未覆盖负载测试，导致间歇性接触不良的故障品可以 Pass",
  "control_point_lost": "检测与放行 — FCT 测试标准",
  "confidence": 0.8
}
```

### d4-q6 控制点判断

```json
{
  "control_point": "回流炉温度曲线控制",
  "layer": "制造过程",
  "failure_mode": "参数失控 — 温度曲线未经验证",
  "correction_layer": "制造过程 + 组织与管理（SOP 更新和培训）",
  "confidence": 0.85
}
```

### D4 交付物草案

```markdown
## D4 — 根因分析

### 候选原因
| 原因 | 类别 | 证据 |
|------|------|------|
| 回流焊温度曲线异常导致焊点强度不足 | 机 | 焊点有裂纹；上月更换热电偶 |
| USB 连接器来料尺寸超标 | 料 | 供应商同期有其他客户反馈（待确认） |
| FCT 测试覆盖不足 | 测 | 负载测试下 30% 可复现 |

### 发生原因（5-Why）
1. 为什么 USB 无输出？→ 焊点开裂，接触不导通
2. 为什么焊点开裂？→ 焊点强度不足
3. 为什么焊点强度不足？→ 回流焊温度曲线偏离规格
4. 为什么温度曲线偏离？→ 更换热电偶后未重新验证
5. 为什么未重新验证？→ 维护 SOP 缺少此步骤

**根因：** SOP 缺失验证步骤 → 温度曲线偏离 → 焊点强度不足 → 使用中开裂
**失守控制点：** 回流炉温度曲线控制（制造过程）

### 流出原因（Escape Point）
**最早应检出未检出位置：** FCT 站
**原因：** USB 输出检测仅测空载电压，未测负载稳定性
**失守控制点：** 检测与放行 — FCT 测试标准
```

### Gate D4→D5: ✅ 通过（候选原因 + 5-Why + Escape Point + 控制点 完整）

---

## D5 — 纠正措施

```json
{
  "d5-q1": [
    {
      "measure": "更新回流炉维护 SOP，增加"更换热电偶后必须运行温度曲线验证测试"步骤",
      "target_root_cause": "SOP 缺少温度曲线验证步骤",
      "rationale": "从系统层面防止重复发生"
    }
  ],
  "d5-q2": [
    {
      "measure": "更新 FCT USB 测试程序，增加 500mA 负载下的输出电压检测",
      "target_escape_point": "FCT 测试覆盖不足",
      "rationale": "提升检测能力，堵住流出路径"
    }
  ],
  "d5-q3": [
    {
      "measure": "更新回流炉维护 SOP（见 d5-q1），增加验证步骤",
      "what": "在 SOP 文档 WI-REF-007 中增加：更换热电偶后，用温度检测仪从头到尾实测一次温度曲线，与标准曲线对比，偏差 ±3°C 内方可放行",
      "who": "设备工程师 钱工",
      "when": "2026-07-15 前完成 SOP 更新和审批",
      "standard": "温度曲线实测值与标准曲线偏差 ≤ ±3°C"
    },
    {
      "measure": "更新 FCT 测试程序（见 d5-q2），增加负载检测",
      "what": "在 FCT 测试程序 rev 2.8 中增加 USB_OUT_LOAD 测试项：施加 500mA 负载，30s 内电压 ≥ 4.90V 且波动 ≤ 0.1V",
      "who": "测试工程师 孙工",
      "when": "2026-07-01 前完成代码更新和验证",
      "standard": "产线 1000 台试跑通过率 ≥ 99.9%"
    }
  ],
  "d5-q4": [
    {
      "measure": "SOP 更新",
      "technical_feasible": true,
      "technical_risk": "温度检测仪需要校准，现有设备可用",
      "cost_feasible": true,
      "cost_risk": "每次验证耗时 ~30 分钟，热电偶更换约每季度一次，成本可忽略"
    },
    {
      "measure": "FCT 程序更新",
      "technical_feasible": true,
      "technical_risk": "需要验证负载模块的电流精度，当前测试治具有闲置负载功能",
      "cost_feasible": true,
      "cost_risk": "增加单件测试时间约 5 秒，对节拍影响可接受"
    }
  ],
  "d5-q5": [
    {"measure": "SOP 更新", "owner": "钱工（设备工程师）", "deadline": "2026-07-15", "verification_method": "SOP 审核签字 + 培训记录"},
    {"measure": "FCT 程序更新", "owner": "孙工（测试工程师）", "deadline": "2026-07-01", "verification_method": "1000 台试跑通过率 ≥ 99.9%"}
  ]
}
```

### D5 交付物草案

```markdown
## D5 — 纠正措施

| 对应根因/Escape Point | 具体措施 | 责任人 | Deadline | 验证标准 |
|----------------------|---------|--------|---------|---------|
| SOP 缺失验证步骤（根因） | WI-REF-007 增加：换热电偶后实测温度曲线，偏差 ≤ ±3°C | 钱工 | 2026-07-15 | SOP 审核签字 + 培训记录 |
| FCT 覆盖不足（Escape Point） | FCT 增加 USB_OUT_LOAD：500mA 负载，30s 电压 ≥ 4.90V | 孙工 | 2026-07-01 | 1000 台试跑通过率 ≥ 99.9% |
```

### Gate D5→D6: ✅ 通过（措施对应根因/Escape Point，具体可执行，有责任人和时间）

---

## D6 — 验证

```json
{
  "d6-q1": [
    {
      "method": "产线试跑验证",
      "criteria": "1000 台新 FCT 程序直通率 ≥ 99.9%，且 0 台原不良模式漏出",
      "responsible": "孙工"
    },
    {
      "method": "SOP 审核验证",
      "criteria": "SOP 已更新、审批通过、操作员已完成培训",
      "responsible": "钱工"
    }
  ],
  "d6-q2": [
    {
      "measure": "FCT 更新",
      "sample_size": "1000 台",
      "batch_coverage": "后续 3 个生产批次",
      "duration": "1 周"
    },
    {
      "measure": "SOP 更新",
      "sample_size": "N/A（文档变更）",
      "batch_coverage": "N/A",
      "duration": "N/A"
    }
  ],
  "d6-q3": [
    {
      "measure": "FCT 更新",
      "pass_criteria": "1000 台试跑通过率 ≥ 99.9%，所有原故障模拟样本均被检出",
      "measurement_method": "产线统计 + 故障注入验证"
    }
  ],
  "d6-q4": [
    {
      "measure": "FCT 更新",
      "executed_method": "产线试跑 1000 台 + 10 台故障注入样本",
      "actual_data": "1000 台中 999 台通过（1 台因无关标签粘贴问题 Fail），通过率 99.9%；10 台故障注入样本全部检出",
      "pass": true,
      "next_steps": "正式上线新 FCT 版本，旧版本下线"
    },
    {
      "measure": "SOP 更新",
      "executed_method": "WI-REF-007 rev 3 已更新、审批、培训完成",
      "actual_data": "钱工 7 月 10 日完成培训，7 月 12 日首次按新 SOP 执行验证，实测 2 条线温度曲线均通过",
      "pass": true,
      "next_steps": "SOP 正式生效"
    }
  ]
}
```

### D6 交付物草案

```markdown
## D6 — 验证

### FCT 程序更新
- 方法：产线试跑 1000 台 + 10 台故障注入样本
- 结果：999/1000 通过（通过率 99.9%），10 台故障全部检出
- 判定：✅ 通过

### SOP 更新
- 方法：文档审核 + 培训 + 实操验证
- 结果：SOP 已更新审批，培训完成，实测通过
- 判定：✅ 通过
```

---

## D7 — 预防系统

```json
{
  "d7-q1": {
    "checks": [
      {
        "scope": "DEF 型号回流焊产线",
        "result": "DEF 产线使用不同回焊炉型号，温度曲线控制方式不同，无相同风险",
        "action": "无需动作"
      },
      {
        "scope": "ABC 其他连接器焊点（HDMI、DC Jack）",
        "result": "其他连接器使用相同回流焊工艺，存在相同 SOP 缺失风险",
        "action": "将 SOP 更新范围扩展至所有连接器焊点工序"
      }
    ]
  },
  "d7-q2": {
    "updates": [
      {"document": "SOP WI-REF-007", "change": "增加热电偶更换后温度曲线验证步骤", "owner": "钱工", "deadline": "2026-07-15"},
      {"document": "PFMEA", "change": "增加"热电偶更换未验证温度曲线"失效模式，RPN 评估", "owner": "李四", "deadline": "2026-07-30"},
      {"document": "控制计划", "change": "增加回流焊温度曲线定期验证频次：由每月一次改为每次维护后", "owner": "李四", "deadline": "2026-07-30"},
      {"document": "FCT 测试规范", "change": "增加 USB_OUT_LOAD 测试项", "owner": "孙工", "deadline": "2026-07-01"}
    ]
  },
  "d7-q3": {
    "deployment": [
      {"target": "ABC 产线其他连接器工序（HDMI、DC Jack）", "scope": "同产线、同工艺", "measure_to_copy": "SOP 更新 + 温度曲线验证", "owner": "钱工", "deadline": "2026-08-15"},
      {"target": "其他使用回流焊的产品线", "scope": "工厂所有回流焊工序", "measure_to_copy": "维护后温度曲线验证 SOP", "owner": "钱工", "deadline": "2026-09-30"}
    ]
  }
}
```

---

## D8 — 结案

```json
{
  "d8-q1": {
    "conditions": {
      "d4_complete": true,
      "d5_complete": true,
      "d6_verified": true,
      "d7_complete": true,
      "customer_response": "已向客户 A 发送 8D 报告，客户确认接受纠正措施"
    },
    "ready_to_close": true,
    "open_items": ["横向展开到全厂所有回流焊工序预计 9 月底完成，纳入日常跟踪"],
    "confidence": 0.95
  },
  "d8-q2": {
    "lessons_learned": [
      "设备维护后必须验证关键工艺参数，不能因为'换一个热电偶是小操作'就跳过",
      "FCT 测试覆盖要考虑负载条件，空载测试无法检出接触可靠性问题",
      "同类工艺（其他连接器焊点）应同步受控，不能等出问题再补"
    ],
    "what_went_well": ["围堵及时，在途产品拦截和库存冻结避免了更大的客户端影响", "5-Why 一路追到了 SOP 缺失，而不是停在'焊点不良'"],
    "what_to_improve": ["设备维护 SOP 应与 PFMEA 的 RPN 联动，高 RPN 工序的维护必须有验证步骤"],
    "truth_chain": {
      "phenomenon": "USB 上电无输出",
      "root_cause": "SOP 缺少热电偶更换后温度曲线验证步骤，导致回流焊温度偏离，焊点强度不足",
      "escape_point": "FCT USB 测试未检测负载下的输出稳定性",
      "effective_countermeasure": "SOP 增加验证步骤 + FCT 增加负载测试",
      "verification_method": "1000 台产线试跑 + 10 台故障注入，通过率 99.9%"
    }
  },
  "d8-q3": {
    "reviewed_by": [
      {"name": "李四", "role": "Owner", "approved": true},
      {"name": "张工", "role": "技术角色", "approved": true},
      {"name": "王五", "role": "客户接口", "approved": true}
    ],
    "sign_off_complete": true
  }
}
```

---

## 最终报告摘要

```markdown
# 8D 报告 — CASE-001

**案件：** 型号 ABC USB 接口上电无输出
**Owner：** 李四
**状态：** 已结案

## 根因
SOP WI-REF-007 缺少热电偶更换后温度曲线验证步骤 → 回流焊温度偏离规格 → USB 连接器焊点强度不足 → 使用中开裂。

## Escape Point
FCT USB 输出检测未覆盖负载测试，间歇性故障漏出。

## 纠正措施
1. SOP 增加维护后验证步骤（钱工，2026-07-15）
2. FCT 增加 500mA 负载检测（孙工，2026-07-01）

## 验证结果
- FCT 更新：1000 台试跑通过率 99.9%，10 台故障注入全部检出 ✅
- SOP 更新：已更新、审批、培训完成 ✅

## 经验总结
设备维护后必须验证关键工艺参数。FCT 测试要覆盖负载条件。
```
