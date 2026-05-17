---
name: todo
description: Vision Executor task manager. Single source of truth at Tasks.md. Five modes — show / add / done / plan / morning. Adds are inline (`/todo add ship landing page`). Pushes back if a task doesn't trace to a goal, idea, or project. This is the interactive personal-assistant layer — every operation under 60 seconds.
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate
user-invocable: true
---

# /todo — Task Manager

The personal-assistant interface for tasks. Tasks live in **one file** — `Tasks.md` at the vault root. Daily notes are for *reflection*; this file is for *what to do*.

## Why one file (not per-day)

Tasks scattered across daily notes are invisible from any other day. A personal assistant needs a single board. `Tasks.md` is that board.

- **Today** — committed for today
- **Tomorrow** — planned for next day (filled in the evening so morning is friction-free)
- **Backlog** — sometime, no commitment yet
- **Done** — completed, with date, for the weekly count and your own memory

Plus a special **ONE Big Thing — Today** row at the top — the single task that, if done, advances the weekly ONE Big Thing.

---

## Modes

| Invocation | Mode | What |
|------------|------|------|
| `/todo` *(or `/todo show`)* | **show** | Read-only. Lists pending tasks grouped by section. |
| `/todo add <text>` | **add** | Inline. Defaults to Backlog. Flags: `--today`, `--tomorrow`. |
| `/todo done` | **done** | Interactive. Numbered list of pending tasks; owner picks which to mark `[x]`. |
| `/todo plan` | **plan** | Evening multi-task flow. Asks "what needs to happen tomorrow?" — fills the Tomorrow section + sets tomorrow's ONE Big Thing. |
| `/todo morning` | **morning** | Hoists Tomorrow → Today. Confirms the ONE Big Thing. Run by `/daily morning` automatically. |

---

## Mode 1 — `/todo` (show)

Read `Tasks.md`. Print:

```
Tasks — {YYYY-MM-DD}

🎯 ONE Big Thing — Today
  • Ship landing page draft  ← Connects to: weekly ONE Big Thing

Today (2)
  1. [ ] Reply to 5 DMs        → personal-branding
  2. [ ] Review PR #42         → Projects/{name}

Tomorrow (1)
  3. [ ] Call with X about pricing

Backlog (4)
  4. [ ] Read SaaS pricing book
  5. [ ] Investigate Whisper API costs
  6. [ ] Plan Q3 launch
  7. [ ] Refactor logging

Done today (3)
  ✓ Drafted blog post                   2026-05-17
  ✓ Sent contract to consulting lead    2026-05-17
  ✓ Daily morning ritual                2026-05-17

(no goal/idea trace flagged: 1 — Refactor logging)
```

If there's no ONE Big Thing set: surface a soft nudge: *"No ONE Big Thing today. Pick one from Today or run `/todo morning`."*

---

## Mode 2 — `/todo add <text>` (inline)

**Inline only.** No interactive prompt. If invoked as `/todo add` with no text, error:

> "Usage: `/todo add <task text> [--today | --tomorrow]` (defaults to Backlog). Example: `/todo add ship landing page --today`."

### Flow

1. **Parse flags.** `--today` → Today section. `--tomorrow` → Tomorrow section. Otherwise → Backlog.
2. **Trace check (soft pushback).** Before writing, scan the task text for an obvious link to a goal / idea / project:
   - Wiki-link like `[[Projects/X]]` or `[[2. Monthly Goals]]` → trace explicit, accept.
   - Mentions a known active idea slug (scan `Ideas/raw,validating/`) or project name (scan `Projects/`) → suggest a wiki-link, accept either way.
   - Neither → ask once: *"This task doesn't trace to a goal, idea, or project. Want to add a link or just save?"* Accept whatever the owner says. Note `(no trace)` next to the task in the Tasks.md file for `/weekly` to surface.
3. **Append** to the right section as `- [ ] {text} {trailing-tag-or-link}`.
4. **Confirm:**
   ```
   Added → Today: "ship landing page"   [no trace flagged]
   ```

### ONE Big Thing rule (vault `CLAUDE.md`)

If owner adds a task to Today and there's already a ONE Big Thing set, accept. If owner uses `--big` flag (e.g. `/todo add ship landing page --big`), set this task as the ONE Big Thing — but **only if the slot is empty**. If full, refuse:

> "Today already has a ONE Big Thing: '{existing}'. Two would mean neither — pick one. Re-run with `--big-replace` to swap."

`--big-replace` swaps and demotes the existing ONE Big Thing to Today.

---

## Mode 3 — `/todo done` (interactive)

1. **Read** pending tasks across ONE Big Thing + Today + Tomorrow + Backlog.
2. **Print numbered list:**
   ```
   Pending tasks:
     1. [🎯] Ship landing page draft   (ONE Big Thing)
     2. [T]  Reply to 5 DMs            (Today)
     3. [T]  Review PR #42             (Today)
     4. [N]  Call with X about pricing (Tomorrow)
     5. [B]  Read SaaS pricing book    (Backlog)
     ...
   Which to mark done? (numbers, comma-separated, or 'q')
   ```
3. **Owner picks** (e.g. `2, 3`).
4. For each picked task:
   - Change `- [ ]` → `- [x]`.
   - Move the line into **Done** section with format: `- [x] {original text} ✅ {YYYY-MM-DD}`.
   - Remove from the original section.
