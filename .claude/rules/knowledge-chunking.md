# Knowledge Chunking Conventions

These conventions apply to every note written to `Knowledge/`. Both `/knowledge-save` and `/knowledge-quick` follow them. Phase 2 / issue #18 (semantic search via Supabase pgvector) depends on them — notes that follow these rules can be cleanly chunked and embedded without re-processing.

## The chunking strategy

> Chunk by paragraph. Prepend the H2 heading to each chunk before embedding.

This is the strategy the future vector pipeline will use (per the original PRD). It means each H2 section becomes one or more chunks, and the heading provides semantic context for the embedding model.

## Rules

### 1. One semantic chunk = one H2 section

If you have two distinct ideas, give them two H2 headings. Don't bury distinct ideas under one heading. The H2 is the unit a future search query will hit.

❌ Bad:
```markdown
## Notes
A specific-observation hook works better than a compliment.
Also, follow-up timing matters — wait 48 hours, not 24.
```

✅ Good:
```markdown
## Hook formula — specific observation
A specific-observation hook works better than a compliment …

## Follow-up timing
Wait 48 hours, not 24 …
```

### 2. Paragraphs ≤ 150 words

A paragraph longer than ~150 words is doing too much — split at the natural seam. Most reels and short articles produce 50–100 word paragraphs naturally; that's the sweet spot for embedding.

### 3. Each H2 must be parseable on its own

When the future vector search returns a chunk, the user (and the LLM ranking results) will see the H2 heading + paragraph. If the paragraph references "this" or "the above" or "as mentioned" with no antecedent, the chunk is broken.

❌ Bad:
```markdown
## The trick
This is why it works.
```

✅ Good:
```markdown
## Why the specific-observation hook works
Generic compliments trigger spam filters mentally — recipients have seen
the pattern 1,000 times. A line about something specific to their account
breaks the pattern and signals real attention.
```

### 4. No orphan sentences

Single-sentence paragraphs are fine when intentional ("**Core insight:** *Always wait 48 hours.*"). Trailing sentences floating outside any H2 section are not — they won't end up in any chunk.

### 5. Standard sections (use as many as the note needs)

```markdown
## Core insight
(one sentence — the single thing worth remembering)

## Key points
(2–5 bullets, each a complete thought)

## How I can apply this
(mandatory — see vault CLAUDE.md rule #6)

## Quotes / examples
(optional, direct quotes or code snippets)

## Context I'm assuming
(optional — if this note relies on prior knowledge, name it)

## Related
(populated by auto-linking; wiki-links to other notes or open ideas)
```

Skip empty sections — don't leave headings with no content. An H2 with no body is a chunk pointing at nothing.

### 6. Frontmatter must include `category` and `tags`

The future vector pipeline will use `category` for hard filtering before semantic match. Notes missing this field get filtered out of search.

Required:
```yaml
---
date: YYYY-MM-DD
category: marketing            # one of the 9 fixed
tags: [hook-formulas, cold-outreach]
---
```

### 7. Don't paste raw transcripts in the body

If a source is a video / podcast and you have the transcript, put it under `## Quotes / examples` *trimmed to the relevant parts*, or leave it out. A 2,000-word transcript breaks chunking — the embedder loses the signal.

## Why this matters now

Today this only affects readability. Once semantic search lands (Phase 2 / issue #18), every note that violated these rules has to be re-processed or it returns garbage results. Following the convention from day one means the migration is "embed the existing files" with no rewrite.

## Both capture skills enforce this

- **`/knowledge-save`** — manual capture. The owner is responsible for following the rules; the skill prompts section-by-section so it happens naturally.
- **`/knowledge-quick`** — AI-driven capture. The skill is responsible for structuring the body correctly before writing. The owner only confirms the category and the application section.

Both end up with the same chunk-ready file.
