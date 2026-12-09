<div align="center">

<img src="./assets/banner.jpg" alt="体验引擎 — 后游戏开发时代的 AI Agent 游戏设计宪法" width="100%" />

# EXPERIENCE ENGINE · 体验引擎

### 后游戏开发时代，为 AI Agent 制定的游戏开发设计宪法

*让任意编程 Agent 进化为具备系统思维与权衡意识的游戏总监 —— 深度提炼自 Tynan Sylvester 经典著作《体验引擎：游戏设计全景探秘》（**Designing Games**）。*

<p>
  <a href="./README.md"><strong>English</strong></a> ·
  <a href="./README.zh-CN.md"><strong>简体中文</strong></a> ·
  <a href="./skills/experience-engine/SKILL.md">Skill Core (EN)</a> ·
  <a href="./docs/zh-CN/README.md">中文手册</a>
</p>

<p>
  <a href="https://github.com/Justin-sky/experience-engine-skill/blob/main/LICENSE"><img src="https://img.shields.io/badge/License-MIT-0ea5e9?style=flat-square" alt="License: MIT" /></a>
  <a href="https://agentskills.io/"><img src="https://img.shields.io/badge/Standard-Agent%20Skills-f59e0b?style=flat-square" alt="Agent Skills Standard" /></a>
  <img src="https://img.shields.io/badge/Agents-40%2B%20主流工具兼容-10b981?style=flat-square" alt="40+ Agents Supported" />
  <img src="https://img.shields.io/badge/架构-3层渐进式披露-6366f1?style=flat-square" alt="Progressive Disclosure" />
  <img src="https://img.shields.io/badge/知识覆盖-全书17章%20%E2%86%92%2010份手册-ec4899?style=flat-square" alt="17 Chapters to 10 Playbooks" />
</p>

</div>

---

## ⚡ 一句话安装

原生兼容 **Claude Code**、**Cursor**、**OpenAI Codex**、**Google Antigravity**、**Gemini CLI**、**Windsurf**、**GitHub Copilot**、**Cline**、**Roo Code**、**OpenCode**、**Trae**、**Kiro** 等 **40+ 主流 Agent**：

```bash
npx skills add Justin-sky/experience-engine-skill -g --all
```

