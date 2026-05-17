---
name: goal-validator
description: Vision Executor Layer 1 — pressure-test a goal against the 3-year vision before it consumes time. Asks 7 hard questions, scores across 5 dimensions, produces a verdict (keep / refine / drop). Writes the scoring block in-place into Goals/1. Yearly Goals.md. Run whenever a new goal is added, or any active goal is older than 90 days without a re-validation.
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate, TaskList, TaskGet
user-invocable: true
---

# /goal-validator — Layer 1

The point is **not to kill goals**. The point is to **catch goals that won't pay off against the 3-year vision** *before* they eat months of focus. Example failure mode: "learn an old/declining programming language" — feels like productive learning, can't trace back to any outcome in `Goals/0. Three Year Goals.md`, displaces work that would.

Sibling to `/idea-validator` (Layer 2). Same shape, different questions.

---

## When to run

- A new goal is being added to `Goals/1. Yearly Goals.md` or a quarterly milestone.
- An existing active goal hasn't been validated in 90+ days.
- Owner explicitly suspects a goal is the wrong bet ("am I wasting time on X?").
- `/monthly` flags a quarterly milestone as ❌ two months running → re-validate the underlying goal here.

---

## Flow

### Step 1 — Identify the goal

Ask:
> "Which goal? Paste the row from `Goals/1. Yearly Goals.md`, or a one-sentence statement of the goal."

If the goal isn't yet in the yearly file, ask whether to add it as `status: validating` after this session.

### Step 2 — Vision trace (BEFORE the questions)

Read `Goals/0. Three Year Goals.md`. Identify which **outcome row** this goal claims to advance (Products MRR / Consulting income / Personal brand / Craft / Lifestyle / or *other* — flag if "other").

If the owner can't name the outcome:
> "This goal doesn't claim to advance any of the 5 outcomes in your 3-year vision. That's the most common signal of a goal that won't pay off. Before the 7 questions: name the outcome — or say 'I'm not sure', and we'll flag that as the dominant evidence for `drop`."

If the goal claims `Craft` (e.g. "learn X language"), require an explicit chain:
> "Craft goals are the most common trap. Connect it: `learn X` → `unlocks Y` → `moves outcome Z`. If you can't write that chain in one sentence, the goal is probably a hobby."

Log the vision trace (or its absence) at the top of the session block.

### Step 3 — The 7 questions (one at a time)

**Critical:** ask **one at a time**. Wait. Push back on vague answers.

