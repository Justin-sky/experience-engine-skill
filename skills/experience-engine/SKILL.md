---
name: experience-engine
description: >-
  Game design, critique, systems architecture, balancing, narrative/agency, multiplayer Yomi,
  motivation/retention, UI/game-feel, market positioning, and agile iteration methodology distilled
  from Tynan Sylvester's "Designing Games: A Guide to Engineering Experiences" (《体验引擎：游戏设计全景探秘》).
  Use this skill whenever the user asks to design a game or game mechanic, review a GDD/prototype,
  diagnose boredom/difficulty/balance/pacing/flow issues, design narrative or player agency, build
  PvP game-theory or Yomi mind-games, evaluate retention/dopamine loops or monetization ethics,
  improve UI/HUD clarity or control feel/latency, craft a market value curve, plan playtesting/greyboxing/
  dependency stacks, or solve game-team process, authority, and studio climate problems.
  当用户请求进行游戏立项构思、核心玩法/机制设计、GDD或原型评审、手感/节奏/心流/难度诊断、叙事与代理权设计、
  数值与策略平衡、多人博弈与心理战、激励留存与商业化伦理审查、UI/信号噪声优化、市场定位与价值曲线分析、
  灰盒测试与迭代规划、依赖堆栈拆解或游戏研发团队管理决策时，激活此 Skill。
license: MIT
metadata:
  author: Justin-sky
  version: "1.0.0"
  inspired-by: "Designing Games: A Guide to Engineering Experiences (Tynan Sylvester)"
---

# 体验引擎：游戏设计全景方法论（The Experience Engine）

本 Skill 基于 Tynan Sylvester《体验引擎：游戏设计全景探秘》（*Designing Games: A Guide to Engineering Experiences*）全书三大篇 17 章（含第 3 部分导论与结束语）提炼为**可执行的游戏设计、诊断与研发决策系统**。

> **核心公理**：游戏不是固定事件的播放媒介（电影/小说），而是**制造体验的人工系统（Experience Engine）**。一切设计分析都必须沿因果链追溯到**玩家大脑中的真实情感体验**：
> `虚构包装的机制（Mechanics + Fiction） × 玩家交互 → 事件（Events） → 人类价值变动（Human Values） → 潜意识情感触发器 → 细微/宏大情感与心流（Flow & Immersion）`

---

## 何时加载哪些参考文档（渐进式披露路由表）

请**仅按当前任务需要**读取 `references/` 下的对应专题文档，避免一次性加载全部参考文件浪费上下文：

