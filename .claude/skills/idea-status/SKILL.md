---
name: idea-status
description: Vision Executor Module 2 — pipeline dashboard. Scans every idea in Ideas/{raw,validating,validated,building,killed}/, prints counts by status, surfaces stalled ideas (no movement in N days), and lists recent verdicts. Read-only.
allowed-tools: Read, Glob, Grep, Bash, TaskCreate, TaskUpdate
user-invocable: true
---

# /idea-status — Module 2 pipeline dashboard

Read-only. No writes. The point is to see the whole pipeline at a glance so the owner spots stalled ideas, evidence droughts, and a too-full `validating/` queue before they become invisible.

## Default invocation

```
/idea-status
```

Optional args (loose — accept any of):
- `--stalled N` — only show ideas with no `last_updated` movement in N days (default 14).
- `--status <name>` — filter to one status folder.

---

## What it prints

### 1. Pipeline summary

```
Idea pipeline — YYYY-MM-DD

  raw         X
  validating  Y
  validated   Z
  building    A
  killed      B  (lifetime)
```

Counts come from `ls Ideas/{status}/ | grep -v README.md | grep -v .gitkeep | wc -l`.

### 2. Active ideas table

Sorted by `last_updated` desc. For each idea in `raw/`, `validating/`, `validated/`, `building/`:

```
| Status      | Title                          | Score  | Last updated | Days since |
|-------------|--------------------------------|--------|--------------|------------|
| validating  | 2026-05-01-{slug}              | 17/25  | 2026-05-10   | 6          |
| raw         | 2026-05-14-{slug}              | —      | 2026-05-14   | 2          |
```

Read each file's frontmatter for `status`, `score.total`, `last_updated`.

### 3. Stalled ideas (no movement in 14+ days)

For each active idea where `today - last_updated > 14`:

```
⚠️  Stalled (21 days): Ideas/validating/2026-04-20-{slug}.md
    Last verdict: validate-more (score 16/25)
    Open next actions: 3
    Next due: 2026-04-25  (overdue by 16 days)
```

Read **Next Actions** section to count open `- [ ]` items and find the earliest dated one.

### 4. Recent verdicts (last 7 days)

Scan **Decision Log** tables across active idea files for entries with date in last 7 days:

```
Recent decisions
  2026-05-12 — Ideas/raw → validating: "{slug}"           (score 14/25)
  2026-05-10 — Ideas/validating → killed: "{slug}"        (score 9/25)
```

### 5. Health signals

- `🟢` if `validating/` count ≤ 3 (focus is good).
- `🟡` if 4 ≤ `validating/` count ≤ 6 (start finishing what's open).
- `🔴` if `validating/` count ≥ 7 — flag with: **"Pipeline overload — kill or validate before adding new."**

- If no ideas have moved status in the last 30 days → flag **"No pipeline movement in 30 days. Run `/idea-validator` on the oldest `validating/` idea."**

- If `killed/` count grew by 2+ this week → 🟢 (the system is working).

---

## Behavioral rules

1. **Read-only.** Never write. Never move files. This skill exists to make the pipeline visible.
2. **Don't summarize away the ugly numbers.** If `validating/` has 9 ideas, print 9 and the warning.
3. **Always sort by `last_updated` desc.** Stale ideas float to the bottom and get flagged separately.
4. **Tone matches `CLAUDE.md` behavioral rules.** "Pipeline overload" not "consider focusing more."

---

## Session tasks

```
TaskCreate: subject "Count files by status",      activeForm "Counting pipeline..."
TaskCreate: subject "Read frontmatter from each", activeForm "Reading idea metadata..."
TaskCreate: subject "Surface stalled ideas",      activeForm "Finding stalled ideas..."
TaskCreate: subject "Scan recent decisions",      activeForm "Scanning decision logs..."
TaskCreate: subject "Compute health signals",     activeForm "Computing health signals..."
```

---

## Integration

- `/idea-validator` — what to run after this dashboard surfaces a stalled idea.
- `/weekly` — phase 1 includes a pipeline snapshot; this skill is what feeds it.
- `/monthly` — same.

---

*Module 2 of vision-executor. See vault `CLAUDE.md` for the full system context.*
