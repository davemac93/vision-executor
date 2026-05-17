---
type: dashboard
last_refreshed: YYYY-MM-DD HH:MM
---

# Dashboard

> **Layer 4 of vision-executor.** Everything in one place.
>
> Refresh: run `/dashboard` (regenerates this file from live data). Read-only view: `/dashboard show` or just open this file in Obsidian — the embedded sections below update automatically; the computed sections refresh when the skill runs.

---

## 🎯 Today

### ONE Big Thing

![[Tasks#ONE Big Thing — Today]]

### Tasks

![[Tasks#Today]]

---

## 📍 This Week

*Computed by `/dashboard`. Refresh to update.*

- **Week's ONE Big Thing:** *(from [[3. Weekly Review]])*
- **Building hours:** today __ /__ · week-so-far __ /__
- **Personal branding hours:** today __ /__ · week-so-far __ /__
- **Knowledge notes saved:** today __ · week __ (target __)
- **Idea-validator sessions:** week __ (target __)

---

## 🚀 Active Projects

*Live embed from [[Projects#Active]]. Updates the moment a project's status changes in `Projects.md` — same way the Today tasks above update from `Tasks.md`. `/dashboard` regenerates `Projects.md` itself from each `Projects/{name}/CLAUDE.md` Project Header block.*

![[Projects#Active]]

---

## 💡 Idea Pipeline

*Computed by `/dashboard`. Counts files in each `Ideas/{status}/` folder.*

- **raw:** _ · **validating:** _ · **validated:** _ · **building:** _ · **killed (lifetime):** _
- **Stalled (no movement in 14+ days):** _
- **Recent decisions (last 7 days):** _ promotions, _ kills

🟢 / 🟡 / 🔴 *(health signal — see `/idea-status` for full dashboard)*

---

## 📚 Knowledge — Recent

*Computed by `/dashboard`. Last 7 days of knowledge notes, grouped by category.*

*(empty until first knowledge note saved via `/knowledge-quick` or `/knowledge-save`)*

- _category_ (_n_): [[YYYY-MM-DD-slug]]

---

## 🎯 Goals — At a Glance

*Computed by `/dashboard`. Read from `Goals/1. Yearly Goals.md` and `Goals/2. Monthly Goals.md`.*

- **Year metric:** _ / _ target  (__%)
- **Current quarter:** Q_
- **Quarterly milestones on pace:** _ / _  *(✅ count, ⚠️ count, ❌ count)*
- **Goals needing re-validation (>90 days since `/goal-validator`):** _

---

## 🧠 Where to go next

*Computed by `/dashboard` based on time-of-day + state.*

- **Morning** → run `/daily` (chains `/todo morning`)
- **Mid-day capture** → `/knowledge-quick <content>` or `/business-idea`
- **Mid-day task add** → `/todo add <text> [--today | --tomorrow]`
- **Evening** → `/daily evening` (chains `/todo plan`, then `/push`)
- **Sunday** → `/weekly`
- **Last day of month** → `/monthly`
- **New goal arrives** → `/goal-validator`
- **Old goal feels stale** → `/goal-validator` (re-run on goals >90 days since last validation)

---

## Cascade quick links

- [[0. Three Year Goals]] — vision
- [[1. Yearly Goals]] — outcomes + quarterly milestones
- [[2. Monthly Goals]] — this month
- [[3. Weekly Review]] — this week
- [[Tasks]] — all tasks (single source of truth)

---

*Refresh this file with `/dashboard`. See `.claude/skills/dashboard/SKILL.md` for the Project Header convention that gives active projects richer rendering above.*