| 用户场景 / 问题域 | 优先读取的参考文档 | 核心工具与模型 |
| :--- | :--- | :--- |
| 情感体验、核心循环、虚构 vs. 机制、氛围/节奏、心流与沉浸、玩家反馈归因偏差 | [01-experience-engine.md](./references/01-experience-engine.md) | 间接因果链、人类价值、情感黑盒与情感错位、12 大基本情感触发器、虚构层、2D 情感空间、心流、情绪二因论沉浸公式 |
| 机制优雅度评审、砍功能/减复杂度、上手门槛、深度上限、教学/难度曲线、失败惩罚 | [02-elegance-and-skill.md](./references/02-elegance-and-skill.md) | 优雅公式、浮现的优雅、9 条嗅出优雅启发法、掠夺者 vs. 恶火对比法、技巧范围、5 大延伸杠杆（自我再造/弹性挑战/无感训练/情感维持/难度）、失败陷阱 |
| 剧情架构、环境叙事、涌现故事、分支爆炸、角色与玩家动机冲突、跳桌行为 | [03-story-and-agency.md](./references/03-story-and-agency.md) | 四大叙事工具（硬脚本/软脚本/世界性故事/浮现故事）、妄想/标识/抽象/记录/解说、6 种故事拓扑、跳桌四级解法、人类交互破局、《辐射 3》解剖 |
| 决策质量、AI 可预测性、信息匮乏/过剩、心流断层、平衡性、策略退化 | [04-decisions-and-balance.md](./references/04-decisions-and-balance.md) | 感受未来、信息平衡与隐藏 4 法、虚构歧义与游戏超信息、漏水茶杯与 5 级决策范围、公平 vs. 深度平衡、策略退化、目标技巧段选择、5 大平衡方法 |
| PvP/合作对抗、数值克制表、心理战、高/低 TTK 设计、挂机/摆烂/破坏行为 | [05-multiplayer-and-yomi.md](./references/05-multiplayer-and-yomi.md) | 收益矩阵、纳什均衡、石头剪子布 & 猜硬币、混合策略、心理战（Yomi）5 大模糊边界、高致命性定律、目标分歧/Griefing/技巧差异对策 |
| 留存、抽卡/掉宝/任务节奏、多巴胺成瘾与伦理、HUD 清晰度、引导与操作手感/帧率 | [06-motivation-and-interface.md](./references/06-motivation-and-interface.md) | 想要≠喜欢、6 类强化程序（FR/VR/FI/VI/DRL/DRH）与叠加/浮现、外在挤出内在、奖励一致性、玩家悔恨感、象征词汇表、视觉层次、可变冗余、间接控制、手感与 60fps 延迟 |
| 新游立项定位、竞品对比、中小团队突围、起名/宣传预期管理、商业模式约束 | [07-market-and-positioning.md](./references/07-market-and-positioning.md) | 设计目的、赢家通吃与马太效应、创新者的困境、蓝海细分市场、价值曲线（Value Curve）、又高又细的钉子、证实偏见与预期设定 |
| GDD 写多厚、原型/灰盒节奏、Playtesting 测试执行、创意枯竭、开发排期与核心玩法拆解 | [08-iteration-and-knowledge.md](./references/08-iteration-and-knowledge.md) | 借鉴/天生假设、规划周期 5 铁律、5 大过度规划偏差（90%→30% 校准）、静默观察测试协议、灰盒与早产型创作、9 张知识卡片与有机流程、依赖堆栈（$p^n$ 层叠不确定性）与核心玩法减法 |
| 跨部门协作、微管理/权限划分、绩效奖金与团队风气、临近上线重大变更决策、设计师成长 | [09-team-decisions-and-values.md](./references/09-team-decisions-and-values.md) | 泰勒制 vs. 分布式思维、自然权利与沟通意图、外在奖励失效、鼓励创造力 vs. 畏惧风气矩阵、三大社交动力与进步原则、8 大决策效应矩阵、四大核心价值（开放/坦率/谦虚/渴望） |
| 需要快速套用完整评审清单、输出结构化体检报告 | [10-diagnostic-checklists.md](./references/10-diagnostic-checklists.md) | 6 大场景即用型诊断检查清单 |

---

## 六大标准实战工作流（Executable Workflows）

接到具体任务时，先识别任务归属的工作流，读取对应 `references/` 文档后再执行输出：

### 工作流 1：新游立项与核心方案设计
*加载：`01`, `07`, `08`, `10`（清单 1）*
1. **定义情感目标与氛围**：用具体微情感组合（而非“好玩”）明确体验内核与“1 分钟静止测试”氛围。
2. **绘制竞品价值曲线（Value Curve）**：对照 4–6 款真实竞品，锁定 1–2 个能做到第一或无竞争的“又高又细的钉子”，明确列出**决定砍掉的次要价值**以防沦为“矮树桩”。
3. **减法提取最小核心玩法（Core Gameplay）**：砍掉 95% 外围功能，提取 3–5 个底层元素组成最小可玩循环。
4. **绘制依赖堆栈（Dependency Stack）与 Backlog**：识别底层强依赖、估算上层层叠不确定性（$p^n$），规划先灰盒验证底座再逐层上叠的迭代顺序。
5. **前置预期管理**：校验游戏命名、题材基调与商业模式是否同向强化玩家预期。

### 工作流 2：机制优雅度、技巧曲线与手感诊断
*加载：`02`, `04`, `06`, `10`（清单 2）*
1. **9 条优雅启发法扫描**：排查孤立噱头、职责重叠、规模不匹配与“20 英尺火箭靴”式内容限制。
2. **技巧范围与失败审计**：定位技巧下限/上限、自我再造阶梯（手动→情景→心理）、弹性成败与失败陷阱（尤其死档与硬墙）。
3. **信息平衡与逐秒心流推演**：定位信息匮乏/过剩、硬控/过渡动画造成的心流断层。
4. **界面与输入审计**：核查灰盒转美术噪声、动态视觉层次、双通道可变冗余、同指操作互斥与帧率延迟预算。

