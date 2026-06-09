---
name: last
description: >
  Session start: shows what ran last and all active projects. Loads the last project's
  FOCUS.md — ready to act immediately.
  Trigger on: "/last", "what did we do last?", "continue", "session start",
  "where were we?", "weitermachen", "wo waren wir".
---

# Last Session — Session Start

Base path for all files below: `{{BRAIN_ROOT}}` (set by install.sh).

## Steps

### Step 1: Find the last project from CHANGELOG

Read `{{BRAIN_ROOT}}/CHANGELOG.md` and take the newest entry — derive the last active project from it.

### Step 2: Load that project's FOCUS.md

Resolve the path dynamically (do not hardcode a project list):
- List directories under `{{BRAIN_ROOT}}/projects/*/` and match the project name from the
  changelog entry against folder names.
- Read `{{BRAIN_ROOT}}/projects/<category>/<project>/FOCUS.md`.

### Step 3: Output FOCUS.md

Print the full FOCUS.md content — no comment, no intro. Then a divider: `---`

### Step 4: Read BRAIN.md and list all active projects

Read `{{BRAIN_ROOT}}/BRAIN.md`. List every project under "Active".
Format per project: **Name** — one-line status (verbatim from BRAIN.md, do not interpret).

### Step 5: Closing question

**"What do you want to work on — continue with [last project] or pick another?"**

---

## Rules
- FOCUS.md: no comment, no intro — output exactly as written
- If no FOCUS.md exists: print the project status from BRAIN.md and tell the user
- Projects: active only, no inactive or archived
- A single follow-up question at the end
