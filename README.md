<div align="center">

<img src="./assets/banner.jpg" alt="Experience Engine — Game Design Constitution for AI Agents" width="100%" />

# EXPERIENCE ENGINE

### The Game Design Constitution for AI Agents in the Post-Game-Dev Era

*Turn any coding agent into a ruthless, systems-thinking Game Director — grounded in Tynan Sylvester's **Designing Games** (《体验引擎》).*

<p>
  <a href="./README.md"><strong>English</strong></a> ·
  <a href="./README.zh-CN.md"><strong>简体中文</strong></a> ·
  <a href="./skills/experience-engine/SKILL.md">Skill Core (EN)</a> ·
  <a href="./docs/zh-CN/README.md">中文手册</a>
</p>

<p>
  <a href="https://github.com/Justin-sky/experience-engine-skill/blob/main/LICENSE"><img src="https://img.shields.io/badge/License-MIT-0ea5e9?style=flat-square" alt="License: MIT" /></a>
  <a href="https://agentskills.io/"><img src="https://img.shields.io/badge/Standard-Agent%20Skills-f59e0b?style=flat-square" alt="Agent Skills Standard" /></a>
  <img src="https://img.shields.io/badge/Agents-40%2B%20Supported-10b981?style=flat-square" alt="40+ Agents Supported" />
  <img src="https://img.shields.io/badge/Architecture-Progressive%20Disclosure-6366f1?style=flat-square" alt="Progressive Disclosure" />
  <img src="https://img.shields.io/badge/Coverage-17%20Chapters%20%E2%86%92%2010%20Playbooks-ec4899?style=flat-square" alt="17 Chapters to 10 Playbooks" />
</p>

</div>

---

## ⚡ Install in One Line

Works natively across **Claude Code**, **Cursor**, **OpenAI Codex**, **Google Antigravity**, **Gemini CLI**, **Windsurf**, **GitHub Copilot**, **Cline**, **Roo Code**, **OpenCode**, **Trae**, **Kiro**, and **40+ agents**:

```bash
npx skills add Justin-sky/experience-engine-skill -g --all
```

