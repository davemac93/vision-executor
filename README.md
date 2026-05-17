# vision-executor

> **The interactive evolution of a Notion goal-tracker dashboard.**
>
> Most dashboards *display* your goals on a pretty page. Vision-executor **asks you about them**, pressure-tests them, holds you accountable, and tells you what to do next — like a personal assistant who never gets bored of reading your daily notes.
>
> **Four layers, one daily ritual:**
>
> 1. **Goal Tracker** — set 3-year / yearly / monthly / weekly goals. Run weekly + monthly reviews. Keep daily actions tied to the long-term vision.
> 2. **Idea Validator** — capture business / product / project ideas as proper notes. Pressure-test them with a 10-question investor interrogation before you write a line of code.
> 3. **Knowledge Base** — capture insights from reels, articles, podcasts, repos. Auto-categorize into 9 fixed categories. Structure the text so a future semantic search can find it.
> 4. **Dashboard** — one live page (`Dashboard.md`) showing today's tasks, active projects, idea pipeline, recent knowledge, goal progress, and the next command to run. The Notion-killer view, made interactive.
>
> Plus an interactive **task layer** (`/todo`) that makes the daily loop feel less like writing markdown and more like talking to a focused assistant.

Every feature works through Claude Code slash commands inside your vault. No mobile app, no web UI — just markdown, a terminal, and Obsidian.

Status: **draft** · MIT License · Zero dependencies (until Phase 2 — vector search)

---

## Getting Started — your first 30 minutes

Do these four steps once, in order. Each unlocks the next.

### Step 1 — Tell Claude who you are (5 min)

Copy the template, fill it in:

```bash
cp USER.md.template USER.md
```

`USER.md` is gitignored. Be honest with the expertise ratings (1–10 per area), the communication preferences, and the "how to push back on me" section — that's how Claude learns to talk to *you*. A backend engineer and a marketer should hear completely different explanations of the same idea.

Without `USER.md`, every reply is a generic guess. With it, the system feels personal from session one.

### Step 2 — Set your goals with Claude (15 min)

Copy the state template:

```bash
cp CLAUDE.local.md.template CLAUDE.local.md
```

Then in Claude Code, ask:

> "Walk me through filling in my 3-year vision and quarterly milestones."

Claude will read `USER.md`, then `Goals/0. Three Year Goals.md` and `Goals/1. Yearly Goals.md`, then ask you the right questions one at a time — what outcomes you actually want (income, brand, craft, lifestyle), what to drop, what's realistic. As each goal lands, run:

```
/goal-validator
```

…to pressure-test it against the 3-year vision. Catches bad bets early (the classic: *"I'll learn a deprecated language"* with no chain to income).

