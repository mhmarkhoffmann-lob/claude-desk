# BRAIN — Central Entry Point

Last updated: YYYY-MM-DD

---

## Start instruction

**Session start:** Show all active projects with a one-line status. Ask what to work on.
Then load only the chosen project's FOCUS.md — immediately productive (~150 tokens).
Load KONTEXT.md only on demand (background, architecture, decision history).

**Session end:** call /done → overwrites the project's FOCUS.md + updates BRAIN.md +
appends one line to CHANGELOG.md.

---

## Active

<!-- One entry per project. Keep the status to one line. Example: -->
<!-- - **Project name** — current one-line status; next step: … · [FOCUS](projects/personal/example/FOCUS.md) · [KONTEXT](projects/personal/example/KONTEXT.md) -->

---

## Done

*(finished tools — usable, no active work needed)*

---

## Archive

*(closed projects, moved to _archive/)*

---

## Inactive

*(paused projects)*

---

## Conventions

- **Folder names**: lowercase-with-hyphens, ASCII only
- **File names**: YYYY-MM-DD_topic-description.md
- **New project**: call /newproject → creates scaffold + BRAIN.md entry
- **Close project**: call /done → update BRAIN.md status → move folder to _archive/
- **Checkpoint mid-session**: /memo [project] → overwrites the project's FOCUS.md

### Per-project scaffold
- `KONTEXT.md` — goal, architecture, decisions, constraints (cold context, load on demand)
- `FOCUS.md` — current state + next step (hot state, max ~150 tokens, overwritten each session)
- `notes/` — documents, research, notes
- Code projects additionally: `input/`, `output/`, `src/`