5. **Confirm:**
   ```
   Marked done (2):
     ✓ Reply to 5 DMs
     ✓ Review PR #42

   Today: 1 remaining · ONE Big Thing: still open
   ```
6. If the ONE Big Thing was marked done → celebrate briefly: *"🎯 Week's ONE Big Thing advanced. /daily evening will reflect on this."*

---

## Mode 4 — `/todo plan` (evening multi-task flow)

The evening planning ritual. Designed to chain off `/daily evening`. ~3 minutes.

### Flow

1. **Surface tomorrow's anchors:**
   - Read weekly ONE Big Thing from `Goals/3. Weekly Review.md`.
   - Read open `Ideas/validating/` next-actions due in next 7 days.
   - Read any unfinished `Today` tasks owner might want to carry.
   - Print:
     ```
     Planning tomorrow.

     Week's ONE Big Thing: {text}
     Open validating actions due in 7 days: 2
     Today still open: 3 tasks (1: ..., 2: ..., 3: ...)
     ```
2. **Ask:** *"Carry any of today's open tasks to tomorrow? (numbers, comma-separated, or 'none')"*
   - For each picked → move from Today to Tomorrow.
3. **Ask:** *"What else needs to happen tomorrow? One task per line. Empty line to finish."*
   - Each line → `/todo add <text> --tomorrow` internally (with trace check).
4. **Set tomorrow's ONE Big Thing.** Ask: *"What's tomorrow's ONE Big Thing? Should advance the week's ONE Big Thing above."*
   - Write to **ONE Big Thing — Today** in Tasks.md *(this will be the slot when `/todo morning` runs tomorrow — for now it's marked with a `tomorrow:` prefix to distinguish)*.
   - Actually: store as `## ONE Big Thing — Tomorrow` *(temporary section that `/todo morning` consumes and removes)*.
5. **Confirm:**
   ```
   Tomorrow plan saved.
     ONE Big Thing: {text}
     Tasks: {N} (incl {M} carried from today)

   Run /todo morning tomorrow to hoist them into Today.
   ```

---

## Mode 5 — `/todo morning` (run by `/daily morning`)

1. **Read** Tomorrow section + the `## ONE Big Thing — Tomorrow` section.
2. **Hoist** every Tomorrow task into the Today section.
3. **Set** today's ONE Big Thing from the Tomorrow ONE Big Thing.
4. **Clear** the Tomorrow section + the temp ONE Big Thing — Tomorrow section.
5. **Confirm and ask once:**
   ```
   Today is set:
     🎯 ONE Big Thing: {text}
     Tasks: {N}

   Still good? Anything to drop or add? (drop N / add <text> / 'y' to accept)
   ```
6. Accept drops (move to Backlog) and inline adds. Then proceed.

If Tomorrow section is empty (owner skipped `/todo plan` last night):
   > "No tasks planned for today. Pick what matters: '/todo add <text> --today' to start, or '/todo plan' to do a quick planning pass now."

---

## Behavioral rules

1. **One source of truth.** All tasks in `Tasks.md`. Don't create task duplicates in daily notes or projects.
2. **Add is inline only.** Never prompt for the task text. Force the owner to think in one shot.
3. **Trace soft-check on add.** Tasks that don't link to a goal/idea/project get a one-time prompt, then a `(no trace)` marker. `/weekly` surfaces these.
4. **ONE Big Thing capped at 1.** Vault `CLAUDE.md` non-negotiable.
5. **Killed-goal/idea ripple (vault `CLAUDE.md` rule #11).** When listing tasks, mark any task wiki-linked to a dropped goal or killed idea with a `⚠️ orphan` suffix. Don't auto-delete.
6. **Done is append-only.** Never delete completed tasks. `/weekly` reads Done for the shipped-this-week count.
7. **Under 60 seconds.** Any single operation. Plan is the exception (~3 minutes evening ritual).

---

## Session tasks

```
TaskCreate: subject "Read Tasks.md",      activeForm "Reading tasks..."
TaskCreate: subject "Execute mode",       activeForm "Running {mode}..."
TaskCreate: subject "Write back",         activeForm "Writing Tasks.md..."
TaskCreate: subject "Confirm to owner",   activeForm "Confirming..."
```

For `plan` mode, additional tasks per question (carry / new / ONE Big Thing).

---

## Integration

- **`Tasks.md`** — single source of truth at vault root.
- **`/daily morning`** — chains `/todo morning` as part of its flow.
- **`/daily evening`** — offers `/todo plan` at the end (in place of inline "tomorrow's first move").
- **`/weekly`** — reads `Tasks.md > Done` for the week's count. Surfaces `(no trace)` tasks for misalignment review.
- **`/goal-validator`** drops + `/idea-validator` kills — `/todo show` marks downstream tasks with `⚠️ orphan` per vault `CLAUDE.md` rule #11.
- **`/business-idea`** — when capturing a new idea, surface in confirm step: *"Want to add a related task to Backlog?"* (`/todo add` chain).
- **Obsidian Tasks plugin** — checkboxes in Tasks.md are standard format, work out of the box.

---

*The interactive personal-assistant layer. Tasks live here so they can be added, shown, and done from anywhere.*