### 工作流 3：叙事架构与玩家代理权审查
*加载：`03`, `01`, `10`（清单 3）*
1. **匹配四大叙事工具**：检查是否可用软脚本、世界性故事或浮现故事替代切断心流的硬过场。
2. **拓扑与防爆炸审计**：消除 $2^n$ 分支树，选用中心辐射、分支任务+聚合或《质量效应 2》混合结构；开放世界切换为抗中断波浪节奏。
3. **代理权与跳桌治理**：识别玩家动机与角色动机的裂缝，按“玩法对齐 → 世界观自然去桌 → 冷处理 → 避免生硬禁用”优先级重构；同时评估幽默减压阀与 Bug 避震作用。

### 工作流 4：平衡性体检与多人博弈/心理战设计
*加载：`04`, `05`, `10`（清单 4）*
1. **声明目标平衡段位**（职业竞技 vs. 中低阶探索）并排查策略退化。
2. **原子级博弈建模**：将核心交互写为收益矩阵，消除单一纯纳什均衡（对称用 3 元 RPS，非对称用 2×2 猜硬币），校验混合均衡期望值。
3. **注入心理战（Yomi）模糊边界**：叠加连续策略配比、随局势跳变的复杂收益、获取/阻断/欺骗信息手段、单局交火 ≤4 人空间隔离与匹配玩法的致命性（TTK）。
4. **混乱容错与反破坏**：排查局外统计与胜负目标的分歧，按“破坏者乐趣 × 受害者损失”矩阵封堵 Griefing，建立“只分享胜利、不分担崩盘”的野队容错机制。

### 工作流 5：激励、留存循环与伦理评审
*加载：`06`, `01`, `10`（清单 5）*
1. **区分多巴胺（想要）与真实满足（喜欢）**：排查是否存在“玩家悔恨感”风险。
2. **审计显性与浮现强化程序**：定位固定比例/固定间隔引发的“尘封时刻”，设计交错叠加轨道并封堵单刷同步漏洞。
3. **防外在奖励挤出效应**：对无法精确量化真实玩家意图的创意/探索/社交玩法，剔除扭曲行为的粗糙数值奖励或设计高精度对齐检测器。

### 工作流 6：开发流程、测试协议与团队管理决策
*加载：`08`, `09`, `10`（清单 6）*
1. **假设与规划周期校准**：清理借鉴自电影/建筑的有害假设，按项目原创度与阶段校准规划周期，以“90% 自信 ≈ 30% 实测成功率”压制过度规划。
2. **设计灰盒与 Playtesting 方案**：严防早产型创作；产出含观察沉默守则、测试者分层（舒洁/中度/高玩）、停止判据与非引导提问脚本的测试协议。
3. **9 张知识卡片选型**：为当前关键未知数匹配最廉价高效的知识获取手段（测试、指标、辩论、美术草图、沉思、自创工具）。
4. **团队权利与 8 维复杂决策**：用“自然权利 + 沟通意图 + 进步原则 + 鼓励创造力风气”替代微管理与外在绩效奖；对高风险跨学科变更运行 **8 大决策效应矩阵**，优先用 1 天低成本信息探针替代盲目拍板。

---

## 输出规范与设计纪律（Output Quality Standards）

执行以上任何任务时，严格遵守以下 5 条纪律：
1. **以情感为终极锚点**：不要只罗列机制或数值，必须指明该改动**改变了哪项人类价值、触发了何种具体情感、对心流产生何种影响**。
2. **显式呈现权衡（Tradeoffs）**：不存在“零代价完美方案”。每个建议都必须同步指出其代价（研发成本、认知负荷、平衡耦合、虚构牺牲或政治/文化效应）。
3. **保留中英双语核心术语**：使用《体验引擎》标准术语并附英文原文（如 `浮现的优雅（Emergent Elegance）`、`情感错位（Emotional Misattribution）`、`心理战（Yomi）`、`依赖堆栈（Dependency Stack）`、`早产型创作（Premature Production）`）。
4. **区分症状与根因**：分析用户或测试反馈时，主动套用“情感黑盒/情感错位”与“WYSIATI”过滤表面抱怨，追问底层机制、信息或预期根因。
5. **模型是地图而非真理**：明确标出哪些结论只是待检验假设，并顺手给出**成本最低、周期最短的灰盒验证或测试观察方案**（践行开放、坦率、谦虚、渴望四项核心价值）。