By the end of Step 2, you have:
- A real 3-year vision (not a Notion template you'll never re-read)
- Quarterly milestones per outcome
- Each one validated for vision relevance

### Step 3 — Create your first project (~10 min, hands-on)

You'll do this with Claude:

> "Create a project for X. Link it to my Q__ milestone."

Claude scaffolds `Projects/{name}/CLAUDE.md` with the project's purpose, the goal it advances, and a next-actions list.

If the project is a business idea you're still unsure about, run `/business-idea` first to capture the full shape, then `/idea-validator` to pressure-test it before committing.

### Step 4 — Plan tomorrow's tasks tonight (2 min)

Every evening, run:

```
/todo plan
```

…to fill `Tasks.md → Tomorrow` and set tomorrow's ONE Big Thing. Then in the morning, `/daily` automatically hoists everything into Today. **Zero friction**, every morning. This is the loop that makes the system feel like an assistant rather than a journal.

### Step 5 — Open the Dashboard (always)

Open `Dashboard.md` in Obsidian and **pin it as a tab**. This is your home page — today's tasks, active projects, idea pipeline, recent knowledge, goal progress, and the suggested next command, all on one page.

Refresh it with:

```
/dashboard
```

…anytime you want the latest numbers. Run it at session start, after a `/weekly`, or just when you want situational awareness.

That's it. After this 30-minute setup, the daily ritual is:

| Morning (3 min) | Evening (5 min) |
|------------------|------------------|
| `/daily` | `/daily evening` → chains `/todo plan` |

Sundays: `/weekly`. End of month: `/monthly`. Mid-day captures: `/knowledge-quick` for insights, `/business-idea` for new ideas, `/todo add <text>` for a quick task. Anytime: `/dashboard` for the live view.

---

## The Four Layers

### 1. Goal Tracker — *don't drift*

A cascade from your 3-year vision down to today's task. Every layer references the one above it.

```
Goals/0. Three Year Goals.md         ←  the outcomes you'd actually trade time for
Goals/1. Yearly Goals.md             ←  quarterly milestones per outcome
Goals/2. Monthly Goals.md            ←  this month's ONE Big Thing
Goals/3. Weekly Review.md            ←  this week's ONE Big Thing (set every Sunday)
Daily Notes/YYYY-MM-DD.md            ←  today's focus, surfaced from the cascade
```

The skills that keep this alive:

| When | Skill | What it does |
|------|-------|--------------|
| Morning | `/daily` | Creates today's note, surfaces the week's ONE Big Thing + month's ONE Big Thing + any open idea-validator next actions. |
| Evening | `/daily evening` | Rolls up actual building / personal-branding hours, asks what code thing you learned, flags any task that didn't trace back to a goal. |
| Sunday | `/weekly` | Reads the past 7 daily notes. Aggregates real hour counts (not impressions), counts knowledge notes saved, surfaces follower delta. Sets next week's ONE Big Thing. |
| End of month | `/monthly` | Checks quarterly milestones in cold numbers. Flags any outcome slipping two months in a row. |
| Ad hoc | `/goal-validator` | Pressure-tests a goal against the 3-year vision. Catches bad bets like "learn a deprecated programming language" that won't move income or consulting. |

### 2. Idea Validator — *don't build without evidence*

Two skills, two phases of the same workflow.

| Skill | Tone | When |
|-------|------|------|
| `/business-idea` | **Capture** (coach) | Whenever a new business / product / project idea worth recording surfaces. 5 questions — what, who, problem, solution, revenue model. Under 5 minutes. Goal: the idea lands as a complete note in `Ideas/raw/`, not a one-liner you forget. |
| `/idea-validator` | **Pressure test** (harsh investor) | When you're ready to decide whether the captured idea is worth your time. 10 questions, scored across 5 dimensions, verdict (`validate more` / `build` / `kill`), and dated next actions. |

Every idea lives somewhere in the lifecycle:

```
raw → validating → validated → building
                ↘ killed (never deleted — they're the learning corpus)
```

Hard rule: `/idea-validator` can promote to `validated/` at best. Only you move to `building/`, after collecting real evidence.

Also: `/idea-status` is a read-only dashboard showing every idea by status, stalled ones, and recent decisions.

### 3. Knowledge Base — *don't let insights evaporate*

Two skills for capture, one for retrieval. Everything lives in `Knowledge/{category}/YYYY-MM-DD-{slug}.md` with category-aware structure ready for future vector search.

| Skill | When | What it does |
|-------|------|--------------|
| `/knowledge-quick` | When you have a piece of content and want it captured *fast*. | AI suggests one of the 9 categories (you confirm in one question), extracts a title + slug, structures the note in chunking-friendly paragraphs so the future semantic search works well. |
| `/knowledge-save` | When you want to write a knowledge note *yourself*, guided question by question. | Manual category pick, full template, every section prompted. Higher control, slower. |
| `/knowledge-search` | When you need to find something. | Keyword + category. Also greps open ideas so a related concept surfaces the idea you've been working on. |

**The 9 fixed categories** (no exceptions, no new ones — the friction is the point):

`marketing` · `validation` · `ai-tools` · `coding` · `design` · `business` · `mindset` · `personal-branding` · `ai-image-video`

Every note has a mandatory **"How I can apply this"** section. Neither capture skill will save a note with it empty.

**Phase 2 (deferred until 50+ knowledge notes):** semantic search via Supabase pgvector. Today's chunking-friendly structure is what makes that work cleanly later.

### 4. Dashboard — *one page, everything*

The Notion-style home page, except interactive. `Dashboard.md` at vault root pulls together:

| Section | What it shows | Source |
|---------|---------------|--------|
| 🎯 **Today** | ONE Big Thing + today's task list (**live embed**) | `Tasks.md` |
| 📍 **This Week** | Building / branding hours rolled up, weekly ONE Big Thing | Daily notes + `Goals/3. Weekly Review.md` |
| 🚀 **Active Projects** | One-line status + next action per project (**live embed**) | `Projects.md#Active` (regenerated from `Projects/{name}/CLAUDE.md` Project Headers) |
| 💡 **Idea Pipeline** | Counts per status, stalled count, health signal 🟢/🟡/🔴 | `Ideas/{status}/` |
| 📚 **Knowledge — Recent** | Last 7 days, grouped by category | `Knowledge/{category}/` |
| 🎯 **Goals — At a Glance** | Year metric %, quarterly milestones on pace, goals needing re-validation | `Goals/1.md`, `Goals/2.md` |
| 🧠 **Where to go next** | Time-aware suggested command | computed from time of day + state |

| Skill | What it does |
|-------|--------------|
| `/dashboard` | Regenerates `Dashboard.md` with live data. Prints a summary to chat. |
| `/dashboard show` | Read-only. Prints the current file. |
| `/dashboard projects` | Focused view — full detail on every active project. |

**Open `Dashboard.md` in Obsidian and pin it as a tab.** It's your home page. The Today section updates live via Obsidian embeds; the rest refreshes when you run `/dashboard`.

To get the richest project rendering, add a small **Project Header** block at the top of each `Projects/{name}/CLAUDE.md`:

```markdown
## Project Header
- **Status:** active                  (active | paused | done)
- **One-line summary:** Build the landing page for the onboarding flow.
- **Next action:** Wire signup form to mailing list.
- **Linked goal:** [[1. Yearly Goals#Products MRR]]
- **Started:** YYYY-MM-DD
- **Target completion:** YYYY-MM-DD
```

Optional — projects without it just show their folder name on the dashboard.

---

## Quick Start

### Prerequisites

- [Obsidian](https://obsidian.md/) installed
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed
- Git (recommended — auto-commit hook runs on every file write)

### Setup

```bash
git clone https://github.com/davemac93/vision-executor.git ~/vision-executor
cd ~/vision-executor
chmod +x scripts/setup.sh && ./scripts/setup.sh
```

Then in Obsidian: **Open folder as vault** → select `~/vision-executor`. Start Claude Code in the same folder:

```bash
cd ~/vision-executor
claude
```

On first run, run `/onboard` to load full context.

### Personalize (the required step — two files)

Two templates, two scopes. Copy each, drop the `.template`, fill in. Both are gitignored.

```bash
cp USER.md.template USER.md                    # who you are
cp CLAUDE.local.md.template CLAUDE.local.md    # vault state
```

| File | What it holds | Why it matters |
|------|---------------|----------------|
| **`USER.md`** | Background, expertise levels (1–10 per area), communication preferences, language quirks, what annoys you, how to push back on your blind spots. | Claude reads this **on every session, before responding**. Without it, you get generic explanations — a backend engineer and a marketer would hear the same thing, and both would find it wrong. |
| **`CLAUDE.local.md`** | Your 3-year vision, current starting point (followers, income, hours/day), daily commitments (e.g. 1h building + 1h branding), quarterly targets, coaching style. | `/daily`, `/weekly`, `/monthly`, `/goal-validator` all read this to anchor reviews against real numbers. |

Without either, the system still runs — but `/daily` will tell you to set up the missing file first. By design.

The split matters: **identity changes slowly** (USER.md is mostly stable), **state changes monthly** (CLAUDE.local.md is updated each `/monthly`). Keeping them separate means you re-read the right one when something feels off.

### Already have a vault?

Run `/adopt` from your existing Obsidian vault root. It scans your structure and scaffolds the system into the folders you already have.

---

## All Skills — by Layer

Every slash command grouped by which layer it belongs to. Empty Layer cells mean the row continues the layer above.

| Layer | Skill | What it does | Writes to |
|-------|-------|--------------|-----------|
| **1. Vision** *(Goal Tracker)* | `/daily` | Morning + evening daily ritual. Surfaces cascade. Chains `/todo morning` and `/todo plan`. | `Daily Notes/YYYY-MM-DD.md` |
|  | `/weekly` | Sunday review. Reads past 7 daily notes, rolls up hours, sets next week's ONE Big Thing. | `Goals/3. Weekly Review.md` |
|  | `/monthly` | End-of-month review. Quarterly milestone check, plans next month. | `Goals/2. Monthly Goals.md` |
|  | `/goal-validator` | Pressure-test a goal against the 3-year vision. 5-dim score → verdict (keep / refine / drop). | `Goals/1. Yearly Goals.md` (in-place validator block) |
| **2. Ideas** *(Idea Validator)* | `/business-idea` | **Capture** — 5-question coach interview → full idea note. | `Ideas/raw/YYYY-MM-DD-{slug}.md` |
|  | `/idea-validator` | **Pressure test** — 10-question investor interrogation → score → verdict → next actions. | `Ideas/{status}/YYYY-MM-DD-{slug}.md` (in-place sessions) |
|  | `/idea-status` | Read-only pipeline dashboard. Stalled ideas, health signals 🟢/🟡/🔴. | nothing (read-only) |
| **3. Knowledge** *(Knowledge Base)* | `/knowledge-quick` | **Fast capture** — AI suggests category, structures for chunking. ~60 sec. | `Knowledge/{category}/YYYY-MM-DD-{slug}.md` |
|  | `/knowledge-save` | **Guided capture** — you pick category, fill template by section. ~5 min. | `Knowledge/{category}/YYYY-MM-DD-{slug}.md` |
|  | `/knowledge-search` | Keyword + category search. Also greps open ideas. | nothing (read-only) |
| **4. Dashboard** | `/dashboard` | Regenerates the live operational view + the projects index. Modes: `refresh` (default) / `show` / `projects`. | `Dashboard.md` + `Projects.md` |
| **Tasks** *(personal-assistant layer)* | `/todo` | Task manager. Modes: `show` / `add <text> [--today\|--tomorrow\|--big]` / `done` / `plan` / `morning`. | `Tasks.md` |
| **Utility** | `/review` | Smart router — auto-detects daily / weekly / monthly. | (delegates) |
|  | `/push` | Commit and push vault changes to Git. | git |
|  | `/onboard` | First-run setup + session-start context load. | various |
|  | `/adopt` | Scaffold the system onto an existing vault. | vault scaffold |
|  | `/upgrade` | Update to latest version, preserving content. | `.claude/` |

Skills are markdown files in `.claude/skills/<command>/SKILL.md`. Add a new skill by creating that folder.

---

## How The Four Layers Connect

It's not four separate apps — it's one system where the layers feed each other, with the Dashboard projecting the whole state into one view.

- An idea you captured via `/business-idea` shows up in `/daily` morning as soon as `/idea-validator` moves it to `validating/`, **and** in the Dashboard's Idea Pipeline section.
- A knowledge note you saved via `/knowledge-quick` auto-links to any open `validating/` idea it relates to, **and** appears in the Dashboard's Knowledge — Recent section.
- A goal dropped by `/goal-validator` causes `/daily evening` and `/weekly` to flag downstream tasks that were tied to it (so they don't keep eating time), **and** drops out of the Dashboard's Goals — At a Glance count.
- `/weekly` reads all of the above and produces one rolled-up Sunday review. **Run `/dashboard` first** so the numbers feed Phase 1 collect.

This is the "second brain" part: each capture goes in the right place, and the right thing surfaces when you need it. The Dashboard is where you *look* to know where you are.

---

## Behavioral Rules (the non-negotiables)

These aren't options — they're why the system works. Full list in `CLAUDE.md`.

1. **Push back on vague answers.** "I think people would want this" is not evidence.
2. **Building is not the bottleneck — selling is.** `/idea-validator` reminds you every session.
3. **No competitors often means no market.** Don't read an empty landscape as opportunity.
4. **Pain alone is not market.** If an idea comes only from your own pain, validation needs ≥2 external sources first.
5. **The 9 Knowledge categories are fixed.** No new ones. The friction is the point.
6. **"How I can apply this" is mandatory.** A knowledge note without one doesn't save.
7. **English only** (system requirement + language practice).
8. **Daily under 5 minutes.** Abandonment is the biggest risk; optimize for friction over feature richness.
9. **Kill-ripple: flag, don't auto-touch.** When `/goal-validator` drops a goal or `/idea-validator` kills an idea, downstream tasks stay put. `/daily evening` and `/weekly` *surface* the orphans under a dedicated heading — you decide what to do.

---

## Architecture (the 4-layer view)

Same four features, viewed by their role:

| Layer | Role | Holds | Skill(s) | What it rejects / does |
|-------|------|-------|----------|------------------------|
| 1. **Vision** | content | Goals: 3-year → yearly → quarterly → weekly | `/goal-validator` | Rejects: goals that don't trace to a named 3-year outcome row. |
| 2. **Ideas** | content | Things you might build, in lifecycle folders | `/business-idea` + `/idea-validator` | Rejects: ideas with no evidence, no customer, no willingness-to-pay. Never auto-promotes to building. |
| 3. **Knowledge** | content | Captured insight, in 9 fixed categories | `/knowledge-quick` / `/knowledge-save` | Rejects: notes with empty "How I can apply this." |
| 4. **Dashboard** | **view** | A projection of layers 1–3 + Tasks | `/dashboard` | **Produces nothing new.** Reads everything, writes `Dashboard.md`. The page where you see what's happening. |

---

## AI Agents

Four specialized agents with cross-session memory:

| Agent | What it does |
|-------|--------------|
| `goal-aligner` | Audits daily activity against stated goals. Flags misalignment patterns over time. |
| `weekly-reviewer` | Facilitates the 3-phase weekly review (collect → reflect → plan). |
| `note-organizer` | Fixes broken wiki-links, consolidates duplicates, maintains vault hygiene. |
| `inbox-processor` | GTD-style inbox processing — categorize, clarify, organize. |

```bash
claude "Use the goal-aligner agent to analyze my last 2 weeks"
```

## Productivity Coach (output style)

```bash
/output-style coach
```

Transforms Claude into an accountability partner that challenges assumptions, points out goal-action misalignment, and holds you to commitments. Pairs naturally with `/daily` and `/weekly`.

---

## Structure

```
vision-executor/                # your vault root
├── CLAUDE.md                   # system context + behavioral rules (committed)
├── USER.md                     # who you are — read by Claude every session (gitignored)
├── CLAUDE.local.md             # vault state — your vision, commitments, targets (gitignored)
├── ROADMAP.md                  # implementation plan + issue index
├── .claude/
│   ├── skills/                 # all slash commands (see table above)
│   ├── agents/                 # 4 specialized agents with cross-session memory
│   ├── hooks/                  # auto-commit, session-init, skill-discovery
│   ├── rules/                  # markdown standards, productivity workflow, task tracking, chunking
│   ├── output-styles/          # Productivity Coach
│   └── settings.json
├── Dashboard.md                # Layer 4 — live operational view, regenerated by /dashboard
├── Tasks.md                    # single source of truth for tasks (Today/Tomorrow/Backlog/Done)
├── Projects.md                 # single-source projects index (Active/Paused/Done) — regenerated by /dashboard
├── Goals/                      # the cascade (3-year → weekly)
├── Daily Notes/                # YYYY-MM-DD.md (reflection + captures, not tasks)
├── Ideas/                      # raw → validating → validated → building / killed
├── Knowledge/                  # 9 fixed categories
├── Templates/                  # Daily, Weekly, Monthly, Idea, Knowledge Note
├── Projects/                   # active projects with their own CLAUDE.md
└── Archives/
```

---

## Roadmap

See [ROADMAP.md](ROADMAP.md). Current state:

- ✅ **Goal Tracker** — `/daily`, `/weekly`, `/monthly`, `/goal-validator`
- ✅ **Idea Validator** — `/business-idea`, `/idea-validator`, `/idea-status`
- ✅ **Knowledge Base** — `/knowledge-save`, `/knowledge-quick`, `/knowledge-search`
- ✅ **Task layer** — `/todo` (show / add / done / plan / morning), `Tasks.md` single source of truth
- ✅ **Dashboard (Layer 4)** — `/dashboard`, `Dashboard.md` live operational view
- ⏳ **Phase 2** (#18) — semantic search via Supabase pgvector, triggered at 50+ knowledge notes

> The reel audio summarizer (originally #17 / Phase 2) has been extracted to a separate project.

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Good first issues are labeled on the [issues page](https://github.com/davemac93/vision-executor/issues).

This system is opinionated. PRs that add features must align with the 9 behavioral rules above. PRs that soften the friction (e.g. making "How I can apply this" optional, allowing new Knowledge categories, auto-promoting validated ideas to building) will be declined — that friction is the system.

---

## Heritage

vision-executor began as a fork of [obsidian-claude-pkm](https://github.com/ballred/obsidian-claude-pkm) (MIT). The cascade structure, skill format, and several hooks come from there. The Idea Validator, Knowledge Base (9-category model), and the behavioral-rules-first design are added on top to address three specific problems the upstream doesn't target.

---

## License

MIT — fork it, personalize via `CLAUDE.local.md`, ship.
