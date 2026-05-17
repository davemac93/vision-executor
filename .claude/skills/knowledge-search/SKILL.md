---
name: knowledge-search
description: Vision Executor Module 3 — search knowledge notes by keyword and/or category. Greps Knowledge/, groups results by category with snippet + source. Zero dependencies, works in any vault. Phase 2 (issue #18) adds semantic search via Supabase pgvector — this skill is the keyword baseline.
allowed-tools: Read, Glob, Grep, Bash, TaskCreate, TaskUpdate
user-invocable: true
---

# /knowledge-search — Module 3 keyword search

Read-only. The keyword baseline. Phase 2 will layer semantic search on top (issue #18, triggered at 50+ notes); until then, this is how the owner queries their own knowledge.

## Invocation

```
/knowledge-search <query>
/knowledge-search <query> --category <name>
/knowledge-search <query> --tag <tag>
/knowledge-search --recent 7        # notes saved in last 7 days, any query
```

The query can be one or more terms. Multiple terms = match notes containing **any** of them; ranking favors notes containing all.

---

## What it does

### Step 1 — Validate category (if --category given)

If `--category` value isn't one of the 9 fixed categories, refuse:
> "Not a valid category. Pick one of: marketing | validation | ai-tools | coding | design | business | mindset | personal-branding | ai-image-video."

### Step 2 — Grep

Use `grep -ril` (case-insensitive, files-with-matches, recursive) scoped to `Knowledge/` (or `Knowledge/{category}/` if filtered):

```bash
grep -ril -E "({term1}|{term2}|{term3})" Knowledge/{category-or-empty}/ \
  | grep -v README.md
```

For each matched file:
- Read frontmatter (`category`, `source`, `date`, `tags`)
- Read **Core insight** section (single sentence)
- Find the line containing the query term with 1 line of context

### Step 3 — Rank

Score each match:
- +3 for query term in filename
- +2 for query term in **Core insight**
- +1 for each query term in body
- +1 if matches all query terms

Sort desc.

### Step 4 — Group by category, print

```
Knowledge search — "{query}"  ({total} matches in {n} categories)

marketing  (3)
  • 2026-05-12-cold-dm-hook-formula.md
    Core insight: "Open every DM with a specific observation, not a compliment."
    …line containing match…
  • 2026-04-30-funnel-debugging.md
    …

validation  (1)
  • 2026-05-08-mom-test-key-questions.md
    Core insight: "Ask about past behavior, not future intent."
    …

(0 matches in: ai-tools, coding, design, business, mindset, personal-branding, ai-image-video)
```

Show top 5 per category; if more, print `… +N more, run with --category {name} to see all`.

### Step 5 — Related ideas (always)

After the knowledge results, do **one extra grep** in `Ideas/{raw,validating}/*.md` for the same query. If any match, print:

```
Open ideas matching this query
  • Ideas/validating/2026-05-01-{slug}.md — "{idea title}"
```

This is the bridge: a knowledge search that surfaces a relevant open idea is the moment to run `/idea-validator` again or to add a wiki-link.

---

## Behavioral rules

1. **Read-only.** Never write. Never auto-link from this skill — that's `/knowledge-save`'s job.
2. **Always show "0 matches in: …" buckets.** Negative space is information — owner sees which categories are thin.
3. **Don't paginate silently.** If results exceed display, name the count and the next command to drill in.
4. **No semantic guessing.** Keyword search only. Save semantic for Phase 2 / issue #18 — it has different cost and latency.

---

## Session tasks

```
TaskCreate: subject "Validate args", activeForm "Validating..."
TaskCreate: subject "Grep Knowledge/", activeForm "Searching notes..."
TaskCreate: subject "Read snippets + rank", activeForm "Ranking matches..."
TaskCreate: subject "Grep Ideas/", activeForm "Checking open ideas..."
TaskCreate: subject "Render grouped results", activeForm "Rendering..."
```

---

## Integration

- `/knowledge-save` — what to run when a search returns sparse results in a category you expected to be thick.
- `/idea-validator` — chain target when an open idea match surfaces.
- *Phase 2 / issue #18:* this skill stays. A separate `/knowledge-ask` will add semantic Q&A via pgvector once notes ≥ 50.

---

*Module 3 of vision-executor. See vault `CLAUDE.md` for the full system context.*
