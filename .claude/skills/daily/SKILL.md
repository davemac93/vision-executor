---
name: daily
description: Vision Executor Module 1 — create today's daily note, surface the weekly ONE Big Thing, track building/branding hour commitments, run evening reflection, flag misalignment with the 3-year vision. Use for daily check-ins or when asked to create today's note.
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate, TaskList, TaskGet
user-invocable: true
---

# /daily — Vision Tracker, daily check-in

The daily ritual must take **under 5 minutes**. That's the design constraint. The biggest risk to the whole system is the daily habit being abandoned in the first 2 weeks.

## Two modes

| Invocation | Mode | When |
|------------|------|------|
| `/daily` or `/daily morning` | morning | first session of the day |
| `/daily evening` | evening | end of day, before `/push` |

If unsure, check whether today's note already has the **Evening Reflection** section filled. Empty = morning is still needed. Filled = run evening.

---

## Morning — what `/daily morning` does

### Step 1 — Create or open today's note

- Path: `Daily Notes/YYYY-MM-DD.md`
- If missing: create from `Templates/Daily Template.md`. Replace `{{date}}`, `{{date-1:YYYY-MM-DD}}`, `{{date+1:YYYY-MM-DD}}`.
- If exists: read and continue.

### Step 2 — Surface cascade context

Pull the live anchors and write them into **Today's Context**:

1. **Week's ONE Big Thing** — read latest `Goals/3. Weekly Review.md` section "The ONE Big Thing (this week)".
2. **Month's ONE Big Thing** — read `Goals/2. Monthly Goals.md` section "This Month's ONE Big Thing".
3. **Open validating actions** — scan `Ideas/validating/*.md` frontmatter + "Next Actions" sections for any due in the next 7 days.

If the Week's ONE Big Thing is empty, **stop and tell the owner**: "No weekly ONE Big Thing set. Run `/weekly` first — daily without weekly is exactly the vision-drift this system exists to prevent."

### Step 3 — Hoist tomorrow's plan via `/todo morning`

**Tasks now live in `Tasks.md` (not in this daily note).** Chain into `/todo morning`:

1. It reads `Tasks.md` → **Tomorrow** section + **ONE Big Thing — Tomorrow** (filled last night by `/todo plan`).
2. Hoists everything into **Today** + **ONE Big Thing — Today**.
3. Asks the owner to confirm + adjust (drop/add/keep).

If `Tasks.md → Tomorrow` is empty (owner skipped `/todo plan` last night), `/todo morning` will prompt for a quick planning pass. Either way, **Today** ends with a confirmed task list before this skill proceeds.

### Step 4 — Confirm today's ONE Big Thing

`/todo morning` should have set this already from last night's planning. If not, ask:
> "What's the ONE thing today that moves [Week's ONE Big Thing] forward?"

Write the answer to **Tasks.md → ONE Big Thing — Today** (via `/todo add <text> --big`). Also mirror into the daily note's "Today's ONE Big Thing" section with the **Why it connects** follow-up. If the answer can't trace up to the weekly ONE Big Thing, push back — that's the misalignment this skill exists to catch.

### Step 5 — Time blocks (lightweight)

Three slots: morning / mid-day / evening. Owner fills in one line each. Don't over-plan — friction kills the habit.

---

## Evening — what `/daily evening` does

### Step 1 — Mark tasks done via `/todo done`

Chain into `/todo done`. It shows a numbered list of pending tasks across Today / Tomorrow / Backlog; owner picks which to mark `[x]`. Done tasks move to `Tasks.md → Done` with today's date for `/weekly` to count.

Don't write task updates into the daily note — `Tasks.md` is the single source of truth.

### Step 2 — Roll up commitments

Ask in this order, write to **Evening Reflection**:

1. "Building hours actually spent?" → write `__ / target`
2. "Personal branding hours actually spent?" → write `__ / target`
3. "Knowledge notes saved today?" → also count files in `Knowledge/**/{today}-*.md` and present both numbers
4. "One code thing you learned today?" — one line, required

### Step 3 — Knowledge habit nudge (issue #14)

