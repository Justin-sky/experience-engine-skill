<div align="center">

<img src="./assets/banner.jpg" alt="Experience Engine — Game Design Constitution for AI Agents" width="100%" />

# EXPERIENCE ENGINE

**The Game Design Constitution for AI Agents in the Post-Game-Dev Era**

[English](./README.md) · [简体中文](./README.zh-CN.md) · [Inspect `SKILL.md`](./skills/experience-engine/SKILL.md)

</div>

```bash
npx skills add Justin-sky/experience-engine-skill -g --all
```

---

## Why This Exists

In the **Post-Game-Dev Era**, AI coding agents can scaffold a playable Unity, Godot, Unreal, or WebGL build in an afternoon. Code is cheap. **Design judgment is now the entire bottleneck.**

Left ungoverned, coding agents optimize for *compiling features that sound cool on paper*—and systematically ruin games:
- They rubber-stamp feature creep until your game collapses into a **"Short Wide Stump"** that loses to every incumbent.
- They encourage **Premature Production** (polishing shaders and assets before greybox mechanics survive a single playtest).
- They tweak isolated spreadsheet numbers while missing **Nash equilibrium collapse**, **degenerate strategies**, **Flow gaps**, and **invisible input latency**.
- They write polite, useless critiques (*"add more depth, polish game feel, balance through testing"*).

**This is not a generic "act as a senior game designer" prompt wrapper.**  
It is a rigorous, 10-module engineering canon distilled from all 17 chapters of Tynan Sylvester's (*RimWorld*) ***Designing Games: A Guide to Engineering Experiences*** (《体验引擎》)—built to force AI agents to reason with concrete game-design laws, math, and explicit tradeoffs.

---

## Proof of Substance: Concrete Laws Baked Into `references/`

Click any module below to inspect the raw documents directly—no hand-waving, no filler:

### 1. Cascading Uncertainty & Dependency Ordering ([`08-iteration-and-knowledge.md`](./skills/experience-engine/references/08-iteration-and-knowledge.md))
- **Math of Rework**: Dependencies multiply uncertainty exponentially up the stack ($P_{\text{unchanged}} = p^n$). A 5-layer original stack at 30% per-layer certainty has a **$0.3^5 = 0.2\%$** survival rate (even a safe sequel at 80% drops to **$33\%$**).
- **Optimism Calibration**: Empirical estimation tests show unchecked **90% designer confidence ≈ 30% real-world success**.
- **True Analogy**: A film script is **not** a GDD—it is a **Playable Greybox Prototype** (because human brains cannot simulate emergent rule × player interaction on paper).
- **Core Gameplay Subtractive Test**: Cut ≥95% of features until the experience collapses, restore the last cut, and lock the remaining 3–5 base elements before building anything above them.