| # | Question | Push back if the answer is… |
|---|----------|-----------------------------|
| 1 | **Outcome trace** — which exact row from `Goals/0. Three Year Goals.md` does this advance, and how? | "personal growth", no specific row |
| 2 | **Time-to-impact** — when will pursuing this goal actually move the outcome's number? (this month / quarter / year / never) | "eventually" |
| 3 | **Future signal** — what evidence exists that this skill/area is growing or relevant in 1–3 years? Job postings? Client demand? Market reports? | "I just like it" |
| 4 | **Opportunity cost** — name one thing you *won't* be doing if you pursue this. Is that other thing closer to the 3-year vision? | "I can do both" — that's almost always wrong |
| 5 | **Past evidence** — is there a track record (yours or others') showing this kind of goal pays off? Or is it a hope? | "people say it's important" |
| 6 | **Smallest test** — what's the smallest experiment in the next 2 weeks that would tell you this goal is worth full pursuit? | "just start studying" |
| 7 | **Falsification** — what specific result would convince you to drop this goal? | "I can't think of one" → 🚩 |

Write each answer into the goal's validator block as you go.

### Step 4 — Score (5 dimensions, 1–5 each)

| Dimension | What you're rating | 5 = | 1 = |
|-----------|--------------------|-----|-----|
| **Vision relevance**   | Q1      | direct, named outcome row + concrete mechanism | unclear, generic "growth" |
| **Future signal**      | Q3      | rising market evidence, named sources | declining or "feels right" |
| **Opportunity cost**   | Q4      | nothing better-leveraged is being sacrificed | better options exist |
| **Time-to-impact**     | Q2      | moves the outcome within ≤12 months | never moves it in 3-year horizon |
| **Falsifiability**     | Q7 (+ Q6) | clear kill-signal named, small test designed | unfalsifiable / "all-in" |

Sum to **Total /25**.

### Step 5 — Verdict

| Total | Verdict | What happens |
|-------|---------|--------------|
| **5–11**  | `drop`    | Goal moves to `## Dropped (reasoning preserved)` section in `Goals/1. Yearly Goals.md`. Kill-ripple flagging activates in `/daily` and `/weekly`. |
| **12–18** | `refine`  | Goal stays `active` but with explicit refinement notes. Owner edits the goal statement before next run. Re-validate after edit. |
| **19–25** | `keep`    | Goal stays `active` with `last_validated: {today}`. Will not be re-prompted for 90 days. |

**Hard rule:** the verdict block is **always** written, even at 25/25. Goals without timestamps drift.

### Step 6 — Write the in-place validator block

Open `Goals/1. Yearly Goals.md`. Find the goal (in the quarterly table or the per-outcome list). Append (or update) its validator block in the **Goal Validation** section:

```markdown
### {goal one-line statement}
- **Status:** active | dropped | refining
- **Outcome row:** Products MRR | Consulting income | Personal brand | Craft | Lifestyle | other
- **Last validated:** YYYY-MM-DD
- **Score:** vision __/5 · future __/5 · cost __/5 · time __/5 · falsifiability __/5 · **Total __/25**
- **Verdict:** keep | refine | drop
- **Reasoning (one paragraph):**
- **Smallest test (Q6):**
- **Kill signal (Q7):**
```

If verdict is `drop`:
1. Move the block under `## Dropped (reasoning preserved)` at the bottom of the yearly file.
2. Strike-through the original goal statement in the quarterly table: `~~{statement}~~ → dropped {YYYY-MM-DD}`.
3. **Do not delete the original row.** Killed goals are the learning corpus, like killed ideas.

### Step 7 — Kill-ripple notice

If verdict is `drop`, print to the owner:

> "Goal dropped. Downstream tasks tied to this goal will be flagged by `/daily evening` and `/weekly` — not auto-touched. Decide per-task what to do."

Do **not** scan or modify any daily notes here. The flagging happens at review time (see vault `CLAUDE.md` behavioral rule #11).

### Step 8 — Suggest re-validation cadence

- `keep`: next mandatory re-validation = today + 90 days. Note this in the block.
- `refine`: re-run /goal-validator after owner edits the goal statement.
- `drop`: no further runs.

---

## Behavioral rules

1. **One question at a time.** Same as `/idea-validator`. Never paste all 7 at once.
2. **Push back on vague answers** — especially Q3 (future signal) and Q4 (opportunity cost). Those are where bad goals hide.
3. **The vision trace happens BEFORE the questions.** A goal that doesn't trace to a named outcome row is already failing.
4. **Craft goals get extra scrutiny.** They feel productive and are the most common bad bet. Demand the `learn X → unlocks Y → moves outcome Z` chain.
5. **Dropped goals are preserved.** Move them under `## Dropped`, never delete.
6. **Kill-ripple is flag-only.** Do not touch any file outside `Goals/1. Yearly Goals.md`. The downstream surface is `/daily` and `/weekly`'s job.
7. **Verdict block is always written, even at 25/25.** Goals without timestamps drift.

---

## Session tasks

```
TaskCreate: subject "Vision trace",        activeForm "Tracing to 3-year outcome..."
TaskCreate: subject "7-question pressure", activeForm "Running the 7 questions..."
TaskCreate: subject "Score 5 dimensions",  activeForm "Scoring..."
TaskCreate: subject "Verdict + write block", activeForm "Writing verdict block..."
TaskCreate: subject "Kill-ripple notice (if drop)", activeForm "Posting kill-ripple notice..."

TaskUpdate: 7-question, addBlockedBy: [Vision trace id]
TaskUpdate: Score,      addBlockedBy: [7-question id]
TaskUpdate: Verdict,    addBlockedBy: [Score id]
```

---

## Integration

- `Goals/0. Three Year Goals.md` — vision rows (read-only source of truth for Q1).
- `Goals/1. Yearly Goals.md` — write destination. **Goal Validation** section + `## Dropped` section.
- `/daily evening` — surfaces kill-ripple flags (tasks tied to dropped goals).
- `/weekly` — phase 2 aggregates kill-ripple flags across the week.
- `/monthly` — when a quarterly milestone is ❌ two months running, recommends `/goal-validator` on the underlying goal.

---

*Layer 1 of vision-executor. Sibling to `/idea-validator` (Layer 2). See vault `CLAUDE.md` for the 3-layer framing.*
