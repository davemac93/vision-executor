---
name: dashboard
description: Vision Executor Layer 4 — the operational view. Regenerates Dashboard.md at vault root with live data from Tasks.md, Projects/*/CLAUDE.md, Ideas/, Knowledge/, and Goals/. The single page where you see everything at a glance — today's tasks, active projects, idea pipeline, recent knowledge, goal progress, and the suggested next command. Run at session start, after major edits, or whenever you need situational awareness.
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate
user-invocable: true
---

# /dashboard — Layer 4

The Notion-killer feature. One page that surfaces what's happening across all four layers.

**This skill produces no new content.** Layers 1–3 (Vision / Ideas / Knowledge) plus Tasks already hold the data. This skill projects it into `Dashboard.md` so the owner can see everything without opening five different files.

---

## Modes

| Invocation | Mode | What |
|------------|------|------|
| `/dashboard` *(or `/dashboard refresh`)* | **refresh** | Regenerates `Dashboard.md` from live data. Prints a short summary to chat. |
| `/dashboard show` | **show** | Read-only. Prints the current contents of `Dashboard.md` to chat without regenerating. |
| `/dashboard projects` | **projects** | Focused view: prints only the Active Projects section in full detail (more than what fits in Dashboard.md). |

Default is refresh — the dashboard is only useful when fresh.

---

## What gets written to each section

### 🎯 Today (read-only embeds, no regeneration needed)

```markdown
![[Tasks#ONE Big Thing — Today]]
![[Tasks#Today]]
```

These are Obsidian embeds — they update live when `Tasks.md` changes. The skill only touches them if the embed syntax got broken.

The Projects section uses the same pattern: `![[Projects#Active]]` (see below).

### 📍 This Week (computed)

For each line, the skill reads:
- **Week's ONE Big Thing** → `Goals/3. Weekly Review.md` → section "The ONE Big Thing (this week)" → write text inline.
- **Building hours** today + week-so-far → read every `Daily Notes/{date}.md` in this week, sum the "Building hours actually spent" lines. Targets come from `CLAUDE.local.md`.
- **Personal branding hours** → same pattern.
- **Knowledge notes saved** today + week → count files matching `Knowledge/**/{date}-*.md`.
- **Idea-validator sessions** this week → grep `Validator Sessions` heading appearance dates across `Ideas/**/*.md`.

### 🚀 Active Projects (writes `Projects.md`, embedded live in `Dashboard.md`)

Projects are handled the **same way Tasks are**:

- **`Projects.md`** at vault root is the single-source index. 3 sections: `## Active`, `## Paused`, `## Done`.
- **`Dashboard.md`** embeds the Active section live: `![[Projects#Active]]` — no regeneration needed when an embed is used, Obsidian updates it automatically when `Projects.md` changes.
- **`/dashboard` regenerates `Projects.md`** itself from each `Projects/{name}/CLAUDE.md` Project Header block.

#### Regeneration flow

For each folder under `Projects/`:

1. Read `Projects/{name}/CLAUDE.md`.
2. Look for a **Project Header** block at the top (see spec below). If found, render it as one line in the correct section of `Projects.md`:
   ```
   - [[Projects/{name}/CLAUDE.md|{name}]] — {one-line summary}
       → Next: {next-action}  · Goal: [[1. Yearly Goals#{outcome row}]]  · Since: {started}
   ```
3. Place the row into `## Active`, `## Paused`, or `## Done` based on the header's `Status:` field.
4. If no Project Header found, append to a separate sub-list at the bottom of `## Active`:
   ```
   - [[Projects/{name}/CLAUDE.md|{name}]] *(no Project Header — add one for richer rendering)*
   ```
5. **Preserve historical Done entries** — never remove rows from `## Done`. Append new completions, leave existing.
6. Write the full file. Update frontmatter `last_refreshed:`.

`/dashboard projects` mode (focused view): print the full contents of `Projects.md` plus, for each Active project, also print the H1 + first non-empty paragraph from the project's CLAUDE.md.

#### Project Header convention

Recommend each `Projects/{name}/CLAUDE.md` start with this block (right after the H1 title). The dashboard parses it.

```markdown
## Project Header
- **Status:** active   *(active | paused | done)*
- **One-line summary:** Build the public landing page for the vision-executor onboarding flow.
- **Next action:** Wire the email-signup form to the existing mailing-list backend.
- **Linked goal:** [[1. Yearly Goals#Products MRR]]
- **Started:** 2026-05-10
- **Target completion:** 2026-06-30
```

When `/dashboard refresh` runs and a project is missing this block, it leaves a one-line nudge in the dashboard so the owner knows to add it. **Never auto-create the header** — that's owner content.

### 💡 Idea Pipeline (computed)

- For each `Ideas/{status}/` folder: count files (excluding `README.md` and `.gitkeep`).
- **Stalled** = files where `today - frontmatter.last_updated > 14` in `Ideas/{raw,validating,validated,building}/`.
- **Recent decisions** = scan **Decision Log** tables across active idea files for entries with date in last 7 days; count promotions + kills.
- **Health signal**: 🟢 if `validating` ≤ 3, 🟡 if 4–6, 🔴 if ≥7. Same as `/idea-status`.

### 📚 Knowledge — Recent (computed)

