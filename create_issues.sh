#!/usr/bin/env bash
# vision-executor — create all 17 GitHub issues in dependency order
# Usage: GITHUB_TOKEN=your_pat bash create_issues.sh

set -euo pipefail

REPO="davemac93/vision-executor"
API="https://api.github.com/repos/${REPO}/issues"
TOKEN="${GITHUB_TOKEN:?Set GITHUB_TOKEN env var before running}"

create_issue() {
  local title="$1"
  local body="$2"
  local labels="$3"
  echo "Creating: $title"
  RESPONSE=$(curl -s -X POST "$API" \
    -H "Authorization: token $TOKEN" \
    -H "Accept: application/vnd.github+json" \
    -H "Content-Type: application/json" \
    -d "$(jq -n \
      --arg title "$title" \
      --arg body "$body" \
      --argjson labels "$(echo "$labels" | jq -R 'split(",")')" \
      '{title: $title, body: $body, labels: $labels}')")
  ISSUE_NUM=$(echo "$RESPONSE" | jq -r '.number')
  ISSUE_URL=$(echo "$RESPONSE" | jq -r '.html_url')
  echo "  → #${ISSUE_NUM}: ${ISSUE_URL}"
  echo "$ISSUE_NUM"
}

# Ensure jq is available
if ! command -v jq &>/dev/null; then
  echo "Error: jq is required. Install with: brew install jq"
  exit 1
fi

echo "============================================"
echo " Creating issues on: $REPO"
echo "============================================"