If knowledge notes saved today < daily target from `CLAUDE.local.md`:
> "You're at __/__ notes today. Any reels/articles still un-captured? Want to chain into `/knowledge-save`?"

### Step 4 — Flag misalignment

Scan today's completed tasks. For each, check whether it traces up to:
- a task in the current `Goals/3. Weekly Review.md`, OR
- an open idea in `Ideas/validating/`, OR
- an active project in `Projects/*/CLAUDE.md`

Tasks that don't trace → list them under **Misalignment** with no commentary. They are evidence for Sunday's `/weekly`.

### Step 4b — Kill-ripple flag (vault `CLAUDE.md` rule #11)

Also scan today's tasks for references to killed goals/ideas:

1. **Killed goals**: read `Goals/1. Yearly Goals.md` → `## Dropped` section. Collect each dropped goal's heading text.
2. **Killed ideas**: list files in `Ideas/killed/`. Collect each idea filename + title.
3. For each task in today's daily note (incl. those marked `[x]`), check if its line contains a wiki-link or text match to a dropped goal heading or a killed idea filename.
4. Surface matches under a separate section, **Tasks tied to killed goals/ideas**, in the daily note:

   ```markdown
   ### Tasks tied to killed goals/ideas
   - [x] Refactor X — links to killed idea `Ideas/killed/2026-04-12-{slug}.md`
   - [ ] Read chapter 4 — links to dropped goal "Learn COBOL"
   ```

5. **Do not modify the task lines themselves.** Flag-only. The owner decides what to do at the next `/weekly`.

### Step 5 — Plan tomorrow via `/todo plan`

Chain into `/todo plan`. It runs the full evening planning ritual (~3 min):
- Surfaces tomorrow's anchors (week's ONE Big Thing, open validating actions, today's leftover tasks).
- Asks which of today's open tasks to carry into Tomorrow.
- Asks for any *new* tomorrow tasks (one per line, inline-add internally).
- Asks for tomorrow's ONE Big Thing.

Writes everything to `Tasks.md → Tomorrow` + `Tasks.md → ONE Big Thing — Tomorrow` so tomorrow's `/daily morning` (which chains `/todo morning`) has zero friction.

In today's daily note's **Tomorrow's plan** section, check the box: `- [x] Ran /todo plan`.

### Step 6 — Hand off to `/push`

Don't auto-push (the owner may want to review). Just suggest: "Run `/push` to commit today's note + Tasks.md."

---

## Behavioral rules (from vault CLAUDE.md)

1. **Push back on drift.** A task that doesn't trace back to the cascade gets flagged in `Misalignment`, not papered over.
2. **Don't soften the numbers.** If building hours = 0, write 0. Streaks form from honest tracking, not graceful framing.
3. **No new categories, no scope creep.** This skill writes one file: today's daily note. Knowledge notes go through `/knowledge-save`, ideas through `/idea-validator`.
4. **Under 5 minutes, always.** If a step is making the morning longer than 5 min, the step is the bug.

---

## Session tasks (progress visibility)

Morning has 5 steps; create session tasks at the start so the spinner shows progress:

```
TaskCreate: subject "Create today's note", activeForm "Creating today's note..."
TaskCreate: subject "Surface cascade context", activeForm "Reading weekly/monthly..."
TaskCreate: subject "Pull yesterday's incomplete tasks", activeForm "Pulling carryover..."
TaskCreate: subject "Set today's ONE Big Thing", activeForm "Asking for today's focus..."
TaskCreate: subject "Set time blocks", activeForm "Setting time blocks..."
```

Mark each `in_progress` when starting, `completed` when done. Same pattern for evening's 6 steps.

---

## Integration

- `/weekly` reads every daily note from the past 7 days — that's why every section here matters.
- `/monthly` rolls up the weekly reviews that read these dailies.
- `/knowledge-save` is the partner skill for the daily knowledge habit nudge (#14).
- `/idea-validator` is what should be running whenever a "new idea" line appears in **Captures → Ideas**.
- `/push` for end-of-day commit.

---

*Module 1 of vision-executor. See vault `CLAUDE.md` for the full system context.*
