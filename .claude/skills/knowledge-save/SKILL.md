---
name: knowledge-save
description: Vision Executor Module 3 — guided knowledge capture. Picks one of the 9 fixed categories, fills the knowledge note template, REFUSES to finish with an empty "How I can apply this" section, names the file YYYY-MM-DD-topic-slug.md and writes it to Knowledge/{category}/. Optionally auto-links to existing notes and open ideas (issue #13).
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate
user-invocable: true
---

# /knowledge-save — Module 3

The target is **under 5 minutes** to capture a single insight from a reel, article, repo, podcast, or conversation. The hard rule: **no note finishes with an empty "How I can apply this" section.**

## When to use this skill vs. `/knowledge-quick`

| | `/knowledge-save` (this skill) | `/knowledge-quick` |
|---|---|---|
| Who picks the category | Owner | AI suggests, owner confirms |
| Who structures the body | Owner, section by section | AI |
| Friction | ~5 min | ~60 sec |
| When to prefer | The content is contested or you want to think carefully as you write | The content is straightforward and speed matters |

Both write to the same place and follow the same chunking convention (`.claude/rules/knowledge-chunking.md`). Both enforce the mandatory application section.

## Two entry points

1. **Manual** — owner runs `/knowledge-save` and provides source URL + key insight directly.
2. **From `/daily evening` nudge** — chained in when owner is below the daily knowledge target.

(A third path — pasting a reel URL and auto-transcribing — was originally tracked here as Phase 2 / issue #17. It has been **extracted to a separate project** and is no longer part of vision-executor.)

---

## Flow

### Step 1 — Source

Ask:
> "Source URL or 'conversation/own'? What kind: instagram | tiktok | youtube | article | repo | podcast | book | talk | conversation?"

Capture into the template's `source:`, `source_url:`, `source_author:` frontmatter. If source is a GitHub repo about marketing, **the category is `marketing`**, not "repository" — `repository` is a source tag, not a category (see vault `CLAUDE.md`).

### Step 2 — Category (one of 9 — no exceptions)

Ask:
> "Which category? `marketing | validation | ai-tools | coding | design | business | mindset | personal-branding | ai-image-video`"

If owner offers a new category, **refuse**:
> "The 9 categories are fixed. If this doesn't fit one, find the closest match — the friction is the point. Where does this *mostly* belong?"

### Step 3 — Title + slug + filename

Ask for a short title (5–10 words). Generate slug: lowercase, hyphens, drop articles. Filename:

```
Knowledge/{category}/{YYYY-MM-DD}-{slug}.md
```

Check if a file with that exact name exists; if so, append `-2` etc.

### Step 4 — Fill template

Open `Templates/Knowledge Note Template.md`. Replace `{{date}}`, `{{title}}`. Fill `category:`, `source:`, `source_url:`, `source_author:`.

Then prompt for content sections, **one at a time**:

1. **Core insight** — "One sentence. The single thing worth remembering. If you can't compress it, you haven't understood it."
2. **Key points** — 2–5 bullets. Owner pastes or types.
3. **How I can apply this** — **mandatory.**
   > "Concrete. Not 'be inspired' — name something you'll actually do, dated if possible."
   - If owner answers "I'll think about it later" or leaves it blank → **refuse to finish**:
     > "This note doesn't get saved without a concrete application. The Knowledge Base exists to connect insight to action — that's the whole point. Name one thing, even small: 'next time I X, I'll try Y.' Then we save."
   - Re-prompt up to 3 times. If owner still won't give an answer, write `[ ] OPEN — application not yet identified` and add a flag to the note's frontmatter `tags: [needs-application]`. The `/weekly` digest will surface these.
4. **Quotes / examples** (optional) — direct quotes, code snippets.

### Step 5 — Auto-link (issue #13)

Before writing the file:

1. **Knowledge → knowledge**: grep existing notes in the *same category* for tag overlap or repeated key terms from the new note's title/insight. List up to 3 matches.
   ```bash
   grep -l "{term}" Knowledge/{category}/*.md | head -3
   ```
2. **Knowledge → open ideas**: scan `Ideas/{raw,validating}/*.md` for tag overlap or term matches in the **The Idea** section. If found, surface:
   > "This connects to open idea `Ideas/validating/2026-05-01-{slug}.md`. Add wiki-link to Related?"
3. For each match the owner confirms, append a wiki-link under **Related** in the new note, and **also update** the matched file's **Related** section with a wiki-link back to the new note (symmetric link).

If no matches, skip silently.

### Step 6 — Write the file

Write `Knowledge/{category}/{YYYY-MM-DD}-{slug}.md`. Update the note's frontmatter `related_notes:` and `related_ideas:` arrays with the linked filenames.

### Step 7 — Daily-note crosslink

If today's `Daily Notes/{today}.md` exists and has a **Captures → Knowledge** section, mark the entry as captured (replace the URL/raw line with a wiki-link to the new note).

### Step 8 — Confirm + nudge

Print:
```
Saved → Knowledge/{category}/{YYYY-MM-DD}-{slug}.md
Linked to: {N} notes, {M} open ideas
Today's count: {current}/{target}
```

If owner had multiple captures queued in the daily note, ask:
> "{N} more in today's Captures. Want to chain another?"

---

## Behavioral rules

1. **Application section is mandatory.** No exceptions short of the `needs-application` flag, which is itself a flag — not silence.
2. **9 categories, no expansion.** Push back hard if owner tries to invent a new one.
3. **Source is not category.** `repository` belongs in `source:`, not at the top level.
4. **Under 5 minutes.** If the capture is taking longer, it's a skill bug — break the session, save the partial as `tags: [draft]`.
5. **English only** (system requirement + language practice — see `CLAUDE.md`).

---

## Session tasks

```
TaskCreate: subject "Pick category + filename",  activeForm "Picking category..."
TaskCreate: subject "Fill template fields",      activeForm "Filling template..."
TaskCreate: subject "Application section check", activeForm "Confirming application..."
TaskCreate: subject "Auto-link related",         activeForm "Finding related notes + ideas..."
TaskCreate: subject "Write file + crosslink",    activeForm "Saving..."
```

---

## Integration

- `Templates/Knowledge Note Template.md` — source of every new note.
- `Knowledge/{9 categories}/` — write destinations.
- `Ideas/{raw,validating}/` — auto-link target (issue #13).
- `/daily evening` — chain target when knowledge habit is below pace (issue #14).
- `/weekly` — counts notes saved, flags `needs-application` (issue #15, done).
- `/knowledge-search` — find existing notes (issue #16).

---

*Module 3 of vision-executor. See vault `CLAUDE.md` for the full system context.*