# ── Slice 0 ─────────────────────────────────────────────────────────────────
I0=$(create_issue \
  "Slice 0 — README + public project identity" \
  "## What to build

Write the public-facing README for the \`vision-executor\` repo. This is the front door for every person who finds the project.

The README must cover:
- The three problems the system solves: vision drift, building without validation, knowledge that disappears
- The three modules and how they connect: Vision Tracker, Idea Validator, Knowledge Base
- A clear cascade diagram: 3-year vision → yearly → monthly → weekly → daily
- Quickstart install steps (clone, run setup, open vault in Obsidian, run Claude Code)
- Skill command reference table (all slash commands)
- Vault folder structure diagram
- A \"Why this exists\" section that speaks to the target user: solo founders and engineers who build before they validate

Tone: direct, no fluff. The README should make someone think \"this is exactly what I need\" within 30 seconds of reading it.

## Acceptance criteria
- [ ] README covers all three problem statements from the PRD
- [ ] Cascade diagram is present and accurate
- [ ] All slash commands are listed with one-line descriptions
- [ ] Vault folder structure is shown
- [ ] Quickstart section works end-to-end for a new user
- [ ] No placeholder text or TODO sections

## Blocked by
None — can start immediately" \
  "afk,documentation")

# ── Slice 1 ─────────────────────────────────────────────────────────────────
I1=$(create_issue \
  "Slice 1 — Vault scaffold + CLAUDE.md" \
  "## What to build

Create the complete vault folder structure and a CLAUDE.md template that acts as the persistent AI context file for the system. Every Claude Code session reads CLAUDE.md first — it is the brain's memory.

Folder structure to create:
\`\`\`
Goals/
Daily Notes/
Ideas/
Knowledge/
  marketing/
  validation/
  ai-tools/
  coding/
  design/
  business/
  mindset/
  personal-branding/
  ai-image-video/
Templates/
Archives/
.claude/
  skills/
  agents/
  hooks/
  rules/
\`\`\`

CLAUDE.md must contain:
- Who the user is and their current starting point
- Their 3-year target
- The full vault structure reference
- The 3 modules and what each does
- Behavioral rules Claude must follow (e.g. always write in English, never move idea status to \"building\", push back on vague answers)
- Available slash commands

The file ships as a template with clear \`[CUSTOMIZE]\` markers so any user can fill in their own context. This is a HITL slice — the user must supply their real vision before the system works.

## Acceptance criteria
- [ ] All folders exist in the vault template
- [ ] CLAUDE.md covers all sections: identity, target, structure, modules, rules, commands
- [ ] Behavioral rules are explicit and complete
- [ ] Template markers are clear and well-commented
- [ ] A user can complete the CLAUDE.md in under 15 minutes

## Blocked by
None — can start immediately" \
  "hitl,foundation")

# ── Slice 2 ─────────────────────────────────────────────────────────────────
I2=$(create_issue \
  "Slice 2 — Personalized goal cascade files" \
  "## What to build

Create and populate the four goal files that form the vision cascade. These files are the source of truth that every other skill reads from.

Files:
- \`Goals/0-three-year-vision.md\` — life areas, 3-year vision statement, Year 1/2/3 milestones
- \`Goals/1-yearly-goals.md\` — annual theme, quarterly breakdown (Q1–Q4) with specific measurable outcomes, NOT-doing list
- \`Goals/2-monthly-goals.md\` — current month focus, must/should/nice-to-have, weekly milestones
- \`Goals/3-weekly-review.md\` — template for the weekly review note (used by \`/weekly\`)

All files ship as templates with \`[CUSTOMIZE]\` markers. The yearly goals file must include quarterly milestones because \`/monthly\` checks them automatically.

This is a HITL slice — real goals must come from the user, not be invented.

## Acceptance criteria
- [ ] All four goal files exist with correct naming
- [ ] Yearly goals file has Q1–Q4 breakdown with milestone placeholders
- [ ] Each file links to adjacent layers via Obsidian wiki-links
- [ ] Files follow the naming convention from the PRD (\`Goals/0-three-year-vision.md\` etc.)
- [ ] A user can fill in all four files in under 30 minutes

## Blocked by
#${I1}" \
  "hitl,foundation")

# ── Slice 3 ─────────────────────────────────────────────────────────────────
I3=$(create_issue \
  "Slice 3 — Install + enhance \`/daily\` skill" \
  "## What to build

Install the \`/daily\` skill from the upstream template and add three PRD-specific behaviours that make it personal and accountable.

The base skill handles: creating \`Daily Notes/YYYY-MM-DD.md\`, pulling the ONE Big Thing from the weekly review, surfacing project next-actions, morning/evening routines.

Enhancements to add on top:

**1. 1h building + 1h personal branding tracker**
Evening session asks: \"Did you spend 1h building today? Did you spend 1h on personal branding?\" Records as checkboxes in the daily note. Flags if either is missed — not harshly, but clearly.

**2. Code learning prompt**
Evening session asks: \"What's one thing you learned about code today?\" Saves the answer to a dedicated section in the daily note. Target: improve code-reading ability from 5–6/10 to 8/10 over time.

**3. Instagram follower check**
Evening session asks for today's follower count. Stores it in the daily note frontmatter. Compares against the quarterly target from \`Goals/1-yearly-goals.md\` and shows whether the user is on pace or behind.

## Acceptance criteria
- [ ] \`/daily\` creates a correctly formatted daily note with date
- [ ] Morning session surfaces ONE Big Thing and project next-actions
- [ ] Evening session asks all three enhancement prompts
- [ ] 1h building + 1h branding are recorded as checkboxes
- [ ] Code learning entry is saved in the note
- [ ] Instagram follower count is stored in frontmatter and compared to quarterly target
- [ ] The full evening routine takes under 5 minutes

## Blocked by
#${I2}" \
  "afk,vision-tracker")

# ── Slice 4 ─────────────────────────────────────────────────────────────────
I4=$(create_issue \
  "Slice 4 — Install + enhance \`/weekly\` and \`/monthly\` skills" \
  "## What to build

Install \`/weekly\` and \`/monthly\` from the upstream template and add vision-executor-specific enhancements.

**\`/weekly\` enhancements:**
- Knowledge note count: reads \`Knowledge/**/\` and counts notes saved in the past 7 days, broken down by category. Shows a nudge if count is 0.
- Instagram follower trend: reads follower counts from the week's daily note frontmatter, calculates weekly delta, compares to quarterly target pace.
- Reads all daily notes from the past 7 days automatically — no manual input needed.
- Sets the ONE Big Thing for next week.

**\`/monthly\` enhancements:**
- Rolls up all weekly reviews from the month.
- Checks quarterly milestones from \`Goals/1-yearly-goals.md\` and marks each as on-track / at-risk / missed.
- Surfaces any goal with no recent activity (14+ days).

Both skills save their output as dated files in \`Goals/\`.

## Acceptance criteria
- [ ] \`/weekly\` reads all daily notes from the past 7 days
- [ ] \`/weekly\` outputs knowledge note count by category
- [ ] \`/weekly\` shows Instagram follower delta and quarterly pace
- [ ] \`/monthly\` rolls up all weekly reviews from the month
- [ ] \`/monthly\` checks quarterly milestones and flags at-risk ones
- [ ] Both skills save output as dated markdown files

## Blocked by
#${I3}" \
  "afk,vision-tracker")

# ── Slice 5 ─────────────────────────────────────────────────────────────────
I5=$(create_issue \
  "Slice 5 — Idea lifecycle schema + \`/Ideas/\` folder structure" \
  "## What to build

Define the data layer for the Idea Validator module. Every idea that enters the system gets its own markdown file with a strict frontmatter schema that Claude reads and updates throughout the lifecycle.

**Frontmatter schema:**
\`\`\`yaml
---
title: \"Idea name\"
status: raw # raw | validating | validated | killed | building
created: YYYY-MM-DD
last_updated: YYYY-MM-DD
score: null # filled by /idea-validator scoring step
verdict: null # validate-more | build | kill
next_action: null # concrete next step
source: \"personal-pain | external-observation | multiple-sources\"
decision_log: []
---
\`\`\`

**Lifecycle:**
\`\`\`
raw → validating → validated → building
              ↘ killed
\`\`\`

Only the user can move status to \`building\`. Claude can move to \`validating\`, \`validated\`, or \`killed\` based on the validator output. Every status change must be logged in \`decision_log\` with a date and reason.

Create the \`/Ideas/\` folder and an example idea note showing the full schema.

## Acceptance criteria
- [ ] Frontmatter schema is defined and documented
- [ ] All five statuses are defined with clear transition rules
- [ ] Claude is explicitly blocked from setting status to \`building\`
- [ ] Decision log captures every status change with date and reason
- [ ] Example idea note exists showing a complete schema
- [ ] \`/Ideas/\` folder exists in the vault template

## Blocked by
#${I1}" \
  "afk,idea-validator")

# ── Slice 6 ─────────────────────────────────────────────────────────────────
I6=$(create_issue \
  "Slice 6 — \`/idea-validator\` — 10-question investor interrogation" \
  "## What to build

Build the questioning engine of the \`/idea-validator\` skill. This is the core of Module 2. It must feel like being in a room with a skeptical investor who has seen a hundred founders pitch the same idea.

**Behaviour:**
- Asks one question at a time. Never two at once.
- Waits for an answer before moving to the next question.
- Pushes back on vague answers: \"That's a guess, not evidence. What specific person told you this, and what exactly did they say?\"
- Never accepts \"people like me\" or \"I had this problem\" as sufficient customer evidence.

**The 10 questions (in order):**
1. What is the exact problem, and who has it right now — not \"people like me\", but a specific type of person you can name?
2. How do they currently solve this problem? What do they use today?
3. Why is that solution bad enough that they would pay to switch?
4. How do you know this? What is the evidence — conversations, data, behaviour?
5. How many people have you talked to who are not your friends or family?
6. What is your unfair advantage in this space?
7. Who already competes here? (Flag: no competitors often means no market.)
8. How does this idea connect to your actual skills and network?
9. What would make you kill this idea? What evidence would change your mind?
10. If you couldn't write a single line of code, how would you validate this in the next 7 days?

**Flags to trigger automatically:**
- If the idea source is personal pain only → flag: \"This came only from your own experience. That is how Trukker and Selfly started. What external evidence do you have?\"
- If no competitors are named → flag: \"No competitors usually means no market, not opportunity. Who is this person solving this problem with today?\"
- At any point → remind: \"Building is not the problem. Selling is. Validation must happen before code.\"

## Acceptance criteria
- [ ] Questions are asked strictly one at a time
- [ ] Vague answers trigger a pushback response before moving on
- [ ] Personal-pain-only flag triggers correctly
- [ ] No-competitor flag triggers correctly
- [ ] Building-vs-selling reminder appears at least once per session
- [ ] All 10 questions are covered before moving to scoring

## Blocked by
#${I5}" \
  "afk,idea-validator")

# ── Slice 7 ─────────────────────────────────────────────────────────────────
I7=$(create_issue \
  "Slice 7 — \`/idea-validator\` — 5-dimension scoring + verdict" \
  "## What to build

After the 10-question interrogation completes, score the idea across five dimensions and deliver a clear verdict.

**Scoring dimensions (0–4 each, max 20):**
1. Problem clarity — Is the problem specific and painful enough?
2. Customer specificity — Can you name exactly who has this problem?
3. Evidence quality — Is the evidence from real conversations, not assumptions?
4. Willingness to pay — Is there signal that someone would pay, and how much?
5. Validation plan — Does the next step involve talking to people, not building?

**Score interpretation:**
- 0–8: Kill it. The idea is not ready.
- 9–12: Significant gaps. Go back and collect more evidence.
- 13–16: Promising. Validate more — specific actions required before building.
- 17–20: Strong signal. Consider building a minimal test (not a product).

**Verdict options:** \`validate-more\` / \`build\` / \`kill\`

After scoring:
- Write the score and verdict to the idea note frontmatter.
- Update idea status: \`validating\` (if validate-more), \`validated\` (if build), \`killed\` (if kill).
- Log the decision with date and reasoning in \`decision_log\`.
- Claude must never set status to \`building\`.

## Acceptance criteria
- [ ] All five dimensions are scored independently
- [ ] Score is calculated and displayed correctly
- [ ] Verdict matches the score band
- [ ] Idea note frontmatter is updated with score and verdict
- [ ] Status transitions are correct per the lifecycle schema
- [ ] Decision log entry is written with date and reasoning
- [ ] Claude cannot set status to \`building\` under any circumstance

## Blocked by
#${I6}" \
  "afk,idea-validator")

# ── Slice 8 ─────────────────────────────────────────────────────────────────
I8=$(create_issue \
  "Slice 8 — \`/idea-validator\` — concrete next actions generator" \
  "## What to build

The final step of \`/idea-validator\`. After scoring, generate concrete next actions that are specific and immediately actionable — not generic advice.

**Behaviour by verdict:**

\`validate-more\` (score 9–16):
Generate 3 specific actions based on the weakest scoring dimensions. Examples of the required specificity:
- \"Send 20 DMs to independent logistics dispatchers on LinkedIn. Ask: how do you currently track driver availability?\"
- \"Find 5 competitors on Product Hunt. Read every 1-star review. What do users hate most?\"
- \"Post in 2 relevant Facebook groups asking if anyone struggles with [exact problem]. Do not pitch — only ask.\"

\`kill\`:
Generate 1 action: what would need to be true for this idea to be worth revisiting. Save to decision log.

\`build\`:
Generate 3 actions that constitute the minimum validation test before writing code. These must involve real people and money, not prototypes.

**Saved to idea note:**
- \`next_action\` frontmatter field: the single most important next step
- A \`## Next Actions\` section in the note body with the full list

## Acceptance criteria
- [ ] Next actions are specific, not generic (include who to contact, what to ask, where to find them)
- [ ] Actions map to the weakest scoring dimensions
- [ ] \`next_action\` frontmatter field is populated
- [ ] \`## Next Actions\` section is written into the idea note body
- [ ] Kill verdict produces a \"what would need to be true\" reflection
- [ ] Build verdict produces actions involving real people and money, not prototypes

## Blocked by
#${I7}" \
  "afk,idea-validator")

# ── Slice 9 ─────────────────────────────────────────────────────────────────
I9=$(create_issue \
  "Slice 9 — \`/idea-status\` dashboard" \
  "## What to build

A command that gives an instant snapshot of every idea in the system and flags ones that are going stale.

**What it does:**
- Reads all \`.md\` files in \`/Ideas/\`
- Renders a markdown table: idea name | status | score | verdict | last updated | days since last update
- Flags any idea in \`validating\` status that has not been updated in 7+ days with a warning: \"This idea has been validating for N days with no movement. Either take the next action or kill it.\"
- Flags any idea with a \`next_action\` that has not been completed (no log entry after it was set)

This is the anti-abandonment mechanism. Ideas should not silently die by inaction — they should be explicitly killed or advanced.

## Acceptance criteria
- [ ] Reads all idea notes from \`/Ideas/\`
- [ ] Renders a complete status table
- [ ] Stale validating ideas (7+ days) are flagged with a warning
- [ ] Unactioned \`next_action\` items are highlighted
- [ ] Output is readable in both terminal and Obsidian

## Blocked by
#${I5}" \
  "afk,idea-validator")

# ── Slice 10 ─────────────────────────────────────────────────────────────────
I10=$(create_issue \
  "Slice 10 — Knowledge base folder structure + note template" \
  "## What to build

Create the physical structure and content standard for Module 3. The Knowledge Base must be evergreen — it must outlive any specific product or project.

**9 category folders (fixed, no exceptions):**
\`\`\`
Knowledge/
  marketing/       # growth, sales, copywriting, DMs, funnels
  validation/      # PMF, user interviews, idea testing
  ai-tools/        # prompting, agents, automation workflows
  coding/          # patterns, architecture, learning resources
  design/          # UI/UX, visual design, Figma
  business/        # pricing, revenue models, ops
  mindset/         # productivity, habits, mental models
  personal-branding/ # Instagram growth, content, storytelling
  ai-image-video/  # Midjourney, Runway, Higgsfield, Replicate
\`\`\`

\`repository\` is a source tag, not a category. A GitHub repo about marketing goes in \`marketing/\`, not a generic bucket.

**Knowledge note template:**
\`\`\`markdown
---
date: YYYY-MM-DD
category: [one of the 9]
source: [url | book | reel | podcast | repository | conversation]
source_type: [article | video | reel | book | repo | talk]
tags: []
---

# [Topic slug]

## Core Insight
[The single most important idea from this source. One sentence.]

## Key Points
-
-
-

## How I Can Apply This
[Specific, actionable application. Cannot be left empty.]

## Links
- Related notes: [[]]
- Related ideas: [[]]

---
*Raw transcript or notes (if applicable):*
\`\`\`

Note naming: \`YYYY-MM-DD-topic-slug.md\`

## Acceptance criteria
- [ ] All 9 category folders exist
- [ ] Note template exists at \`Templates/Knowledge Note.md\`
- [ ] \`repository\` is documented as a source type, not a category
- [ ] Note naming convention is documented
- [ ] An example note exists in at least one category
- [ ] No product-specific categories exist (no Trukker, no Selfly)

## Blocked by
#${I1}" \
  "afk,knowledge-base")

# ── Slice 11 ─────────────────────────────────────────────────────────────────
I11=$(create_issue \
  "Slice 11 — \`/knowledge-save\` — guided capture flow" \
  "## What to build

The main daily-use command for Module 3. Capturing a knowledge note must take under 5 minutes. If it takes longer, people stop doing it.

**Flow:**
1. Ask: \"What's the source? (paste URL, book title, or describe it)\"
2. Ask: \"What's the core insight — the single most important idea?\"
3. Suggest a category based on the content. Ask the user to confirm or correct.
4. Ask: \"What are 2–3 key points?\"
5. Ask: \"How specifically will you apply this?\" — Claude must not accept vague answers like \"good to know\" or \"will think about it\". Push until the answer is actionable.
6. Create the note in the correct category folder using the template.
7. Name the file \`YYYY-MM-DD-topic-slug.md\` automatically.

**Anti-patterns Claude must prevent:**
- Leaving \"How I Can Apply This\" empty or vague
- Filing a note in the wrong category without flagging
- Creating duplicate notes on the same topic (check for existing notes first)

## Acceptance criteria
- [ ] Full guided flow completes in under 5 minutes
- [ ] \"How I can apply this\" cannot be left vague — Claude pushes back
- [ ] Note is saved to the correct category folder automatically
- [ ] File is named with the \`YYYY-MM-DD-topic-slug.md\` convention
- [ ] Duplicate detection warns before saving
- [ ] Note follows the template exactly — no missing sections

## Blocked by
#${I10}" \
  "afk,knowledge-base")

# ── Slice 12 ─────────────────────────────────────────────────────────────────
I12=$(create_issue \
  "Slice 12 — \`/knowledge-save\` — auto-linking to existing notes and open ideas" \
  "## What to build

After saving a knowledge note, Claude automatically scans the vault to build connections. This is what turns a write-only archive into a knowledge graph.

**Two linking behaviours:**

**1. Note-to-note linking**
After saving, grep across all existing knowledge notes for shared topics, keywords, and categories. If matches are found, suggest Obsidian wiki-links and add them to the new note's \`## Links\` section. Show the user: \"This note connects to: [[2025-03-10-cold-outreach-scripts]] — want to link them?\"

**2. Note-to-idea linking**
After saving, read all \`/Ideas/\` files. If the new note is relevant to an open idea (status: raw, validating, or validated), suggest linking and add the reference to both the note and the idea file's body.

Both steps are suggestions, not automatic writes. The user confirms before any link is added.

## Acceptance criteria
- [ ] After saving, existing notes are scanned for related content
- [ ] Related notes are surfaced as link suggestions with file names
- [ ] After saving, open ideas are scanned for relevance
- [ ] Relevant idea connections are surfaced as suggestions
- [ ] Links are only written after user confirmation
- [ ] Both the note and the idea file are updated when a connection is confirmed

## Blocked by
#${I11}" \
  "afk,knowledge-base")

# ── Slice 13 ─────────────────────────────────────────────────────────────────
I13=$(create_issue \
  "Slice 13 — Daily knowledge habit integration" \
  "## What to build

The most important retention mechanic in the system. Knowledge capture must become part of the daily ritual — not something people do occasionally when they remember.

**Add to \`/daily\` morning session:**
\"What's one thing you want to learn or capture today?\" The answer is saved as a \"learning intention\" in the daily note. It primes the user to notice relevant content during the day.

**Add to \`/daily\` evening session:**
\"Did you save a knowledge note today?\"
- If yes: \"Great. What category?\" (logs it, used by weekly count)
- If no: \"What's one insight from today — something you read, watched, or realized — that's worth keeping?\" If the user gives an answer, immediately launch the \`/knowledge-save\` flow inline. If they skip, log it as a missed capture opportunity.

The goal: zero-friction knowledge capture embedded in something the user already does every day. The evening check takes 60 seconds or less.

## Acceptance criteria
- [ ] Morning session includes a learning intention prompt
- [ ] Learning intention is saved in the daily note
- [ ] Evening session asks about knowledge capture
- [ ] A \"yes\" response logs the category
- [ ] A \"no\" response triggers an inline knowledge capture opportunity
- [ ] The inline capture launches \`/knowledge-save\` flow without leaving the daily session
- [ ] The full knowledge check adds no more than 60 seconds to the evening routine

## Blocked by
#${I3}, #${I11}" \
  "afk,knowledge-base,habit-loop")

# ── Slice 14 ─────────────────────────────────────────────────────────────────
I14=$(create_issue \
  "Slice 14 — Weekly knowledge digest + nudge system" \
  "## What to build

Add a knowledge accountability layer to \`/weekly\` that makes the capture habit visible and creates gentle but real pressure to maintain it.

**Add to \`/weekly\` output:**

**Knowledge digest section:**
- Total notes saved this week: N
- Breakdown by category (e.g. marketing: 2, coding: 1, mindset: 0)
- Most-connected note (most links to other notes or ideas)
- Streak: consecutive weeks with at least 1 knowledge note saved

**Nudge logic:**
- 0 notes this week → hard nudge: \"You saved no knowledge notes this week. You consumed content — it's already fading. What's one insight worth keeping before this review ends?\" Offer to launch \`/knowledge-save\` inline.
- 1–2 notes → soft encouragement: \"Good start. The system works better with 3–5 notes per week.\"
- 3+ notes → positive reinforcement: \"Strong week for the knowledge base. Keep it up.\"

The streak counter is the key gamification hook. Losing a streak hurts enough to maintain the habit.

## Acceptance criteria
- [ ] Weekly review includes a knowledge digest section
- [ ] Note count is accurate (reads actual files from the past 7 days)
- [ ] Category breakdown is shown
- [ ] Consecutive-week streak is tracked and displayed
- [ ] 0-note week triggers a hard nudge with inline capture offer
- [ ] Nudge language is direct, not passive

## Blocked by
#${I4}, #${I11}" \
  "afk,knowledge-base,habit-loop")

# ── Slice 15 ─────────────────────────────────────────────────────────────────
I15=$(create_issue \
  "Slice 15 — \`/knowledge-search\` — find notes by keyword or topic" \
  "## What to build

A search command that makes the knowledge base actively useful — not just a place to write things that are never read again.

**Phase 1 implementation (grep-based, no vector search required):**

The user asks: \"What do my notes say about cold outreach?\" or \"Find everything I've saved about validation.\"

Claude:
1. Runs a keyword search across all \`Knowledge/**/\*.md\` files
2. Reads the matching notes
3. Synthesizes a response from the user's own content: \"Based on your notes, here's what you've captured about cold outreach...\"
4. Lists the source notes with links so the user can read the originals

**Also supports:**
- Category browse: \"Show me everything in the \`marketing\` category\"
- Recent capture: \"What did I save this week?\"
- Idea research: \"What knowledge notes are linked to my [idea name] idea?\"

This is the payoff for the capture habit. The knowledge base becomes a resource the user actually returns to.

## Acceptance criteria
- [ ] Keyword search works across all Knowledge category folders
- [ ] Results are synthesized into a readable answer, not just a file list
- [ ] Source notes are listed with Obsidian links
- [ ] Category browse works
- [ ] Recent capture query works (past 7 days)
- [ ] Idea-linked notes query works

## Blocked by
#${I11}" \
  "afk,knowledge-base")

# ── Slice 16 ─────────────────────────────────────────────────────────────────
I16=$(create_issue \
  "Slice 16 — Reel audio summarizer (Phase 2)" \
  "## What to build

Extend \`/knowledge-save\` to accept Instagram and TikTok URLs and automatically transcribe them into knowledge notes. The goal: capturing a reel takes under 60 seconds.

**Pipeline:**
1. User pastes a URL into \`/knowledge-save\`
2. Claude detects it is a video URL
3. \`yt-dlp\` extracts the audio (run via bash)
4. OpenAI Whisper API transcribes the audio to text
5. Claude formats the transcript into the knowledge note template: identifies the core insight, key points, and suggests a category
6. User reviews the generated note and confirms or edits before saving
7. Raw transcript is stored at the bottom of the note under a collapsed section

**Dependencies:**
- \`yt-dlp\` installed via homebrew (\`brew install yt-dlp\`)
- \`OPENAI_API_KEY\` set in environment

The pipeline runs entirely inside the \`/knowledge-save\` skill via bash commands. No separate script file.

## Acceptance criteria
- [ ] URL is detected automatically (no manual flag needed)
- [ ] \`yt-dlp\` extracts audio without user intervention
- [ ] Whisper API transcribes the audio correctly
- [ ] Claude formats the transcript into the knowledge note template
- [ ] User reviews and confirms before the note is saved
- [ ] Raw transcript is stored at the bottom of the note
- [ ] Full flow completes in under 60 seconds
- [ ] Setup instructions document the two dependencies clearly

## Blocked by
#${I11}" \
  "afk,knowledge-base,phase-2")

# ── Slice 17 ─────────────────────────────────────────────────────────────────
I17=$(create_issue \
  "Slice 17 — Vector search via Supabase pgvector (Phase 3, deferred)" \
  "## What to build

Replace grep-based search with semantic search once the knowledge base reaches 50+ notes. At that scale, keyword search misses too much.

**Stack:**
- Supabase (already connected) with pgvector extension enabled
- OpenAI \`text-embedding-3-small\` for embeddings
- Chunking strategy: by paragraph, with heading context prepended to each chunk

**What this enables:**
- Ask Claude \"what do my notes say about validating SaaS ideas?\" and get a synthesized answer that pulls from semantically related notes, not just keyword matches
- Surface notes that are thematically related even if they use different terminology

**Nightly sync:**
A scheduled task re-embeds any new or changed notes so the vector database stays current without manual effort.

**Trigger condition:**
Do not build this until the Knowledge Base contains 50+ notes. Semantic search is not useful at small scale.

## Acceptance criteria
- [ ] pgvector extension is enabled in the connected Supabase project
- [ ] All knowledge notes are embedded on first run
- [ ] Nightly sync re-embeds new and changed notes only (not full re-index)
- [ ] \`/knowledge-search\` uses vector similarity when 50+ notes exist, grep otherwise
- [ ] Semantic queries return synthesized answers citing source notes
- [ ] Setup is documented including the 50-note trigger condition

## Blocked by
#${I15} (must reach 50-note milestone first)" \
  "afk,knowledge-base,phase-3")

echo ""
echo "============================================"
echo " All 17 issues created successfully!"
echo " View them at: https://github.com/${REPO}/issues"
echo "============================================"
