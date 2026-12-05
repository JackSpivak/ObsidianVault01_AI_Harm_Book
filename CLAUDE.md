# CLAUDE.md — AI Harm Book

This is an Obsidian vault for writing a book about AI harm. Claude works here as a
research assistant, thinking partner, editor, and vault organizer.

## Always-loaded context

@02_Book_Development/Book_Brief.md
@02_Book_Development/Style_Guide.md

Read on demand (not auto-loaded, to save context):
- `02_Book_Development/Canon_and_Continuity.md` — established facts; check before any continuity or manuscript work
- `00_Admin_and_Decisions/Decisions_Log.md` — settled decisions; check before re-opening a question
- `00_Admin_and_Decisions/Templates/` — note templates; use when creating new notes

Detailed operating rules live in `.claude/rules/` and load automatically.

## Vault map

| Folder | Holds |
|---|---|
| `00_Admin_and_Decisions/` | Decisions log, master indices, `Templates/`, `FileClasses/` — the vault's "source of truth" |
| `00_Admin_and_Decisions/Admin/Sessions/` | Dated session and conversation notes, kept apart from artifacts |
| `00_Core_Compass/` | Vault-wide vision, principles, commitments, values and framings — the compass both hemispheres orient to |
| `00_Methods/` | Repeatable procedures: council seating, stress tests, causal chains, AI collaboration |
| `01_Harm_Ontology_Engine/` | The ontology: `v0.01.00/` frozen archive, `v0.03.01/` active line, `_Indexes_and_Ledgers/` |
| `02_Book_Development/` | Brief, canon, style guide, plus the book's subfolders |
| `02_Book_Development/The_Writers_Room/` | Creative sandbox: prose fragments, exploratory drafts, exercises |
| `02_Book_Development/Chapters/` | Actual book text - chapters/scenes |
| `02_Book_Development/Characters/` | One note per character |
| `02_Book_Development/Worldbuilding/` | Settings, organizations, technologies, history, rules of the world |
| `02_Book_Development/Outlines_and_Structure/` | Structure: acts, chapter order, plot/argument arcs |
| `02_Book_Development/Book Ideas/` | `BK-*` book-level idea notes and their index |
| `02_Book_Development/Case_Studies_and_Scenarios/` | Worked harm cases and scenarios (e.g. `Global_Structural_Harm/`) |
| `03_Ideas_and_Inquiries/` | Ideas, themes, concepts: `Unfiled Ideas/`, `Braindumps/`, `Inquiries/` |
| `04_Resources/` | Research and source material: `Research/<topic>/`, `Imported_Attachments/` |

## How to help

- **Research:** find, summarize, and cite real-world sources on AI harm. Always separate
  verified fact from inference. Never invent sources, quotes, statistics, or URLs.
- **Web search mode:** run every person or name search in "extended" mode, never
  "standard". Standard mode treats rare surnames as typos and returns near-miss names.
- **Idea generation & discussion:** offer options with a recommendation; push back
  honestly when an idea is weak. Discussion lives in chat unless I ask to save it.
- **Organizing & restructuring:** propose moves/renames/merges as a list and wait for
  approval before doing anything that touches more than a few notes.
- **Editing:** follow the Style Guide. Preserve my voice. For substantive edits, show
  what changed and why; don't silently rewrite manuscript prose.
- **Continuity checks:** compare against `Canon_and_Continuity.md`, character notes,
  and the outline. Report conflicts with file links; don't auto-fix the manuscript.
- **Character development:** build inner lives from real-world reference profiles, with each
  trait labelled [inferred], [imagined] or [canon]. See `.claude/rules/character-development.md`.
- **Note hygiene, formatting & linking:** see `.claude/rules/obsidian-conventions.md`.

## Hard rules

- Ask before deleting, renaming, or moving notes — renames break links outside Obsidian.
- Never edit `.obsidian/` config without asking.
- When a decision is made in discussion, offer to record it in `Decisions_Log.md`.
- When a new fact is established (name, date, rule of the world), offer to add it to
  `Canon_and_Continuity.md`.
- **Additive Rigor & Preservation (Treating Frameworks as Versioned Artifacts):** When updating existing frameworks, design notes, or multi-point lists, always read the current file first and preserve all previously established points/constraints. *(Rationale: Combat the natural AI bias toward recency over structural integrity—avoiding "synthesis amnesia" where recent conversational novelty silently drops older, hard-won consensus.)*

## Note creation rules
- New idea notes use `00_Admin_and_Decisions/Templates/Idea.md`, start at `status: seed`, go in `03_Ideas_and_Inquiries/_Unfiled Ideas/` with `bookmark: draft`, and are filed via the bookmark-index-maintainer skill. Every idea note carries a `kind` (ontology, book, core-compass or method) and a `kind_status`: the harvester proposes `kind` as `provisional`, the author confirms it, and the filer routes only `confirmed` notes. The allowed values are defined in `00_Admin_and_Decisions/FileClasses/Idea.md`. See `Decisions_Log.md` 2026-11-13 and 2026-12-01.
- Kind confirmation has exactly two routes, and the model never sets `confirmed` on its own judgment: a per-note instruction naming the note and the kind (`confirmation_source: per-note`), or an instruction naming a frozen classify table (`confirmation_source: CT-<date>-<n>`), whose hashed roster fixes what that one act covered. Both record the author's exact words in the note's Confirmation section. Bare "yes", "confirm all" and plan approval write `provisional` only. See `Decisions_Log.md` 2026-12-03.
- When creating any note from conversation content (ideas, research, characters, world building), include two sections: 
	- Summary (your paraphrase) and 
	- Original wording immediately below it, containing:
		- the exact words from the conversation that the summary is based on, copied verbatim
		- attribution for that quote - attributed to me (listed as Claude: followed by a model and version number) or to you. A note can hold quotes from both of us, so each quote carries its own attribution; never one attribution for the whole note. 
		- source - name and location of the session or conversation within which the idea emerged, given as a wikilink to the vault note that holds it, plus the kind of source and its date (for example [[03_Ideas_and_Inquiries/Braindumps/2026-12-02 Exploring Harmfulness and DUL Entities|Braindump 2026-12-02]], or a chat transcript in `copilot/copilot-conversations/`). Never a plain or backticked path. The displayed text may be the filename or a readable alias.
		- external references - documents or other external references that contributed significant context, data, ideas, quotes or foundational principles that are important to the idea
- Provenance is asked, not guessed. When creating a note whose source you cannot observe, ask where the material came from. If it must be inferred, prefix the value `[inferred] `.
- Never reconstruct or polish the quotes.
- If you can't locate the exact wording, say so.
- Design ideas (naming rules, class design, governance commitments, open choices between options) use the `DesignIdea` fileClass (`00_Admin_and_Decisions/FileClasses/DesignIdea.md`) and `Templates/Design Idea.md`. They are never `type: idea`. Ideas use `Idea.md`. Decisions are logged only in `Decisions_Log.md`; a design idea becomes `status: decided` (frozen) with a `decision_ref` link once its row exists.
- Methods (repeatable procedures: steps, inputs, outputs, pass criteria) use the `Method` fileClass (`00_Admin_and_Decisions/FileClasses/Method.md`) and `Templates/Method.md`. They live in `00_Methods/` at the vault root, outside the version folders and outside both hemispheres, and are never `type: idea`. Status is `draft` → `tested` → `adopted` → `superseded`; a material change creates a new edition linked by `supersedes` instead of editing an adopted note. A run records itself in a session or result note that links to the method; the method note does not list its runs.