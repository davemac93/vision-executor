# Knowledge Base

This folder is **Module 3 — Knowledge Base**. Structured capture of insight from consumed content (reels, articles, podcasts, repos, talks) so it's retrievable instead of evaporating within days.

## The 9 Fixed Categories

These are the only allowed top-level buckets. Don't add new ones. If something doesn't fit, find the closest match — the friction is the point.

| Category | What goes here |
|---|---|
| `marketing/` | growth, sales, copywriting, DMs, funnels |
| `validation/` | PMF, user interviews, idea testing, willingness-to-pay |
| `ai-tools/` | prompting, agents, automation workflows |
| `coding/` | patterns, architecture, learning resources |
| `design/` | UI/UX, visual design, Figma |
| `business/` | pricing, revenue models, ops |
| `mindset/` | productivity, habits, mental models |
| `personal-branding/` | Instagram growth, content, storytelling |
| `ai-image-video/` | Midjourney, Runway, Higgsfield, Replicate |

## Source ≠ Category

`repository` is a **source tag**, not a category. A GitHub repo about marketing tactics belongs in `marketing/`, not in some generic "repository" bucket. The category is **what the content is about**, not **where it came from**.

## Note Format

Every note is one markdown file: `YYYY-MM-DD-topic-slug.md`.

Every note follows the same template (added by issue #11):

```yaml
---
date: YYYY-MM-DD
category: marketing | validation | ai-tools | ... (one of the 9)
source: instagram | tiktok | article | repo | podcast | book | talk
source_url: https://...
tags: []
status: active
---

# {Title}

## Core insight
*One sentence. The single thing worth remembering.*

## Key points
- ...
- ...

## How I can apply this
*Concrete. Not "be inspired" — something you'll do.*

## Related
- [[Other note]]
- [[Open idea this connects to]]
```

The **"How I can apply this"** section is mandatory. `/knowledge-save` will refuse to finish a note with it empty.

## Connected Skills

- `/knowledge-save` — guided capture into the right category.
- `/knowledge-search` — find notes by keyword or topic.
- `/knowledge-save` also auto-checks for connections to open ideas in `Ideas/` and links them.

## Why Fixed Categories

In 3 years, your current products may not exist. The category system has no product-specific buckets by design — knowledge must outlive any specific project. That's why there's no `trukker/` or `selfly/` or `[current-side-project]/` — only durable themes.

---

*Module 3 of vision-executor. See vault `CLAUDE.md` for the full system context.*