> Want project-local scope or specific agents? Jump to [All Installation Methods](#-all-installation-methods).

---

## 🧭 Why This Exists: The Post-Game-Dev Era

**Code is now cheap. Design judgment is the new bottleneck.**

In the **Post-Game-Dev Era**, AI coding agents can scaffold a playable Unity, Godot, Unreal, or WebGL prototype in an afternoon. Shaders, state machines, pathfinding, and UI boilerplate are no longer the hard part.

**Yet 95% of AI-built games still feel hollow, bloated, or dead on arrival.**

Why? Because coding agents are trained to be *helpful coders*, not *disciplined game designers*. Without an explicit **Game Design Constitution**, an AI agent will cheerfully agree with every idea and lead your project straight into fatal traps:

| Failure Mode | Default Coding Agent | Agent Governed by `experience-engine` |
| :--- | :--- | :--- |
| **Mechanic Critique** | *"Cool idea! Tune the damage, add flashy VFX, and give it a shield."* | Audits against **9 Elegance Heuristics** & *SC2* **Predator vs. Hellion** spatial geometry; cuts role overlap before a line of VFX is written. |
| **Scope & Positioning** | Bolts every popular genre feature together into a **"Short Wide Stump"** that loses to every incumbent. | Plots a competitive **Value Curve**, forces a **"Tall Thin Spike"** on 1–2 uncontested values, and runs the **95% Core Gameplay Subtractive Test**. |
| **PvP & Balance** | Tweaks isolated numbers (`+10% ATK / -10% HP`) blindly. | Maps atomic **Payoff Matrices**, eliminates single pure **Nash Equilibria**, and engineers **5 Yomi Fuzzy Boundaries** & High-Lethality timing. |
| **Narrative & Agency** | Writes bloated $2^n$ branching dialogue trees and locks controls during cutscenes. | Replaces flow-breaking cutscenes with **Soft Scripting**, **World Narrative**, & **Emergent Story**; solves **Desk-Jumping** via goal alignment. |
| **Production & Iteration** | Generates 200-page waterfall GDDs and polishes assets on day 1 (**Premature Production**). | Computes **Dependency Stack** cascading risk ($0.3^5 = 0.2\%$), enforces **Greybox Discipline**, and writes silent **Playtesting Protocols**. |
| **Retention & Ethics** | Suggests manipulative daily chores and Skinner-box paywalls. | Separates **Dopamine (Wanting)** from **Fulfillment (Liking)**, prevents extrinsic crowding-out, and flags **Player's Remorse**. |

> **Core Axiom**: A game is not a movie, a novel, or a feature checklist — it is an **Experience Engine** whose sole output is human emotion.

---

## 🔍 Real Before / After: Seeing the Constitution in Action

**Prompt**: *"I'm designing a fast melee mech unit that dives into enemy swarms and triggers a self-centered circular electric shockwave. Review it."*

<table>
<tr>
<th width="46%">❌ Default AI Agent</th>
<th width="54%">✅ AI Agent + <code>experience-engine</code></th>
</tr>
<tr>
<td valign="top">

"That sounds awesome and impactful! To make it feel even better:
- Add bright lightning particle effects and screen shake.
- Give it a temporary shield when diving in so it doesn't die instantly.
- Balance its AoE radius and damage through playtesting.
- Consider adding 3 upgrade variants for more strategic depth."

*(Result: Validates paper fantasy, inflates complexity, triggers premature VFX work.)*

</td>
<td valign="top">

1. **Elegance & Geometry Audit (*SC2* Predator vs. Hellion)**: A self-centered melee ring encourages "dive in and pray"—collapsing positional micro, terrain use, and ally cover. Compare against a **mid-range narrow line/cone + deliberate 2.5s cooldown window**, which unlocks kiting, enemy alignment vs. spreading, and high-ground play.
2. **Balance & Role-Overlap Warning**: Adding a dive-shield is a band-aid that creates hidden coupling. **Lock core identity first**, then tune secondary costs instead of stacking defensive mechanics.
3. **1-Hour Greybox Experiment (No VFX)**: Test both geometries as untextured blocks across 3 silent observation runs; compare player micro-decisions before writing a single shader.

</td>
</tr>
</table>

---

## 🏛️ The 5 Iron Laws Enforced on Your Agent

Every time `experience-engine` activates, your agent is bound by five mandatory engineering rules:
1. **Anchor Every Verdict in Emotion** — Trace every mechanic or numeric edit to the exact **Human Value** shifted, emotion triggered, and impact on **Flow**.
2. **Expose Explicit Tradeoffs** — No free lunches. Every recommendation must declare its hidden tax (cognitive load, dev cost, balance coupling, fictional friction, or team politics).
3. **Language-Adaptive Canonical Terminology** — English-core skill with bilingual auto-triggers: replies in pure canonical English for English prompts (zero Chinese leakage), or fluent Chinese with English originals inline for Chinese prompts (e.g., *Emergent Elegance*, *Emotional Misattribution*, *Yomi*, *Value Curve*, *Dependency Stack*, *Premature Production*).
4. **Separate Feeling from Confabulation** — Applies the **Emotional Black Box** rule when reading user/tester feedback: trust *what* players felt, distrust *why* they claim they felt it.
5. **Map ≠ Territory** — Treats every design principle as a falsifiable hypothesis and ends with the **cheapest, fastest greybox or playtest verification step**.

---

## 🎯 6 Battle-Tested Prompts to Try Immediately

Once installed, talk naturally in English or Chinese — your agent automatically activates `experience-engine`:

<details open>
<summary><strong>1. Concept & Market Positioning Audit</strong></summary>

> *"Plot a comparative Value Curve for my roguelike deckbuilder against Slay the Spire and Balatro. Identify 1–2 uncontested 'Tall Thin Spikes', cut the 'Short Wide Stump' bloat, run the Core Gameplay Subtractive Test, and build a Dependency Stack with cascading uncertainty ($p^n$) risks."*

</details>

<details>
<summary><strong>2. Core Mechanics, Elegance & Game Feel Review</strong></summary>

> *"Audit these 4 player abilities against the 9 Elegance Heuristics—flag any role overlap, scale mismatches, or '20-foot rocket boots' level-design restrictions. Then check our combat HUD for graybox-to-art noise, visual hierarchy, and input exclusivity."*

</details>

<details>
<summary><strong>3. Narrative Architecture & Player Agency Fix</strong></summary>

> *"Our branching RPG story is blowing up in authoring cost and players keep desk-jumping during emotional briefings. Redesign it using the 4 Narrative Tools, Story Convergence topology, and motivation-alignment techniques."*

</details>

<details>
<summary><strong>4. PvP Game Theory & Yomi Mind-Games Design</strong></summary>

> *"Map our 4 PvP faction units into atomic payoff matrices to verify zero single pure Nash equilibria, then layer in at least 3 Yomi Fuzzy Boundaries (information manipulation, continuous blending, context-shifting payoffs) and audit our TTK."*

</details>

<details>
<summary><strong>5. Retention Loop & Monetization Ethics Audit</strong></summary>

> *"Audit our daily quests, gacha drops, and battle pass for fixed-ratio 'shelf moments', extrinsic-reward crowding out of intrinsic exploration, and Player's Remorse risks."*

</details>

<details>
<summary><strong>6. Playtest Protocol, Greybox Plan & Late-Cycle Crisis Triage</strong></summary>

> *"We're 3 weeks from feature lock and playtesters found a speed potion that cheeses our flagship boss, but marketing already announced the item. Run the 8 Decision Effects matrix across candidate fixes and propose a 1-day low-risk information probe."*

</details>

---

## 🚀 All Installation Methods

<details>
<summary><strong>Click to expand all installation options (Universal CLI / Claude Code Marketplace / Antigravity Native / Zero-Node Scripts)</strong></summary>

### 1. Universal One-Line CLI (Recommended — 40+ Agents)

```bash
# Install globally to all detected mainstream agents
npx skills add Justin-sky/experience-engine-skill -g --all

# Install only to specific agents (global)
npx skills add Justin-sky/experience-engine-skill -g -a claude-code cursor codex antigravity gemini-cli

# Install into current game project only (.agents/skills/experience-engine)
npx skills add Justin-sky/experience-engine-skill

# Preview available skills without installing
npx skills add Justin-sky/experience-engine-skill --list
```

### 2. Claude Code Native Plugin Marketplace

Inside Claude Code:
```text
/plugin marketplace add Justin-sky/experience-engine-skill
/plugin install experience-engine@experience-engine-marketplace
```

### 3. Google Antigravity Native Plugin

```bash
git clone https://github.com/Justin-sky/experience-engine-skill.git ~/.gemini/config/plugins/experience-engine
```

### 4. Zero-Node Fallback Scripts (macOS / Linux / Windows)

```bash
# macOS / Linux (auto-detects installed agent dirs; pass --all or --project as needed)
git clone https://github.com/Justin-sky/experience-engine-skill.git && ./experience-engine-skill/scripts/install.sh

# Windows PowerShell
git clone https://github.com/Justin-sky/experience-engine-skill.git; .\experience-engine-skill\scripts\install.ps1
```

</details>

---

## 🤝 Contributing & Roadmap

- [x] Pure-English canonical skill core ([`skills/experience-engine/`](./skills/experience-engine/SKILL.md) & `references/01..10.md`) with full Chinese companion playbooks in [`docs/zh-CN/`](./docs/zh-CN/README.md)
- [ ] Engine-specific diagnostic add-ons (Unity / Godot / Unreal greybox & telemetry templates)
- [ ] Community-contributed real indie game postmortems evaluated through the Experience Engine rubric

Issues and PRs are always welcome! If this skill saved your game from feature creep, premature polish, or a broken core loop, **drop a ⭐ Star** so more indie & AI-native game developers can find it.

---

## 📜 Attribution & License

- **License**: [MIT](./LICENSE)
- **Intellectual Inspiration**: Distilled and restructured from Tynan Sylvester's *Designing Games: A Guide to Engineering Experiences* (O'Reilly Media; Chinese edition《体验引擎：游戏设计全景探秘》, translated by Black Qin).
- **Copyright Compliance**: This repository contains **100% original synthesized frameworks, checklists, and scripts** — zero verbatim book text or original figures are included. Please support the author by purchasing the official book!
