# vision-executor — Roadmap

> **Three problems. Three modules. One daily system.**
> Track all implementation issues here. Each issue is a vertical slice — independently demoable, independently mergeable.

---

## The Three Problems This Solves

| # | Problem | Module |
|---|---------|--------|
| 1 | **Vision drift** — goals exist but daily actions don't connect to them | Vision Tracker |
| 2 | **Building without validation** — ideas go straight to code without evidence | Idea Validator |
| 3 | **Knowledge that disappears** — content consumed is never captured or retrieved | Knowledge Base |

---

## Issue Index

### Foundation

| Issue | Title | Type | Status | Blocked by |
|-------|-------|------|--------|------------|
| [#1](https://github.com/davemac93/vision-executor/issues/1) | README + public project identity | AFK | Open | — |
| [#2](https://github.com/davemac93/vision-executor/issues/2) | Vault scaffold + CLAUDE.md | HITL | Open | — |
| [#3](https://github.com/davemac93/vision-executor/issues/3) | Personalized goal cascade files | HITL | Open | #2 |

---

### Module 1 — Vision Tracker

| Issue | Title | Type | Status | Blocked by |
|-------|-------|------|--------|------------|
| [#4](https://github.com/davemac93/vision-executor/issues/4) | Install + enhance `/daily` skill | AFK | Open | #3 |
| [#5](https://github.com/davemac93/vision-executor/issues/5) | Install + enhance `/weekly` and `/monthly` skills | AFK | Open | #4 |

---

### Module 2 — Idea Validator (Building Without Validation)

| Issue | Title | Type | Status | Blocked by |
|-------|-------|------|--------|------------|
| [#6](https://github.com/davemac93/vision-executor/issues/6) | Idea lifecycle schema + `/Ideas/` folder structure | AFK | Open | #2 |
| [#7](https://github.com/davemac93/vision-executor/issues/7) | `/idea-validator` — 10-question investor interrogation | AFK | Open | #6 |
| [#8](https://github.com/davemac93/vision-executor/issues/8) | `/idea-validator` — 5-dimension scoring + verdict | AFK | Open | #7 |
| [#9](https://github.com/davemac93/vision-executor/issues/9) | `/idea-validator` — concrete next actions generator | AFK | Open | #8 |
| [#10](https://github.com/davemac93/vision-executor/issues/10) | `/idea-status` dashboard | AFK | Open | #6 |

---

### Module 3 — Knowledge Base (Knowledge That Disappears)

| Issue | Title | Type | Status | Blocked by |
|-------|-------|------|--------|------------|
| [#11](https://github.com/davemac93/vision-executor/issues/11) | Knowledge base folder structure + note template | AFK | Open | #2 |
| [#12](https://github.com/davemac93/vision-executor/issues/12) | `/knowledge-save` — guided capture flow | AFK | Open | #11 |
| [#13](https://github.com/davemac93/vision-executor/issues/13) | `/knowledge-save` — auto-linking to existing notes and open ideas | AFK | Open | #12 |
| [#14](https://github.com/davemac93/vision-executor/issues/14) | Daily knowledge habit integration | AFK | Open | #4, #12 |
| [#15](https://github.com/davemac93/vision-executor/issues/15) | Weekly knowledge digest + nudge system | AFK | Open | #5, #12 |
| [#16](https://github.com/davemac93/vision-executor/issues/16) | `/knowledge-search` — find notes by keyword or topic | AFK | Open | #12 |

---

### Phase 2 — Vector Search (Deferred: build after 50+ knowledge notes)

| Issue | Title | Type | Status | Blocked by |
|-------|-------|------|--------|------------|
| [#18](https://github.com/davemac93/vision-executor/issues/18) | Vector search via Supabase pgvector (Phase 2) | AFK | Open | #16 + 50-note milestone |

> Reel audio summarizer (formerly Phase 2 / issue #17) has been extracted to a **separate project**. It no longer lives in this roadmap. The original PRD note on it: *"has potential as an open source project. It should go through `/idea-validator` before any work begins."*

---

## Dependency Graph

```
#1 README ──────────────────────────────────────────── (no blockers)
#2 Vault scaffold ───────────────────────────────────── (no blockers)
  └── #3 Goal cascade files (HITL)
        └── #4 /daily skill
              └── #5 /weekly + /monthly skills
                    └── #15 Weekly knowledge digest
  └── #6 Idea lifecycle schema
        └── #7 10-question interrogation
              └── #8 Scoring + verdict
                    └── #9 Next actions generator
        └── #10 /idea-status dashboard
  └── #11 KB structure + template
        └── #12 /knowledge-save capture flow
              └── #13 Auto-linking
              └── #14 Daily habit integration ◄── also needs #4
              └── #15 Weekly digest ◄──────────── also needs #5
              └── #16 /knowledge-search
                    └── #18 Vector search (Phase 2)

(#17 Reel summarizer — extracted to a separate project, no longer tracked here)
```

---

## What to build first

Start here — these two have no blockers and unblock everything else:

1. **[#1](https://github.com/davemac93/vision-executor/issues/1) README** — write the public-facing project identity
2. **[#2](https://github.com/davemac93/vision-executor/issues/2) Vault scaffold + CLAUDE.md** — the foundation every other issue builds on

Both HITL issues (#2 and #3) require your real personal context — your vision, your targets, your starting point. Nothing else works until those are filled in.

---

## Issue type key

| Type | Meaning |
|------|---------|
| **HITL** | Human-in-the-loop — requires your input/decisions before it can be completed |
| **AFK** | Can be fully implemented by Claude without human interaction mid-task |

---

*Last updated: 2026-05-16 · [View all issues on GitHub](https://github.com/davemac93/vision-executor/issues)*