> 需要项目级安装、Claude Code 原生插件市场或无 Node 零依赖脚本？请直接查看 [全平台安装方式](#-全平台安装方式)。

---

## 🧭 为什么需要它：后游戏开发时代的新瓶颈

**当代码生成变得廉价，真正稀缺的不再是“写出来”，而是“设计对”。**

在**后游戏开发时代（The Post-Game-Dev Era）**，AI 编程 Agent 已经可以在一个下午搭出可运行的 Unity / Godot / Unreal / WebGL 原型。Shader、状态机、寻路算法和 UI 脚手架不再是壁垒。

**但 95% 由 AI 辅助制作的游戏，依然在诞生那一刻就死于空洞、臃肿与平庸。**

原因很简单：默认 AI Agent 被训练成**“讨好用户的写码助手”**，而不是**“对玩家体验负责的严格策划”**。如果没有一套明确写入系统级规范的**游戏开发设计宪法**，AI Agent 会兴高采烈地顺着你的每一次冲动，把项目一步步推入深坑：

| 研发致命陷阱 | 默认编程 Agent 的表现 | 挂载 `experience-engine` 后的 Agent |
| :--- | :--- | :--- |
| **机制评审** | “很酷的想法！建议加炫酷闪电特效、调高伤害，再加个护盾防暴毙。” | 直接用 **9 条优雅法则** 与《星际争霸 2》**掠夺者 vs. 恶火**几何模型排雷，砍掉职责重叠，绝不纵容纸面酷炫。 |
| **立项与定位** | 把热门游戏卖点全塞进一份方案，拼出一个拼不过任何竞品的**“又短又宽的矮树桩”**。 | 绘制竞品**价值曲线（Value Curve）**，强制打穿 1–2 个无竞争的**“又高又细的钉子”**，执行 **95% 核心玩法减法测试**。 |
| **PvP 与数值平衡** | 孤立微调单张表（`攻击 +10% / 血量 -10%`），按住葫芦浮起瓢。 | 构建原子级**收益矩阵**、消灭单一**纯纳什均衡**，注入 **Yomi 心理战 5 大模糊边界**与高致命性（TTK）节奏。 |
| **叙事与玩家代理权** | 写出 $2^n$ 爆炸的分支对话树，动不动锁操作播长过场。 | 用**软脚本**、**世界性故事**与**浮现故事**护住心流；用目标对齐与世界观去桌根治**跳桌行为（Desk-Jumping）**。 |
| **排期与迭代流程** | 吐出 200 页瀑布流 GDD，第一天就催你上高精度美术（**早产型创作**）。 | 量化**依赖堆栈层叠不确定性（$0.3^5 = 0.2\%$）**，死守**灰盒纪律**，产出静默观察 **Playtesting 测试协议**。 |
| **留存与商业伦理** | 堆砌打卡式每日任务与焦虑诱导抽卡。 | 严格区分**多巴胺（想要）**与**真实满足（喜欢）**，警惕外在奖励挤出内在热爱与**玩家悔恨感（Player's Remorse）**。 |

> **第一性公理**：游戏不是电影、不是小说、也不是特性清单——游戏是**制造体验的人工系统（Experience Engine）**，一切代码与美术的唯一产出都必须落脚到玩家大脑中的真实情感。

---

## 🔍 真实效果对比：普通 AI vs. 受宪法约束的 AI

**测试 Prompt**：“我正在设计一个高速近战机械单位，冲进怪群后以自身为圆心释放圆形电击波 AOE，帮我评审这个设计。”

<table>
<tr>
<th width="45%">❌ 默认 AI Agent</th>
<th width="55%">✅ 挂载 <code>experience-engine</code> 后</th>
</tr>
<tr>
<td valign="top">

“这个单位听起来非常炫酷、打击感十足！建议你可以：
- 配上华丽的闪电粒子特效和屏幕震动增强爽感；
- 冲进去时加一个临时护盾防止暴毙；
- 通过测试微调电击波伤害和半径；
- 考虑加 3 个进阶分支提升策略深度。”

*（结果：迎合纸面幻想、膨胀复杂度、诱发早产型美术投入。）*

</td>
<td valign="top">

1. **优雅与几何形态诊断（《星际争霸 2》掠夺者 vs. 恶火）**：以自身为圆心的近战 AOE 极易沦为“冲进怪群祈祷”的纯数值碰撞，彻底丧失走位、地形与友军掩护协同。建议对照**中程窄直线/扇形 + 刻意拉长的 2.5s 冷却窗口**，立刻释放边打边跑（Kiting）、穿串 vs. 散阵包夹的巨大涌现空间。
2. **平衡与耦合预警**：顺手加护盾是治标不治本的补丁，会引发职责重叠与非线性耦合。应先**锁死核心幻想**，再动次要代价旋钮。
3. **1 小时灰盒实验（严禁先做特效）**：用白盒方块对比两种几何形态，完成 3 轮静默观察测试，先验证走位微情感再写一行 Shader。

</td>
</tr>
</table>

---

## 🏛️ 强制写入 AI Agent 的 5 条设计宪法

每次 `experience-engine` 激活，Agent 都必须遵守以下五条硬纪律：
1. **以情感为终极锚点**：任何机制或数值建议都必须明确指出它改变了哪项**人类价值（Human Value）**、触发何种具体情感、对**心流**产生何种影响。
2. **显式摊牌权衡代价（Tradeoffs）**：不存在零代价神招——每条建议必须同步揭示其隐性税（认知负荷、研发成本、平衡耦合、虚构冲突或团队政治效应）。
3. **自动跟随语言与标准术语**：英文主干 Skill + 双语自动触发——中文提问时用规范中文并附英文原词回复（如 `浮现的优雅（Emergent Elegance）`、`情感错位（Emotional Misattribution）`、`心理战（Yomi）`、`价值曲线（Value Curve）`、`依赖堆栈（Dependency Stack）`、`早产型创作（Premature Production）`），英文提问时输出纯正英文。
4. **剥离情感黑盒与事后脑补**：分析玩家或测试反馈时，强制拆分“原始情绪感受（可信）”与“口头归因理由（高度怀疑）”。
5. **模型是地图而非真理**：明确标出待验证假设，并永远附上**成本最低、周期最短的灰盒验证或静默测试方案**。

---

## 🎯 6 条即复制即用的实战 Prompt

装好后无需记任何指令，直接在你的 AI Agent 中发问即可自动触发：

<details open>
<summary><strong>1. 新游立项与竞争定位审计</strong></summary>

> “用体验引擎的方法帮我给这款肉鸽卡牌画竞品**价值曲线（Value Curve）**，锁定 1–2 个无竞争的‘又高又细的钉子’，狠心砍掉‘矮树桩’冗余功能，做**核心玩法减法测试**，并拆出带层叠不确定性（$p^n$）估算的**依赖堆栈**。”

</details>

<details>
<summary><strong>2. 核心机制优雅度与战斗手感体检</strong></summary>

> “用 **9 条优雅法则** 审计这 4 个主角技能，排查职责重叠、规模不匹配与‘20 英尺火箭靴’式关卡限制陷阱；再检查战斗 HUD 的灰盒转美术噪声、动态视觉层次和同指操作互斥。”

</details>

<details>
<summary><strong>3. 叙事结构重构与跳桌治理</strong></summary>

> “我们的 RPG 分支剧情制作量已经爆炸，玩家还总在严肃简报时搞破坏（跳桌）。请用**四大叙事工具**、**故事聚合拓扑**与**动机对齐四级解法**帮我重构这套关卡叙事。”

</details>

<details>
<summary><strong>4. PvP 博弈论建模与心理战（Yomi）设计</strong></summary>

> “把我们这 4 个阵营的核心克制写成原子级**收益矩阵**，核查是否存在单一纯纳什均衡；再围绕信息获取/阻断/欺骗与连续配比注入至少 3 条 **Yomi 模糊边界**，并评估当前 TTK 是否匹配心理战目标。”

</details>

<details>
<summary><strong>5. 留存激励循环与设计伦理审查</strong></summary>

> “审计我们这套每日任务、抽卡掉落和赛季通行证：排查固定比例**尘封时刻**、**外在奖励挤出内在探索乐趣**，以及让玩家停下来就涌现**玩家悔恨感**的设计风险。”

</details>

<details>
<summary><strong>6. 灰盒测试协议与封版前危机决策</strong></summary>

> “距离封版只剩 3 周，测试发现前期支线的速度药水可以绕背无伤戏耍旗舰 Boss，但市场部门已经官宣了该道具。请用 **8 大决策效应矩阵** 评估全部备选方案，并制定 1 天低成本信息探针计划。”

</details>

---

## 🚀 全平台安装方式

<details>
<summary><strong>点击展开全部安装方式（通用 CLI / Claude Code 插件市场 / Antigravity 原生插件 / 无 Node 零依赖脚本）</strong></summary>

### 1. 全平台通用一键安装（推荐，支持 40+ 主流 Agent）

```bash
# 全局安装到本机所有已检测到的主流 Agent
npx skills add Justin-sky/experience-engine-skill -g --all

# 仅安装到指定 Agent（全局）
npx skills add Justin-sky/experience-engine-skill -g -a claude-code cursor codex antigravity gemini-cli

# 仅安装到当前游戏项目目录（.agents/skills/experience-engine）
npx skills add Justin-sky/experience-engine-skill

# 仅预览仓库内的 Skill 而不安装
npx skills add Justin-sky/experience-engine-skill --list
```

### 2. Claude Code 原生插件市场安装

```text
/plugin marketplace add Justin-sky/experience-engine-skill
/plugin install experience-engine@experience-engine-marketplace
```

### 3. Google Antigravity 原生插件安装

```bash
git clone https://github.com/Justin-sky/experience-engine-skill.git ~/.gemini/config/plugins/experience-engine
```

### 4. 无 Node.js 环境零依赖脚本

```bash
# macOS / Linux（自动检测本机已装 Agent，支持 --all 或 --project 参数）
git clone https://github.com/Justin-sky/experience-engine-skill.git && ./experience-engine-skill/scripts/install.sh

# Windows PowerShell
git clone https://github.com/Justin-sky/experience-engine-skill.git; .\experience-engine-skill\scripts\install.ps1
```

</details>

---

## 🤝 共建与路线图

- [x] Skill 内核全面升级为纯英文标准版（[`skills/experience-engine/`](./skills/experience-engine/SKILL.md)），完整中文手册保留于 [`docs/zh-CN/`](./docs/zh-CN/README.md) 供直接阅读
- [ ] 增补引擎实战扩展模板（Unity / Godot / Unreal 灰盒与埋点遥测规范）
- [ ] 收集社区真实独立游戏案例，用《体验引擎》标尺做公开复盘

欢迎提交 Issue / PR！如果这套设计宪法帮你的 AI Agent 少踩了一次过度规划、早产型创作或数值崩盘的坑，欢迎点一颗 **⭐ Star**，让更多后游戏开发时代的独立开发者与 AI 创作者看到它！

---

## 📜 致谢与版权声明

- **开源协议**：[MIT](./LICENSE)
- **思想致敬**：基于 Tynan Sylvester 著作 *Designing Games: A Guide to Engineering Experiences*（中文版《体验引擎：游戏设计全景探秘》，秦彬译）原创提炼重构。
- **合规声明**：本仓库 **100% 为原创提炼的结构化方法论、诊断清单与安装脚本**，不含任何原书逐字正文与原书插图。强烈推荐购买并阅读原著！
