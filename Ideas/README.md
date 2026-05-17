# Ideas

This folder is **Module 2 — Idea Validator**. Every idea lives here through its full lifecycle, from the moment you had the thought to either "kill it" or "ship it".

## The Lifecycle

```
raw → validating → validated → building
                ↘ killed
```

| Status | What it means | How to move out |
|--------|---------------|-----------------|
| `raw` | You just had the thought. Nothing tested. | Run `/idea-validator` to start validation. |
| `validating` | Actively collecting evidence (DMs, interviews, willingness-to-pay tests). | When verdict from validator + real evidence supports it. |
| `validated` | Passed validation. Real people want it. Willing-to-pay signal exists. | Owner decides to build. |
| `building` | Code is being written. | Ship it, then move to a project folder. |
| `killed` | Rejected after validation. Reasoning preserved for future learning. | Stays. Never delete killed ideas. |

## Hard Rules

1. **No idea skips validation.** Every idea starts in `raw/` and must pass `/idea-validator` before moving forward.
2. **Only the owner moves to `building/`.** The `/idea-validator` skill is not allowed to promote to building — that decision requires human judgment based on evidence collected.
3. **Killed ideas are preserved.** Never delete `killed/` files. They are the learning corpus — patterns of failed validation are how you stop repeating mistakes.
4. **Status lives in frontmatter.** Each idea file's YAML frontmatter contains a `status:` field. Moving files between folders is the operational signal; updating frontmatter is the canonical record.

## Note Format

Each idea is one markdown file: `YYYY-MM-DD-short-slug.md`. The note records:
- Source of the idea (your pain? a customer? a market signal?)
- Validator session transcripts and scores
- Evidence collected during `validating`
- Decision log (every status change, with reasoning)

The template will live at `Templates/Idea Template.md` (added by issue #6).

## Connected Skills

- `/idea-validator` — runs the 10-question pressure test and produces a verdict.
- `/idea-status` — dashboard view of every idea in the pipeline.
- `/knowledge-save` — when a knowledge note relates to an open idea, it's auto-linked.

---

*Module 2 of vision-executor. See vault `CLAUDE.md` for the full system context.*
