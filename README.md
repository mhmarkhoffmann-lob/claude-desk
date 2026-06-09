# claude-desk

The missing **project-portfolio layer** for [Claude Code](https://claude.com/claude-code).
Manage and resume a dozen parallel projects without mixing them up.

Most memory tools for Claude Code are *per-repo*: they remember one project, automatically.
That's not the problem if you're juggling many. The problem is **switching**: which projects are
live, where each one stands, and picking any of them back up instantly — code and non-code alike.

This is a thin, dependency-free layer that gives you a portfolio index and four slash commands
to move between projects without losing the thread.

## How it works

- **`BRAIN.md` — the portfolio index.** Every active project, one line of status each. The map.
- **`FOCUS.md` — per-project resume point (~150 tokens).** Where a project is *right now* and the
  one next step. Loaded when you open that project, so resuming costs almost nothing.
- **`KONTEXT.md` — deep context.** Architecture, decisions, history. Loaded *only when you ask*.

`/last` reads the index and drops you back into the last project you touched — across the whole
portfolio, not just the current folder. Switch projects with one command; nothing bleeds between them.

This isn't another auto-capturing memory store (there are great ones — [claude-mem](https://github.com/thedotmack/claude-mem),
[claude-remember](https://github.com/Digital-Process-Tools/claude-remember)). It's the layer
*above* a single project: the one that tracks the whole desk.

## The four lifecycle skills

| Command       | What it does |
|---------------|--------------|
| `/last`       | Session start. Loads the last project's `FOCUS.md`, lists all active projects, asks what to work on. |
| `/memo`       | Mid-session checkpoint. Overwrites a project's `FOCUS.md` with the current state before you switch. |
| `/newproject` | Scaffolds a new project (`KONTEXT.md` + `MEMORY.md` + `notes/`) and registers it in `BRAIN.md`. |
| `/done`       | Session close. Rewrites touched `FOCUS.md` files, updates `BRAIN.md`, appends one line to `CHANGELOG.md`. |

Project paths are resolved **dynamically** (by scanning your `projects/` folder), so the skills
never carry a hardcoded project list that rots over time.

## Install

```bash
git clone https://github.com/mhmarkhoffmann-lob/claude-desk.git
cd claude-desk
./install.sh            # asks where your brain should live (default: ~/brain)
```

The installer:
- scaffolds your brain root (`BRAIN.md`, `CHANGELOG.md`, `projects/`, `_archive/`),
- installs the four skills into `~/.claude/skills/` with your brain path baked in,
- never overwrites existing files.

Then tell Claude where the brain is — add one line to your `~/.claude/CLAUDE.md`:

```markdown
## Brain
BRAIN_ROOT: /Users/you/brain
On session start, follow BRAIN_ROOT/BRAIN.md. Use /last, /memo, /newproject, /done.
```

Start a session and run `/last`.

## Layout

```
<brain-root>/
├── BRAIN.md            # index — active projects, one line each
├── CHANGELOG.md        # one timestamped section per /done
├── projects/
│   └── <category>/     # e.g. personal, work — free to choose
│       └── <project>/
│           ├── FOCUS.md     # hot state, ~150 tokens, overwritten each session
│           ├── KONTEXT.md   # cold context, loaded on demand
│           ├── MEMORY.md    # chronological decision log
│           └── notes/
└── _archive/           # closed projects
```

Templates for `BRAIN.md`, `FOCUS.md`, and `KONTEXT.md` live in [`templates/`](templates/).

## License

[MIT](LICENSE).
