---
type: tasks
last_updated: YYYY-MM-DD
---

# Tasks

> Single source of truth for what's on your plate. Read and written by `/todo`.
>
> Daily notes hold *what happened* (reflection, captures, lessons learned). **Tasks live here** — *what you're going to do*.
>
> Sections are ordered by urgency. Move items between sections as plans change. Don't delete completed items — `/todo done` moves them to **Done** with a date so you can see what shipped.

---

## ONE Big Thing — Today

*The single task that, if done, makes today move the weekly ONE Big Thing forward. Set by `/todo morning`. Capped at 1 — vault `CLAUDE.md` rule.*

- [ ]

---

## Today

*Pending tasks for today. Hoisted from **Tomorrow** by `/todo morning`. Added via `/todo add <text> --today`.*

- [ ]

---

## Tomorrow

*Planned for tomorrow. Filled by `/todo plan` in the evening so morning has it ready. Added via `/todo add <text> --tomorrow`.*

- [ ]

---

## Backlog

*Everything else — no commitment to a specific day yet. Default destination for `/todo add <text>`. Promote into Today/Tomorrow when you're ready to commit.*

- [ ]

---

## Done

*Completed tasks with date. Append-only. `/weekly` reads this section to count what shipped. Auto-trimmed into `Archives/` after 30 days.*

- [x] *(empty until first task completes)*
