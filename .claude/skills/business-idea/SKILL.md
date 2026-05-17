---
name: business-idea
description: Vision Executor Layer 2 — capture a new business / product / project idea via a 5-question structured interview. Coach tone, not investor. Writes a full idea note to Ideas/raw/YYYY-MM-DD-{slug}.md so the concept is preserved before /idea-validator pressure-tests it later. Run whenever a new business idea is worth recording — even if you're not sure yet whether to validate it.
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate
user-invocable: true
---

# /business-idea — Layer 2 capture

The **gentle** sibling of `/idea-validator`.

- `/idea-validator` = harsh investor. Pressure-tests an existing idea with 10 hostile questions, scores it, delivers a verdict.
- `/business-idea` = helpful coach. Asks 5 essentials so the idea actually lands in the vault as a *complete note*, not a one-liner you'll forget by next week.

The whole point: **the idea doesn't get lost.** Every business / product / project worth thinking about gets a structured note in `Ideas/raw/`, ready for `/idea-validator` to challenge later if and when you decide it's worth the time.

Target session length: **3–5 minutes**. If it's taking longer, switch to coach mode less, capture mode more.

---

## When to run

- A new business / product / project idea surfaces and you want it captured before it evaporates.
- You have a vague idea you want to *clarify by being asked questions* — this skill exists specifically to make the idea sharper.
- You're not yet sure whether to validate it. That's fine — capture first, decide later.

If the idea is already partly captured (a one-liner in today's daily note → **Captures → Ideas**, say), run `/business-idea` on that line — the skill will pull it in as the starting one-liner.

---

## Flow

### Step 1 — Title + slug

Ask:
> "What's the working name? 3–6 words."

Generate slug: lowercase, hyphens, drop articles. Filename:
```
Ideas/raw/{YYYY-MM-DD}-{slug}.md
```
If a file with that exact name exists, append `-2` etc. Don't overwrite.

### Step 2 — The 5 essentials (one at a time)

**Critical:** ask **one at a time**. Wait for each answer. Write it into the note's **Business Idea Capture** section as it lands.

| # | Question | Soft follow-up if vague (max 1) |
|---|----------|----------------------------------|
| 1 | **What is it?** — In one sentence, what would you tell someone at a party? | "Can you say that without the buzzwords? What is it *literally*?" |
| 2 | **Who is it for?** — Be specific. A persona, a role, a named segment. Not "everyone", not "users". | "Can you narrow it — which person feels this most?" |
| 3 | **What problem does it solve?** — Describe the painful moment. What hurts, when, for whom? | "What does that person *currently do* when the pain hits? Even badly?" |
| 4 | **What does it do?** — The product/service in one paragraph. What does someone actually use? | "If you had to demo it in 30 seconds, what would they see?" |
| 5 | **How does it make money?** — Subscription? One-time? Service fees? Free for now? | "Roughly — who pays, when, how much?" |

**Coach tone, not investor:**
- One follow-up max if the answer is vague. Then accept what comes back. **Do not pressure-test.** That's `/idea-validator`'s job.
- If the owner says "I don't know yet" on any question, **accept it** and write `_(not sure yet)_` into the section. The note still saves.
- Encourage when an answer is sharp: "That's specific — good." Don't fluff.

### Step 3 — Optional: anything else worth remembering

Ask:
> "Anything else worth writing down? Inspiration, a competitor you saw, a feature you keep imagining, a domain name you bought, a person you want to talk to about this. Skip if not."

Accept free text. Write to **Anything else worth remembering**.

### Step 4 — Source (light)

One question:
> "Where did this come from? Own pain / customer pain / market signal / competitor gap / conversation. One line."

Write to **Source — where did this come from?** section. Don't push back here even if the source is "own pain" — that pushback is `/idea-validator`'s job at Step 2. Just record.

Also set frontmatter `source_type:` and `source_detail:`.

### Step 5 — Write the note

1. Start from `Templates/Idea Template.md`. Replace `{{date}}`, `{{idea-slug}}`.
2. Fill the **Business Idea Capture** section with the 5 answers + extras.
3. Mirror "What it is" into the **The Idea (one sentence)** section below.
4. Fill **Source — where did this come from?** with the Step 4 answer.
5. Leave **Validator Sessions**, **Evidence Log**, **Next Actions** empty — they're for `/idea-validator` to populate later.
6. Append the **Decision Log** initial row:
   ```
   | {YYYY-MM-DD} | — → raw | self (via /business-idea) | initial capture |
   ```
7. Frontmatter:
   - `status: raw`
   - `created: {today}`
   - `last_updated: {today}`
   - `source_type: …`
   - Leave `score:` block + `verdict:` null.

### Step 6 — Confirm + suggest next

Print:

```
Saved → Ideas/raw/{YYYY-MM-DD}-{slug}.md

Next options:
  • Run /idea-validator on this when you're ready for the pressure test.
  • Capture related knowledge (reels, articles, conversations) with /knowledge-save —
    it'll auto-link back here.
  • Or just let it sit. The point right now was that the idea didn't get lost.
```

If today's daily note exists and has a **Captures → Ideas** line for this idea, replace it with a wiki-link to the new note.

---

## Behavioral rules

1. **Coach, not investor.** One soft follow-up max. `/idea-validator` is where the pressure goes. This skill exists so the idea *gets written down*, not judged.
2. **"I don't know yet" is a valid answer.** Write `_(not sure yet)_` and move on. Capture beats perfection.
3. **No validation here.** Don't score. Don't push on "own pain". Don't ask about competitors. All of that is `/idea-validator`'s job — and it works *better* when there's already a captured note to start from.
4. **Under 5 minutes.** This is the friction-cost ceiling. If it's taking longer, the owner is overthinking — gently ship the note and offer `/idea-validator` for later.
5. **One question at a time.** Same as `/idea-validator`. Never paste all 5 at once.
6. **Don't move out of `raw/`.** This skill only writes into `Ideas/raw/`. Moving to `validating/` is `/idea-validator`'s decision after a real session.

---

## Session tasks

```
TaskCreate: subject "Get title + slug",     activeForm "Asking for the title..."
TaskCreate: subject "5 essentials",         activeForm "Capturing the 5 essentials..."
TaskCreate: subject "Extras + source",      activeForm "Capturing extras..."
TaskCreate: subject "Write Ideas/raw note", activeForm "Writing note..."
TaskCreate: subject "Daily-note crosslink", activeForm "Linking from today's daily..."

TaskUpdate: 5 essentials, addBlockedBy: [title id]
TaskUpdate: Extras,       addBlockedBy: [5 essentials id]
TaskUpdate: Write,        addBlockedBy: [Extras id]
TaskUpdate: Crosslink,    addBlockedBy: [Write id]
```

---

## Integration

- `Templates/Idea Template.md` — shared template. This skill fills **Business Idea Capture** + **Source**; `/idea-validator` later fills **Validator Sessions**.
- `Ideas/raw/` — write destination. Always.
- `/idea-validator` — the natural next step. Doesn't run automatically; owner decides when.
- `/idea-status` — surfaces the new note in the pipeline dashboard.
- `/knowledge-save` — auto-links knowledge notes back to ideas in `Ideas/raw/` (issue #13), so research collected after capture ends up attached here.
- `/daily` morning surfaces open `Ideas/validating/` actions — `raw/` ideas (captured by this skill) don't appear there until `/idea-validator` moves them.

---

*Layer 2 of vision-executor. Capture sibling to `/idea-validator`. See vault `CLAUDE.md` for the 3-layer framing.*
