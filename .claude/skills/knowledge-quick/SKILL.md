---
name: knowledge-quick
description: Vision Executor Layer 3 — fast knowledge capture. Reads the content the owner provides, AI-suggests one of the 9 fixed categories (owner confirms in one question), generates a title + slug, and writes a chunking-friendly note to Knowledge/{category}/. Lower friction than /knowledge-save. Use when speed matters and you trust the AI to structure the note correctly.
allowed-tools: Read, Write, Edit, Glob, Grep, Bash, TaskCreate, TaskUpdate
user-invocable: true
---

# /knowledge-quick — Layer 3 fast capture

The **AI-driven** sibling of `/knowledge-save`.

- `/knowledge-save` = guided, question-by-question, owner picks the category. ~5 min.
- `/knowledge-quick` = AI suggests everything, owner confirms in one question. ~60 seconds.

Both write to the same place (`Knowledge/{category}/YYYY-MM-DD-{slug}.md`) using the same template and the same chunking convention (see `.claude/rules/knowledge-chunking.md`). The mandatory **"How I can apply this"** rule applies to both — neither skill saves a note without it.

When future Phase 2 vector search lands (issue #18), the structure produced by both skills can be cleanly chunked and embedded without re-processing.

---

## When to run

- You have a piece of content (URL + summary, a transcript, raw notes, a paragraph you wrote) and want it captured *now*.
- The content is straightforward enough that you trust the AI to pick the right category.
- `/daily evening` nudged you and you have 60 seconds, not 5 minutes.

If the content is complex, contested, or you want to think carefully as you write — use `/knowledge-save` instead.

---

## Flow

### Step 1 — Take the content

Ask:
> "Paste the content (link, summary, transcript, raw notes — anything). I'll structure it."

Accept any of:
- A URL + a 1–3 sentence summary
- A pasted block of text (transcript, article excerpt, conversation)
- A multi-line block of raw notes the owner has been jotting down

If a URL only with no summary, ask:
> "Just the link, or do you have notes? If you only have the link, give me one sentence about why it's worth saving — I won't fetch the URL contents, only structure what you give me."

### Step 2 — Suggest category (one question, then confirm)

Read the content. Match against the 9 fixed categories using the guidance in `Knowledge/README.md` and the per-category READMEs.

Print a single confirmation prompt:

```
Suggested category: marketing
Why: cold-DM hook patterns + outreach copy frameworks.
Other plausible: personal-branding (if you'd file channel tactics there).

Confirm? [y / pick: validation | ai-tools | coding | design | business | mindset | personal-branding | ai-image-video]
```

- `y` or `[Enter]` → accept.
- Any of the 9 names → override.
- **Refuse new categories.** If owner types something else, restate: *"The 9 categories are fixed. Pick the closest match — the friction is the point."*

Never silently auto-categorize without showing the suggestion. The owner sees the reasoning.

### Step 3 — Generate title + slug + filename

- **Title**: 5–10 words, captures the core insight. Not the source's clickbait — what *you* would call it.
- **Slug**: lowercase, hyphenated, drop articles. Filename:
  ```
  Knowledge/{category}/{YYYY-MM-DD}-{slug}.md
  ```
- If a file with that exact name exists, append `-2` etc.

### Step 4 — Structure the body (chunking-friendly)

Follow `.claude/rules/knowledge-chunking.md`:

1. **One semantic chunk = one H2 section.** Don't bury distinct ideas under one heading.
2. **Paragraphs ≤ 150 words.** If a paragraph is longer, split at the natural seam.
3. **Each H2 should be parseable on its own.** Future vector search will prepend the H2 heading to each chunk. Anything that requires earlier context to make sense breaks chunking.
4. **No orphan sentences.** Single-sentence paragraphs are fine; trailing sentences floating outside any section are not.

Standard sections (use as many as the content needs — skip empty ones):

```markdown
## Core insight
*(one sentence — the single thing worth remembering)*

## Key points
*(2–5 bullets, each a complete thought)*

## How I can apply this
*(mandatory — see Step 5)*

## Quotes / examples
*(optional, direct quotes or code snippets)*

## Context I'm assuming
*(optional — if this note relies on prior knowledge, name it; future-you may have forgotten)*
```

### Step 5 — The mandatory application section

`/knowledge-quick` is allowed to *propose* a "How I can apply this" if the content makes it obvious. But the owner must confirm or replace:

> "Suggested application: '*Next time I draft a cold DM, use the specific-observation hook instead of a compliment.*'  Keep / replace / I'll write my own?"

Behavior:
- **Keep** → use the suggested line.
- **Replace** → owner provides a new line.
- **"I'll think about it later"** → write `_(needs-application — see ## How I can apply this)_` and add `tags: [needs-application]` to frontmatter. `/weekly` digest surfaces these.
- **Refuse to silently leave empty.** Even with the AI proposing, the owner must say *something* — that's the whole behavioral rule.

### Step 6 — Auto-link (reuses /knowledge-save's logic)

Same as `/knowledge-save` Step 5:

1. Grep notes in the *same category* for tag overlap or repeated key terms.
2. Scan `Ideas/{raw,validating}/*.md` for connections.
3. For matches the owner confirms, append symmetric wiki-links (this note's **Related** ↔ matched note's **Related**).

Print:
```
Found 2 related notes in marketing/, 1 open idea matching. Link all? [y / pick]
```

### Step 7 — Write the file

1. Use `Templates/Knowledge Note Template.md` as the base. Fill:
   - Frontmatter: `date`, `category`, `source`, `source_url` (if provided), `source_author` (if provided), `tags`, `related_ideas`, `related_notes`.
   - **Core insight** + **Key points** + **How I can apply this** + any other sections you populated.
2. Write `Knowledge/{category}/{YYYY-MM-DD}-{slug}.md`.
3. If today's `Daily Notes/{today}.md` exists and has a **Captures → Knowledge** section, replace the matching capture line with a wiki-link to the new note.

### Step 8 — Confirm

```
Saved → Knowledge/marketing/2026-05-17-cold-dm-specific-observation.md
Category: marketing  (confirmed)
Linked: 2 notes, 1 open idea
Chunks: 4 H2 sections, all under 150 words/paragraph
Today's knowledge count: 3 / 5 target
```

If owner is below daily target, surface — same as `/knowledge-save`.

---

## Behavioral rules

1. **Always show the suggestion, never silent auto.** The owner must see the category reasoning. They can confirm in one keystroke, but the option to override matters.
2. **Application section is mandatory** — same as `/knowledge-save`. The AI can *propose*, but the owner confirms.
3. **9 categories, fixed.** Refuse new ones, even from the AI's own suggestion.
4. **Chunking convention is not optional.** Follow `.claude/rules/knowledge-chunking.md`. Future vector search (issue #18) depends on it.
5. **Under 60 seconds for a single short capture.** If a single capture takes longer, the friction is wrong — either drop a section or hand off to `/knowledge-save`.
6. **English only** (system requirement + language practice).
7. **Don't fetch URLs.** This skill only structures what the owner gives. Reel audio transcription was extracted to a separate project.

---

## Session tasks

```
TaskCreate: subject "Take content",              activeForm "Reading content..."
TaskCreate: subject "Suggest + confirm category", activeForm "Suggesting category..."
TaskCreate: subject "Title + slug",              activeForm "Naming the note..."
TaskCreate: subject "Structure for chunking",    activeForm "Structuring body..."
TaskCreate: subject "Confirm application",       activeForm "Confirming application..."
TaskCreate: subject "Auto-link related",         activeForm "Linking..."
TaskCreate: subject "Write file",                activeForm "Saving..."

TaskUpdate: Suggest, addBlockedBy: [Take content]
TaskUpdate: Title,   addBlockedBy: [Suggest]
TaskUpdate: Structure, addBlockedBy: [Title]
TaskUpdate: Confirm app, addBlockedBy: [Structure]
TaskUpdate: Auto-link,  addBlockedBy: [Confirm app]
TaskUpdate: Write,      addBlockedBy: [Auto-link]
```

---

## Integration

- `Templates/Knowledge Note Template.md` — same template `/knowledge-save` uses.
- `.claude/rules/knowledge-chunking.md` — chunking convention enforced here and in `/knowledge-save`.
- `Knowledge/{9 categories}/` — write destinations.
- `Ideas/{raw,validating}/` — auto-link target.
- `/daily evening` — chain target when knowledge habit is below pace (same nudge as `/knowledge-save`).
- `/weekly` — counts notes saved across both skills, flags `needs-application` tags from either.
- `/knowledge-search` — finds notes saved by either skill.
- *Phase 2 / issue #18:* the chunking convention here makes notes ready for pgvector embedding without re-processing.

---

*Layer 3 of vision-executor. Fast-capture sibling to `/knowledge-save`. See vault `CLAUDE.md` for the 3-layer framing.*
