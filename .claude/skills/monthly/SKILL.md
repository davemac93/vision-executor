---
name: monthly
description: Vision Executor Module 1 — end-of-month review. Rolls up the month's weekly reviews, checks quarterly milestones in Goals/1. Yearly Goals.md, and sets next month's ONE Big Thing. Run on the last day of the month or first day of the next.
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate, TaskList, TaskGet
model: sonnet
user-invocable: true
---

# /monthly — Vision Tracker, monthly review

30 minutes, end of month. The point is **quarterly milestone honesty**: did the month move the quarter forward, or didn't it? Set next month's ONE Big Thing from that signal, not from impressions.

## Three phases

| Phase | Time | What |
|-------|------|------|
| 1. Collect | ~10 min | Read every weekly review from the month. Aggregate. Scan projects. |
| 2. Reflect | ~10 min | Quarterly milestone check + slipping-outcome diagnosis. |
| 3. Plan    | ~10 min | Next month's ONE Big Thing + 4 weekly slots + "not this month". |

---

## Step-by-step

### Phase 1 — Collect (must complete before phase 2)

1. **Open or create** `Goals/2. Monthly Goals.md` for the month being reviewed (frontmatter `month: YYYY-MM`).
2. **Find the weekly reviews** from the month: typically 4 `Goals/3. Weekly Review.md` snapshots (or archived copies). Read each.
3. **Aggregate from each weekly**:
   - Building hours actually spent → sum
   - Personal branding hours → sum
   - Knowledge notes saved → sum + top category
   - Idea-validator sessions → sum
   - Follower delta → sum
   - Idea pipeline: count net moves into `validating/`, `validated/`, `killed/`
4. **Project scan**: read each `Projects/*/CLAUDE.md`. Note what shipped, what slipped.
5. **Daily-note completeness**: count missing dailies in the month. If >3, flag as a habit risk.

Write the totals into the **Daily Commitments (running totals)** and **Quarterly Milestone Check** sections.

### Phase 2 — Reflect (blocked by phase 1)

1. **Read [[1. Yearly Goals]] → "Quarterly Milestones" table**. Identify the current quarter (`YYYY-QN`) and the targeted milestone for each outcome row.
2. **Update "Quarterly Milestone Check"** in monthly. For each row, write `Now` and mark `On pace?` ✅ / ⚠️ / ❌. Use the aggregated numbers from phase 1 — don't ask.
3. **Slipping-outcome rule**: any outcome marked ❌ for two consecutive months → escalate to a 3-year vision review at the next quarter boundary. Surface this explicitly: "*Brand growth has slipped two months in a row → schedule vision review at quarter end.*"
4. **What shipped / what slipped**: pull from project scans + this month's ONE Big Thing. Be explicit about the *why* on each slip — without a why, the same slip will repeat.
5. **What I learned**: 1–3 bullets, evergreen. Not "I should work more" — patterns or principles.

### Phase 3 — Plan (blocked by phase 2)

1. **Read [[1. Yearly Goals]]** again. Pull the quarterly milestone for the *current quarter*. That defines what next month must move.
2. **Set the next month's ONE Big Thing**: one sentence, specific enough to demo. Write into the *next* `2. Monthly Goals.md` (create if not exists).
3. **Set the 4 weekly slots**: dates for each week. Leave the weekly ONE Big Things blank — each week's Sunday `/weekly` fills its own.
4. **Targets for next month**: building hours, branding hours, knowledge notes, idea-validator sessions. Pull defaults from `CLAUDE.local.md`; let owner override.
5. **Not this month**: at least one explicit decline. Push back if none offered.

---

## Behavioral rules

1. **Quarterly milestones are the truth, not monthly impressions.** A "great month" that didn't move a single quarterly row is not a great month.
2. **Don't silently soften ❌.** Two ❌ in a row → vision review.
3. **One ONE Big Thing per month.** Not two. If two compete, ask which one drags the other.
4. **Project slips need a why.** Without a why, the slip repeats.
5. **Carry forward only what's still load-bearing.** Don't bulk-copy last month's incomplete items — re-decide each one.

---

## Session tasks

```
TaskCreate: subject "Phase 1: Collect", activeForm "Reading weekly reviews + scanning projects..."
TaskCreate: subject "Phase 2: Reflect", activeForm "Checking quarterly milestones..."
TaskCreate: subject "Phase 3: Plan",    activeForm "Setting next month's ONE Big Thing..."
TaskCreate: subject "Write next month's note", activeForm "Writing next 2. Monthly Goals.md..."

TaskUpdate: Phase 2,  addBlockedBy: [Phase 1 id]
TaskUpdate: Phase 3,  addBlockedBy: [Phase 2 id]
TaskUpdate: Write,    addBlockedBy: [Phase 3 id]
```

---

## Data sources

- `Goals/0. Three Year Goals.md` — vision context
- `Goals/1. Yearly Goals.md` — quarterly milestones (source of truth for phase 2)
- `Goals/2. Monthly Goals.md` — current month (read) + next month (write)
- `Goals/3. Weekly Review.md` — all weekly reviews from the month
- `Daily Notes/*.md` — completeness check
- `Projects/*/CLAUDE.md` — project status
- `Ideas/{status}/` — pipeline counts
- `Knowledge/**/*.md` — total notes count and top category

---

## Integration

- `/weekly` — feeds this skill. If a weekly is missing, that's a data point.
- `/daily` — surfaces next month's ONE Big Thing via the morning cascade.
- `/idea-status` — useful before phase 2 for pipeline snapshot.
- `/push` — commit when done.

---

*Module 1 of vision-executor. See vault `CLAUDE.md` for the full system context.*
