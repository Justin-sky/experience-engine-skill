# Experience Engine Skill（《体验引擎》游戏设计 AI Agent Skill）

> 将 Tynan Sylvester 经典游戏设计著作《体验引擎：游戏设计全景探秘》（*Designing Games: A Guide to Engineering Experiences*）全书三大篇 17 章（含第 3 部分导论与结束语）提炼为**跨平台、渐进式加载的实战游戏设计 Agent Skill**。
>
> 遵循 [Agent Skills 开放标准](https://agentskills.io/)，支持 **一句话安装** 到 Claude Code、Cursor、OpenAI Codex、Google Antigravity、Gemini CLI、Windsurf、GitHub Copilot、Cline、Roo Code、OpenCode 等所有主流 AI Agent。

---

## 一句话安装（One-Line Install）

### 方式一：全平台通用一键安装（推荐，支持 40+ 主流 Agent）

```bash
# 全局安装到本机所有已检测到的主流 Agent（Claude Code / Cursor / Codex / Antigravity / Gemini CLI / Windsurf / Copilot 等）
npx skills add Justin-sky/experience-engine-skill -g --all
```

> **私有仓库提示**：因为本仓库为 Private 仓库，请先确保本机已通过 GitHub CLI 登录（`gh auth login && gh auth setup-git`）或已配置 SSH Key。如果使用 SSH，也可直接运行：
> ```bash
> npx skills add git@github.com:Justin-sky/experience-engine-skill.git -g --all
> ```

#### 按需指定特定 Agent 或项目级安装

```bash
# 仅安装到当前项目目录（如 .agents/skills/experience-engine）
npx skills add Justin-sky/experience-engine-skill

# 仅安装到指定 Agent（全局）
npx skills add Justin-sky/experience-engine-skill -g -a claude-code cursor codex antigravity gemini-cli

# 仅预览仓库内的 Skill 而不安装
npx skills add Justin-sky/experience-engine-skill --list
```

---

### 方式二：Claude Code 原生插件市场安装

在 Claude Code 会话中运行：

```text
/plugin marketplace add Justin-sky/experience-engine-skill
/plugin install experience-engine@experience-engine-marketplace
```

---

### 方式三：Google Antigravity 原生插件安装

直接克隆到 Antigravity 全局插件目录（自动识别根目录 `plugin.json` 与 `skills/`）：

```bash
git clone https://github.com/Justin-sky/experience-engine-skill.git ~/.gemini/config/plugins/experience-engine
```

---

### 方式四：无 Node.js 环境零依赖脚本安装

克隆仓库后运行自带安装脚本（自动识别本机已安装的所有主流 Agent 配置目录）：

```bash
# macOS / Linux
git clone https://github.com/Justin-sky/experience-engine-skill.git && ./experience-engine-skill/scripts/install.sh

# Windows PowerShell
git clone https://github.com/Justin-sky/experience-engine-skill.git; .\experience-engine-skill\scripts\install.ps1
```

可选参数：`--all`（Windows 为 `-All`）写入全部主流 Agent 路径；`--project`（Windows 为 `-Project`）写入当前项目 `.agents/skills/`。

---

## Skill 架构与渐进式加载设计

为避免把整本书塞爆上下文，本 Skill 采用 **渐进式披露（Progressive Disclosure）** 架构：Agent 平时只加载极轻量元信息；触发后先读取精炼的路由入口 `SKILL.md`，再按实际问题精准按需加载对应的专题方法论 `references/*.md`。

```text
experience-engine-skill/
├── README.md                                        # 仓库说明与全平台安装指南
├── LICENSE                                          # MIT License
├── plugin.json                                      # Google Antigravity 原生插件清单
├── .claude-plugin/
│   ├── marketplace.json                             # Claude Code 插件市场清单
│   └── plugin.json                                  # Claude Code 插件清单
├── scripts/
│   ├── install.sh                                   # macOS / Linux 零依赖安装脚本
│   └── install.ps1                                  # Windows PowerShell 零依赖安装脚本
└── skills/
    └── experience-engine/
        ├── SKILL.md                                 # 核心入口：心智框架 + 6大工作流 + 专题路由表
        └── references/
            ├── 01-experience-engine.md              # 第1部分 + 第1章：机制→事件→情感、12触发器、虚构层、心流、情绪二因论沉浸
            ├── 02-elegance-and-skill.md             # 第2–3章：浮现的优雅、9条优雅法则、掠夺者vs恶火、技巧范围、5杠杆、失败陷阱
            ├── 03-story-and-agency.md               # 第4章：四大叙事工具、妄想/标识/抽象、6种拓扑、代理权与跳桌、《辐射3》解剖
            ├── 04-decisions-and-balance.md          # 第5–6章：感受未来、信息平衡、心流断层、公平vs深度平衡、策略退化、5大平衡法
            ├── 05-multiplayer-and-yomi.md           # 第7章：收益矩阵、纳什均衡、RPS/猜硬币、心理战(Yomi)5边界、高致命性定律、反破坏
            ├── 06-motivation-and-interface.md       # 第8–9章：多巴胺(想要≠喜欢)、6类强化程序、玩家悔恨感、视觉层次、间接控制、60fps手感
            ├── 07-market-and-positioning.md         # 第10章：设计目的、马太效应、创新者困境、价值曲线、又高又细的钉子、证实偏见与预期
            ├── 08-iteration-and-knowledge.md        # 第3部分导论 + 第11–13章：假设陷阱、规划周期、5大规划偏差、测试协议、灰盒、9张知识卡、依赖堆栈
            ├── 09-team-decisions-and-values.md      # 第14–17章 + 结束语：分布式思维、沟通意图、团队风气、社交动力与进步原则、8大决策效应、4核心价值
            └── 10-diagnostic-checklists.md          # 6大场景即用型实战评审检查清单
```

---

## 典型使用示例

安装后，在任意主流 Agent 中直接用自然语言提问即可自动触发 `experience-engine` Skill：

- **新游立项评审**：*“用体验引擎的方法帮我做这款肉鸽卡牌的竞品价值曲线（Value Curve），并做核心玩法减法测试与依赖堆栈拆解。”*
- **机制与手感诊断**：*“帮我用 9 条优雅法则和掠夺者 vs. 恶火的视角，评审我这 3 个新技能设计有没有职责重叠或内容限制陷阱。”*
- **多人 PvP 与平衡**：*“把我们这 4 个兵种画成收益矩阵检查是否存在纯纳什均衡，并设计能激发 Yomi 心理战的信息操纵与模糊边界。”*
- **留存与设计伦理**：*“审计我们这套每日任务和抽奖系统，有没有固定比例尘封时刻、外在奖励挤出内在乐趣，或者引发玩家悔恨感的风险？”*
- **测试与研发流程**：*“给我们的灰盒战斗关卡写一份标准的 Playtesting 观察测试协议（含测试者分层、沉默守则与非引导追问脚本）。”*
- **团队管理与复杂变更**：*“距离封版只剩 3 周，发现一个破坏核心 Boss 战的道具，用 8 大决策效应框架帮我评估各方案并制定低成本探针。”*

---

## 致谢与版权说明

本仓库内容为基于 Tynan Sylvester 所著 *Designing Games: A Guide to Engineering Experiences*（中文版《体验引擎：游戏设计全景探秘》，秦彬译）原创提炼重构的结构化方法论、诊断清单与工具脚本，**不包含原书逐字正文与插图**，仅供学习与游戏设计工作流辅助。请支持购买正版原著。