- List notes from the last 7 days in `Knowledge/**/*.md` (by file date or frontmatter `date:`).
- Group by category. Show top 5 per category. If more, append `… +N more`.
- For each note, show: `[[YYYY-MM-DD-slug]]` — title (from H1) — *application line* (first non-empty line under "How I can apply this").

### 🎯 Goals — At a Glance (computed)

- **Year metric**: read `Goals/1. Yearly Goals.md` → "The ONE Number for the Year" → metric, target, current. Compute `%`.
- **Current quarter**: derive from today's date (Q1=Jan-Mar, Q2=Apr-Jun, Q3=Jul-Sep, Q4=Oct-Dec).
- **Quarterly milestones on pace**: read `Goals/2. Monthly Goals.md` → "Quarterly Milestone Check" table → count ✅ / ⚠️ / ❌.
- **Goals needing re-validation**: read `Goals/1. Yearly Goals.md` → "Goal Validation" section → count goals where `last_validated` is null or > 90 days ago.

### 🧠 Where to go next (computed, time-aware)

Decision tree based on current time + state:

- If **before 11:00 local** AND today's daily note doesn't exist → `→ Run /daily morning`.
- If **after 18:00 local** AND today's daily note exists but Evening Reflection is empty → `→ Run /daily evening`.
- If **Sunday** AND this week's `Goals/3. Weekly Review.md` hasn't been updated since last Saturday → `→ Run /weekly`.
- If **last day of month** AND this month's `Goals/2. Monthly Goals.md` "End-of-Month Review" is empty → `→ Run /monthly`.
- If **idea-pipeline `validating` ≥ 7** → `→ /idea-status, then /idea-validator on the oldest one (pipeline overload)`.
- If **knowledge daily target not hit by 20:00** → `→ /knowledge-quick`.
- Always show as fallback: the static list of common commands.

Pick the top 1–3 most relevant for the current moment. Don't show all 7+.

---

## Confirm output

After regeneration, print to chat:

```
Dashboard refreshed → Dashboard.md
  Today: 3 tasks pending, 1 ONE Big Thing
  Week:  building 4/7h, branding 2/5h, knowledge 3/5
  Projects active: 2 (1 missing Project Header)
  Ideas: 1 raw · 3 validating · 1 validated · 0 building (🟢)
  Knowledge this week: 4 notes (top: marketing)
  Goals: year metric 12% · Q2 milestones 4/6 on pace · 1 re-validation due
  Next: → run /daily evening
```

---

## Behavioral rules

1. **No new content.** This skill never creates ideas, tasks, knowledge, or goals. It only projects existing data. If a section is empty, it stays empty (with a hint at what skill to run).
2. **Always show "what to do next."** A dashboard without a recommended next action is just a wall of stats.
3. **Embeds for live data, computed for derived.** Tasks use Obsidian embeds (live). Counts, percentages, and recent lists are computed at refresh time.
4. **Project Header convention is optional but rewarded.** Projects without it show a hint, not a warning — adding it is the owner's choice.
5. **Under 10 seconds for refresh, under 1 second for show.** Speed matters; this is meant to be run often.
6. **Read-only on most underlying files.** Never modify `Tasks.md`, `Goals/*`, `Ideas/*`, `Knowledge/*`, or `Projects/*/CLAUDE.md`. The skill **does** write two index files: `Dashboard.md` (the view) and `Projects.md` (the projects index, regenerated from project headers).

---

## Session tasks

```
TaskCreate: subject "Read Tasks.md",         activeForm "Reading tasks..."
TaskCreate: subject "Aggregate week data",   activeForm "Aggregating week..."
TaskCreate: subject "Scan Projects/",        activeForm "Scanning projects..."
TaskCreate: subject "Count Ideas pipeline",  activeForm "Counting pipeline..."
TaskCreate: subject "List recent Knowledge", activeForm "Listing recent knowledge..."
TaskCreate: subject "Read Goals state",      activeForm "Reading goals..."
TaskCreate: subject "Compute next command",  activeForm "Computing next action..."
TaskCreate: subject "Write Dashboard.md",    activeForm "Writing dashboard..."
TaskCreate: subject "Print summary",         activeForm "Printing summary..."
```

---

## Integration

- **`Dashboard.md`** at vault root — the output file. Open it in Obsidian for the always-visible view.
- **`Tasks.md`** — read via Obsidian embed for the Today section.
- **`Projects.md`** at vault root — the projects index file. Regenerated by this skill from project headers. Embedded live into `Dashboard.md`.
- **`Projects/*/CLAUDE.md`** — read for the Project Header block. The block is the structured input the skill parses.
- **`Ideas/{raw,validating,validated,building,killed}/`** — counted for pipeline.
- **`Knowledge/**/*.md`** — scanned for recent activity.
- **`Goals/1. Yearly Goals.md`**, **`Goals/2. Monthly Goals.md`**, **`Goals/3. Weekly Review.md`** — read for goal state.
- **`/daily morning`** — recommended to chain `/dashboard` at the end so the morning ritual leaves the owner looking at a refreshed dashboard.
- **`/weekly`** — refresh the dashboard before starting; numbers feed Phase 1 collect.

---

*Layer 4 of vision-executor. The view layer that makes the system feel like an assistant, not a journal.*