### 2. Elegance as Geometry & Interaction Surface ([`02-elegance-and-skill.md`](./skills/experience-engine/references/02-elegance-and-skill.md))
- ***StarCraft II* Predator vs. Hellion**: Why Blizzard cut the flashy cyber-tiger (fast `1.0s` melee + circular AoE → "dive in and pray") and kept the plainer Hellion (mid-range narrow line + slow `2.5s` cooldown → unlocks **kiting**, alignment vs. spreading, high-ground & wall synergy).
- **Hidden Content Taxes**: Catches **"20-Foot Rocket Boots"** traps (awesome in prototype, then forces every level designer to delete low roofs and spam invisible walls for 2 years) and **Subsystem Scale Mismatch** (*MTG*'s `7 cards / 20 life / 3–10 mana` vs. foot soldier mixed with 1000-lb bomber jet).

### 3. Game Theory, Mixed Strategies & Yomi Engineering ([`05-multiplayer-and-yomi.md`](./skills/experience-engine/references/05-multiplayer-and-yomi.md))
- **No Bloated Counter Webs**: Every non-pure-Nash core reduces cleanly to **3-way RPS** (symmetric) or **2×2 Matching Pennies** (asymmetric, e.g., *SC2* TvZ `{Marine, Siege Tank} × {Baneling, Mutalisk}`). Adding 5-way *RPS-Lizard-Spock* adds **zero** predictive depth—only memory tax.
- **Equal-Payoff Mixed-Strategy Law**: At mixed Nash equilibrium, every active option yields identical expected value (Soccer penalty kick data: `59.7%` strong / `40.3%` weak → invariant `74.0%` score rate).
- **The High-Lethality Law**: High lethality (1–2 shot kills) forces decisive play **out of line of sight**, maximizing **Yomi** mind games; low lethality (25-shot kills) shifts victory to visible aim tracking and collapses Yomi.
- **5 Yomi Fuzzy Boundaries**: Continuous strategy blending, context-shifting payoffs, non-random human psychology, Gather/Deny/Deceive info tools, and ≤4-mind spatial engagement isolation.

### 4. Information Balance, Input Pipeline & Invisible Balance ([`04`](./skills/experience-engine/references/04-decisions-and-balance.md) · [`06`](./skills/experience-engine/references/06-motivation-and-interface.md))
- **Zero-Mechanic-Change Fixes**: *Modern Warfare 2*'s wall-hack Heartbeat Sensor killed stealth tension—fixed purely by **2 information restrictions** (Ninja perk immunity + 3.5s sweep delay), changing zero underlying mechanics.
- **4-Stage Render Pipeline Latency**: `Frame 0 (Input) → Frame 1 (CPU) → Frame 2 (GPU) → Frame 3 (Display)` + ~50ms TV = **183ms at 30fps** (forcing ~1/5s lead-prediction), vs. Carmack's **1/3 per-frame compute budget** at 60fps.
- **Invisible Balance Lever**: *Halo* curbed close-quarters sniper dominance purely by **disabling aim assist when un-scoped**—zero damage nerfs, completely invisible to players.
- **Dopamine ≠ Pleasure**: Neuroscientific split between **Wanting (Motivation)** and **Liking (Fulfillment)**; auditing FR/VR/FI/VI/DRL/DRH schedules, **Shelf Moments**, extrinsic crowding-out (*Deci*), and **Player's Remorse**.

### 5. Emotional Mechanics, Value Curves & Complex Decisions ([`01`](./skills/experience-engine/references/01-experience-engine.md) · [`07`](./skills/experience-engine/references/07-market-and-positioning.md) · [`09`](./skills/experience-engine/references/09-team-decisions-and-values.md))
- **Playtest Signal Splitting (Capilano Bridge 4× Misattribution)**: Always separate *what* testers felt (usually accurate) from *why* they claim they felt it (frequently post-hoc confabulation).
- **Two-Factor Immersion**: `Flow + Mechanical Arousal + Fictional Cognitive Label = Immersion`.
- **Law of Competitive Value**: Only axes where you are **#1 or uncontested** drive sales (*BioShock* invented 2 uncontested axes; 1-dev *Garry's Mod* spiked 1 axis to 1M+ sales). Anything mediocre is a **Short Wide Stump**.
- **8 Decision Effects Matrix**: Evaluates late-cycle changes across Design, Dev Cost, Immaturity Burden, Catastrophic Failure Risk, Process Burden, Political Effects, Cultural Effects, and Decision Cost—favoring 1-day low-risk knowledge probes over blind commitment.

---

## Default Agent vs. `experience-engine` (Real Critique Diff)

**Prompt**: *"Review my fast melee mech unit that dives into enemy swarms and triggers a self-centered circular electric shockwave."*

| ❌ Default Coding Agent | ✅ Governed by `experience-engine` |
| :--- | :--- |
| *"Cool and impactful! Add bright lightning VFX and screen shake, give it a temporary dive-shield so it doesn't die instantly, tune AoE radius via playtesting, and add 3 upgrade variants for extra depth."* | **1. Geometry Audit (*SC2* Predator vs. Hellion)**: A self-centered melee ring degrades into "dive in and pray"—destroying positional micro, terrain, and ally cover. Test a **mid-range narrow line/cone + deliberate 2.5s cooldown window** to unlock kiting, alignment vs. spreading, and high-ground play.<br>**2. Balance Coupling**: A dive-shield is a band-aid creating role overlap. **Lock core identity**, tune secondary costs instead.<br>**3. Anti-Premature Production**: Zero VFX yet. Run a **1-hour untextured greybox A/B test** across 3 silent observation runs comparing player micro-decisions. |

---

## Direct Reference Index (Read the Raw Files)

All 10 reference playbooks live under [`skills/experience-engine/references/`](./skills/experience-engine/references/) *(written in Chinese with canonical English game-design terminology inline; LLMs read them natively and respond in English when prompted in English)*:

| File | Book Scope | Core Engineering Contents |
| :--- | :--- | :--- |
| [`01-experience-engine.md`](./skills/experience-engine/references/01-experience-engine.md) | Part 1 & Ch. 1 | Indirect causal pipeline, Human Values, Emotional Black Box & Misattribution, 12 Basic Triggers, Fiction vs. Mechanics, 2D Emotion Space, Flow, Two-Factor Immersion |
| [`02-elegance-and-skill.md`](./skills/experience-engine/references/02-elegance-and-skill.md) | Part 2 & Ch. 2–3 | Elegance formula, Emergent Elegance, 9 Smelling Elegance heuristics, Predator vs. Hellion, Skill Range, 5 Extension Levers, Failure Traps |
| [`03-story-and-agency.md`](./skills/experience-engine/references/03-story-and-agency.md) | Ch. 4 | Hard/Soft Script, World Narrative, Emergent Story (Apophenia/Labeling/Abstraction/Records/Commentary), 6 Story Topologies, Desk-Jumping 4-tier fixes, *Fallout 3* audit |
| [`04-decisions-and-balance.md`](./skills/experience-engine/references/04-decisions-and-balance.md) | Ch. 5–6 | Feeling the Future, AI Predictability, Info Starvation vs. Overload, 4 Info-Hiding methods, Fictional Ambiguity & Meta-Info, Leaky Teacup Flow, Fairness vs. Depth, Degenerate Strategies, 5 Balancing Methods |
| [`05-multiplayer-and-yomi.md`](./skills/experience-engine/references/05-multiplayer-and-yomi.md) | Ch. 7 | Payoff Matrices, Nash Equilibrium hierarchy, 3-way RPS & 2×2 Matching Pennies, Mixed-Strategy equal-payoff law, 5 Yomi Fuzzy Boundaries, High-Lethality Law, Griefing & Skill Disparity |
| [`06-motivation-and-interface.md`](./skills/experience-engine/references/06-motivation-and-interface.md) | Ch. 8–9 | Wanting vs. Liking, 6 Reinforcement Schedules + Layered/Emergent, Extrinsic crowding-out, Player's Remorse, Metaphor Vocabulary, Visual Hierarchy, Diverse Redundancy, Indirect Control, Input Feel & 3–4 Frame Latency |
| [`07-market-and-positioning.md`](./skills/experience-engine/references/07-market-and-positioning.md) | Ch. 10 | Design Purpose constraints, Winner-Take-All & Matthew Effect, Innovator's Dilemma, Value Curves, Tall Thin Spikes vs. Short Wide Stumps, Confirmation Bias & Expectation Setting |
| [`08-iteration-and-knowledge.md`](./skills/experience-engine/references/08-iteration-and-knowledge.md) | Part 3 & Ch. 11–13 | Borrowed/Innate Assumptions, 5 Planning Horizon laws, 5 Overplanning Biases (90%→30%), Silent Playtest Protocol, Greyboxing vs. Premature Production, 9 Knowledge Cards, Dependency Stack ($p^n$) & Core Subtractive Test |
| [`09-team-decisions-and-values.md`](./skills/experience-engine/references/09-team-decisions-and-values.md) | Ch. 14–17 & Ending | Taylorism vs. Distributed Cognition, Natural Authority & Communicating Intent, Studio Climate Payoff Matrix, Fear vs. Love, Rubber Chicken & Progress Principle, 8 Decision Effects Matrix, 4 Core Values |
| [`10-diagnostic-checklists.md`](./skills/experience-engine/references/10-diagnostic-checklists.md) | 6 Workflows | Ready-to-run audit checklists for Concept, Mechanics/Feel, Story/Agency, PvP Balance, Monetization Ethics, and Production Process |

---

## The 5 Non-Negotiable Rules Enforced on Your Agent

Defined in [`SKILL.md`](./skills/experience-engine/SKILL.md) — every critique or design proposal produced by the agent must:
1. **Anchor in Emotion** — Name the exact **Human Value** shifted, micro-emotion triggered, and **Flow** impact.
2. **Expose Tradeoffs** — Explicitly state what each recommendation costs (cognitive load, dev cost, balance coupling, fictional friction, or team politics).
3. **Preserve Canonical Terms** — Keep exact domain concepts inline rather than softening them into generic phrasing.
4. **Filter Misattribution** — Separate tester emotional truth from confabulated explanations.
5. **End With a Falsifiable Test** — Treat every model as a *map, not the territory*, and close with the cheapest greybox or observation check.

---

## 6 Prompts to Stress-Test Your Game Right Now

- **Positioning & Scope**: *"Plot a comparative Value Curve for my roguelike deckbuilder against Slay the Spire and Balatro, cut the Short Wide Stump bloat, run the 95% Core Gameplay Subtractive Test, and build a Dependency Stack with $p^n$ cascading risks."*
- **Elegance & HUD**: *"Run the 9 Elegance Heuristics on these 4 abilities—flag role overlap, scale mismatches, and 20-foot rocket boots level taxes. Then audit our HUD for graybox-to-art noise and same-finger control exclusivity."*
- **Narrative & Agency**: *"Our branching RPG dialogue is exploding in cost and players keep desk-jumping during serious briefings. Refactor it using the 4 Narrative Tools, Story Convergence, and motivation alignment."*
- **PvP & Yomi**: *"Model our 4 PvP units as atomic payoff matrices, eliminate any single pure Nash equilibrium, add 3 Yomi Fuzzy Boundaries, and evaluate whether our TTK matches the intended mind-game depth."*
- **Retention & Ethics**: *"Audit our daily quests, loot drops, and battle pass for fixed-ratio shelf moments, extrinsic crowding-out of intrinsic play, and Player's Remorse."*
- **Crisis Triage**: *"3 weeks before feature lock, playtesters found a speed potion that cheeses our flagship boss, and marketing already hyped it. Run the 8 Decision Effects matrix and design a 1-day low-risk information probe."*

---

## License & Attribution

[MIT License](./LICENSE). Distilled and restructured from Tynan Sylvester's *Designing Games: A Guide to Engineering Experiences* (O'Reilly Media; Chinese edition《体验引擎：游戏设计全景探秘》). Contains **zero verbatim copyrighted book text or original figures**—pure synthesized design frameworks, math, and checklists. Please support the author by buying the original book.
