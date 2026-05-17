---
name: weekly
description: Vision Executor Module 1 — Sunday weekly review. Reads the past 7 daily notes, rolls up building/branding hour commitments, counts knowledge notes and idea-pipeline movement, surfaces brand growth, and sets next week's ONE Big Thing. Run on Sunday (or whenever doing weekly planning).
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate, TaskList, TaskGet
user-invocable: true
---

# /weekly — Vision Tracker, weekly review

30 minutes, Sunday. The point is **evidence-based planning**: open the review only after the data is in. Impressions are not allowed.

## Three phases

| Phase | Time | What |
|-------|------|------|
| 1. Collect | ~10 min | Read every daily note from the past 7 days. Aggregate numbers. |
| 2. Reflect | ~10 min | Vision alignment, misalignment patterns, what to keep / kill. |
| 3. Plan    | ~10 min | Set next week's ONE Big Thing + daily targets + "not this week". |

---

## Step-by-step

### Phase 1 — Collect (must complete before phase 2)

1. **Open or create** `Goals/3. Weekly Review.md` from `Templates/Weekly Review Template.md`. Use the template's frontmatter `week_of:` = the Monday of the week being reviewed.
2. **Find the 7 daily notes**: `Daily Notes/{date}.md` for the 7 dates ending Saturday (or today, if running mid-week).
3. **Aggregate from each daily note**:
   - "Building hours actually spent" → sum
   - "Personal branding hours actually spent" → sum
   - Knowledge notes saved → cross-check with `ls Knowledge/**/{date}-*.md` count
   - "One code thing I learned today" → collect each line
   - Days the daily was missed → count missing files
4. **Brand growth**: ask the owner for current follower counts. Write start/end/delta to the **Brand growth** table. Compare against quarterly target in [[2. Monthly Goals]].
5. **Idea pipeline movement**: count files in each `Ideas/{status}/` subfolder. Compare against last week's snapshot (read previous `3. Weekly Review` if it exists).
6. **Knowledge pipeline**: count notes saved this week, find top category by count, scan for any note with an empty "How I can apply this" section (target: 0).

Write all numbers into the **Last Week — What Actually Happened** section. Don't soften numbers — if building hours = 3 vs target 7, write `3 / 7`.

### Phase 2 — Reflect (blocked by phase 1)

1. **What got the weekly ONE Big Thing across the line?** Read the *previous* weekly review's "ONE Big Thing (this week)" and check whether it shipped. If yes, what unblocked it? If no, what blocked it?
2. **Misalignment patterns** — concatenate every line under "Misalignment" from all 7 daily notes. List them. If the same misaligned task type appears 3+ times, **call it out explicitly**: "X showed up 4 days this week and never connected to a goal. Kill it or rewrite the goal."
3. **Kill-ripple aggregation** (vault `CLAUDE.md` rule #11) — concatenate every line under **Tasks tied to killed goals/ideas** from all 7 daily notes (the section added by `/daily` Step 4b). Group by the killed goal/idea they reference:

   ```
   Tasks tied to killed goals/ideas (this week)
     • Goal "Learn COBOL" (dropped 2026-05-09):
         2026-05-10 — "Read chapter 4"  [open]
         2026-05-12 — "Practice exercises"  [done]
     • Idea Ideas/killed/2026-04-12-{slug}.md:
         2026-05-11 — "Refactor X"  [done]
   ```

   Ask the owner per group: **reassign / drop / override**. Record the decision in this week's review note under the same heading. Do not auto-modify the daily notes — the owner edits next week's incarnations of the tasks themselves.

4. **Code things learned** — list all 7. If fewer than 5 days had an entry, flag the gap.

### Phase 3 — Plan (blocked by phase 2)

1. **Read [[2. Monthly Goals]] → "This Month's ONE Big Thing"**. Next week's ONE Big Thing must advance it.
2. **Ask the owner**: "What's next week's ONE Big Thing?" Write to **The ONE Big Thing (this week)** and force the **Connects to monthly ONE Big Thing** quote — copy the exact text from monthly so the link is unambiguous.
3. **Daily commitments** — confirm or adjust targets for next week:
   - Building hours (default from `CLAUDE.local.md`)
   - Personal branding hours
   - Knowledge captures
   - Idea-validator sessions
4. **Calendar (fixed)** — owner fills in any known commitments per day.
5. **Not this week** — at least one temptation explicitly declined. If owner can't name one, push back: "If nothing's being declined, the ONE Big Thing isn't really one."
6. **Vision alignment check** — yes / no / sideways. If sideways, push for the change.

---

## Behavioral rules

1. **Read the daily notes first, talk second.** Phase 2 is blocked on phase 1 for a reason.
2. **Don't smooth a bad week.** If building hours hit 30% of target, name it. The streak gets repaired by tracking, not framing.
3. **One ONE Big Thing.** Not two. If the owner offers two, ask which one drags the other.
4. **Misalignment that recurs is data, not noise.** Call patterns out by name.
5. **The review is for the owner, not for the file.** A note with all the boxes ticked and no real reflection is a failed review.
6. **Kill-ripple aggregation is flag-only.** Surface, ask decisions, record. Never auto-modify daily notes (vault `CLAUDE.md` rule #11).

---

## Session tasks (progress visibility)

Three phases, each with deps so the spinner shows the chain:

```
TaskCreate: subject "Phase 1: Collect", activeForm "Reading 7 daily notes + counting files..."
TaskCreate: subject "Phase 2: Reflect", activeForm "Surfacing misalignment + vision check..."
TaskCreate: subject "Phase 3: Plan",    activeForm "Setting next week's ONE Big Thing..."

TaskUpdate: Phase 2, addBlockedBy: [Phase 1 id]
TaskUpdate: Phase 3, addBlockedBy: [Phase 2 id]
```

Mark each `in_progress` when starting, `completed` when done.

---

## Weekly knowledge digest (issue #15)

During phase 1, after counting knowledge notes:

- If notes saved this week < (weekly target = daily target × 5), surface a nudge:
  > "Knowledge habit: __ saved / __ target. Below pace. Days with zero captures: {list}."
- Always print top category by count: *"Most captured this week: `marketing` (4 notes)."*
- Always flag notes with empty "How I can apply this" — name the files.

---

## Integration

- `/daily` — feeds this skill. If a daily is missing, that's a data point, not a blocker — record it and move on.
- `/monthly` — reads this skill's output. The numbers above feed the quarterly milestone check.
- `/idea-status` — useful before phase 2 to see the current pipeline snapshot.
- `/push` — commit the review when done.

---

*Module 1 of vision-executor. See vault `CLAUDE.md` for the full system context.*
