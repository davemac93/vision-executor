---
type: idea
status: raw          # raw | validating | validated | building | killed
created: {{date}}
last_updated: {{date}}
source_type:         # own-pain | customer-pain | market-signal | competitor-gap | conversation
source_detail:       # one line — who, where
related_knowledge: []
related_ideas: []
score:
  problem_clarity: null         # 1-5
  customer_specificity: null    # 1-5
  evidence_quality: null        # 1-5
  willingness_to_pay: null      # 1-5
  validation_plan: null         # 1-5
  total: null                   # 5-25
verdict:                        # validate-more | build | kill (set by /idea-validator)
---

# {{idea-slug}}

## Business Idea Capture

*Filled by `/business-idea` — 5 essentials. Coach mode, not investor mode. The full pressure test happens later in **Validator Sessions** when `/idea-validator` runs.*

### What it is (one sentence)



### Who it's for (specific persona)



### Problem it solves (the painful moment)



### What it does (the solution)



### How it makes money (revenue model)



### Anything else worth remembering



---

## The Idea (one sentence)

*Mirror of "What it is" above — kept so `/idea-validator` has a single canonical sentence to interrogate. Auto-filled by `/business-idea`.*

## Source — where did this come from?

*Be honest. Own pain? Customer pain? Something a competitor missed? A conversation? An external signal?*

If the only source is **own pain**, flag the Trukker/Selfly pattern: pain is necessary, not sufficient. Need ≥2 external sources before promoting out of `raw/`.

## Validator Sessions

### Session 1 — YYYY-MM-DD

| # | Question | Answer | Pushback / follow-up |
|---|----------|--------|----------------------|
| 1 | Problem — what specifically hurts? | | |
| 2 | Customer — name three real people | | |
| 3 | Evidence — what did they say? | | |
| 4 | Willingness to pay — what proof? | | |
| 5 | Alternatives — what do they do today? | | |
| 6 | Competitors — who already serves this? | | |
| 7 | Why now? | | |
| 8 | Why you? | | |
| 9 | Smallest validation test | | |
| 10 | What would change your mind? | | |

**Scores (1–5 each):**
- Problem clarity: _ /5
- Customer specificity: _ /5
- Evidence quality: _ /5
- Willingness to pay: _ /5
- Validation plan: _ /5
- **Total: _ /25**

**Verdict:** `validate-more` / `build` / `kill`

**Reasoning (one paragraph):**

---

## Evidence Log

*Append every external data point. DMs, interview notes, links, screenshots.*

- [YYYY-MM-DD] —

## Next Actions

*Concrete, dated, person-named. "Send 20 DMs to X by Friday." Not "do customer research."*

- [ ] [YYYY-MM-DD]

## Decision Log

*Every status change. Who decided. Why. What evidence supported it.*

| Date | From → To | Decided by | Why |
|------|-----------|------------|-----|
| YYYY-MM-DD | — → raw | self | initial capture |

---

## Related

- Knowledge notes: *(populated by `/knowledge-save` when new notes link in)*
- Other ideas: 

---

*Two skills write to this template: `/business-idea` fills **Business Idea Capture** + **Source**. `/idea-validator` appends to **Validator Sessions** and updates frontmatter score/verdict. Lifecycle: `Ideas/raw/` → `validating/` → `validated/` → `building/` (owner-decided) or `killed/`.*
