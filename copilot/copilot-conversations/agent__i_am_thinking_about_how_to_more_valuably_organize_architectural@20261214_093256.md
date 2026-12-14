---
epoch: 1797265976662
mode: agent
backendId: opencode
sessionId: "ses_d8a9d7396ffeR5jLxPnmle0MmI"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Organizing ontology docs in vault"
usage: '{"usedTokens":52384,"contextWindow":200000,"updatedAt":1797278249069}'
---

**user**: i am thinking about how to more valuably organize architectural discussions about the ontology concerning issues, ideas, design considerations, decisions, etc.  which are overall considerations and guiding light (core compass?) for the effort as a whole and which belong more specifically in the individual version subfolder?

i have a thought that something like the following structure might be worthwhile but i don't know how to position or locate it in my current vault structure.  could you propose alternatives

your-repo/
├── CLAUDE.md                        # Master rules, naming conventions & index of docs
└── docs/
    └── architecture/
        ├── 00-system-overview.md    # High-level components & data flow
        ├── 01-database-schema.md    # Chat 1: Data modeling & DB naming
        ├── 02-api-conventions.md    # Chat 2: Endpoints, payloads & auth
        └── 03-frontend-state.md     # Chat 3: Client architecture
[Timestamp: 2026/12/14 09:32:56]

**ai**: 

## What you already have (the anchors)

Your vault already encodes most of the split (see [[Architecture_Master_Plan - Engine and Writers Room Separation]], [[Handoff - Architecture Master Plan]], [[_Core Compass Bookmark Index]], [[_Harm Ontology Bookmark Index]]):

| Concern | Current home | Scope |
|---|---|---|
| Vault-wide orientation (vision/values/framings) | `00_Core_Compass/` (`CC-*`) | Whole vault, both hemispheres |
| Settled cross-cutting decisions | `00_Admin_and_Decisions/Decisions_Log.md` | Whole vault |
| Ontology-wide, cross-version index/ledger/handoff | `01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md`, `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/` | Whole ontology effort |
| Version-specific design work | `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/` (guide, design notes, proposals, open questions) | Active release line |
| Version-specific model/tests/schema | `v0.03.01/01_Core_Model/` … `06_Testing_and_Stress_Tests/` | Active release line |
| Repeatable procedures | `00_Methods/` | Whole vault |

So the missing piece is not a new top-level system; it’s a clear rule for *ontology architecture* (model/structure) vs *vault architecture* (migration/organization), and a stable home for “this is how the ontology is shaped, across versions.”

One small placement smell: `00_Design_Notes/` currently mixes durable design, open proposals, and session records (e.g. `Session - 2026-12-12 Pipeline v5...`). Your own convention logs session notes centrally in `00_Admin_and_Decisions/Admin/Sessions/` and keeps artifacts with their subject (Decisions Log 2026-12-02). That’s worth keeping consistent.

## Decision rule (what goes where)

- **Guiding light / non-negotiable** — “what this effort *is* and refuses to become.” If it orients the whole vault, it’s a `CC-*` note in `00_Core_Compass/`. If it’s ontology-specific but version-transcending (e.g. “harm is assessment, not intrinsic property”; “perspective-relative by design”), keep it as an engine-level constitution note (see options) and/or the Design Guide that survives as the lineage anchor; cite it from CC when the compass depends on it.
- **Settled decision** — a choice that should not be re-litigated silently. Record/confirm in `00_Admin_and_Decisions/Decisions_Log.md`; keep the reasoning in the design note that motivated it.
- **Architecture (current target shape)** — layers, boundaries, naming rules, what lives in schema vs vocabulary vs narrative, invariants. Version-transcending *intent* belongs at engine level; the concrete expression for the active line belongs in `v0.03.01/`.
- **Design exploration / proposal / open question** — “we might do X”. Versioned, under the active line (`00_Design_Notes/` or a decisions subfolder), until settled.
- **Version-specific spec/implementation detail** — class trees, SHACL, tests, run artifacts. Stays inside `v0.03.01/`.
- **Session / handoff** — session = `Admin/Sessions/`; handoff/ledger that tracks an engineering workstream = `_Indexes_and_Ledgers/` (or next to the workstream, but pick one).

## Alternatives (mapped to your structure)

### A. Minimal — clarify the homes you already have (lowest churn)
No new top-level folders; just make `00_Design_Notes/` intentional.

```text
01_Harm_Ontology_Engine/
├── _Harm Ontology Bookmark Index.md          # topic index (cross-version)
├── _Indexes_and_Ledgers/                     # roadmaps, cross-version handoffs, change ledger
└── v0.03.01/
    ├── 00_Design_Notes/
    │   ├── Harm Ontology v0.03.01 Design Guide - ...md   # "constitution" for this line
    │   ├── Harm Ontology v0.03.01 Design Notes - Part 1/2...
    │   ├── Design Note - ... (open/proposal/decided)
    │   └── (no session logs here; link to Admin/Sessions/)
    ├── 01_Core_Model/ ... 06_Testing_and_Stress_Tests/
    └── _Harm Ontology v0.03.01 Bookmark Index.md
```

- *Guiding light (ontology-wide):* the Design Guide + `HO-000`/HO-premise in the topic index; vault-wide principles in `00_Core_Compass/`.
- *Overall architecture:* Part 1/2 design notes + the guide.
- *Version-specific:* everything else in `v0.03.01/`.
- **Pros:** matches the plan you already adopted; no migration. **Cons:** “whole effort” guidance is split between CC, HO-000, the guide, and Part 1/2; `00_Design_Notes/` keeps accumulating mixed kinds.

### B. Engine-level “Architecture” folder (closest to your example)
Add a small, version-transcending architecture home at the engine root. This is your `docs/architecture/` idea, translated into vault terms.

```text
01_Harm_Ontology_Engine/
├── _Harm Ontology Bookmark Index.md
├── 00_Architecture/                          # version-transcending, slow-changing
│   ├── 00-ontology-overview.md               # layers, data/assessment flow, boundaries
│   ├── 01-core-invariants.md                 # "harm is assessment", neutrality, perspective-relative
│   ├── 02-naming-and-modeling-conventions.md # Assessment/Determination, hub/spoke, DUL rules
│   ├── 03-schema-vocabulary-boundary.md      # ho:/hosh:/hov:/hovoc: split (or link to crosswalk)
│   └── adr/                                  # optional: small ADR notes, each linking to Decisions_Log
├── _Indexes_and_Ledgers/                     # roadmap, handoffs, change ledger
├── v0.01.00/                                 # frozen
└── v0.03.01/                                 # active line
    ├── 00_Design_Notes/                      # proposals/open questions/superseded-for-this-line
    ├── 01_Core_Model/ ... 06_Testing_and_Stress_Tests/
    └── _Harm Ontology v0.03.01 Bookmark Index.md
```

- *Guiding light (ontology-wide):* `00_Architecture/00-01` (the constitution). `00_Core_Compass/` stays for vault-wide/care framing.
- *Overall architecture:* engine `00_Architecture/`.
- *Version-specific:* `v0.03.01/00_Design_Notes/` for proposals and release-scoped decisions; model/schema/tests in their layer folders.
- *Decisions:* either a dated row in `Decisions_Log.md` (canonical) plus a short ADR note in `adr/` that links to it, or just the log row — but don’t make two canonical decision registers.
- **Pros:** gives the “core compass for the ontology effort” one obvious door; your example maps directly. **Cons:** one more folder to maintain; you must define the boundary with the existing Design Guide / HO-000 so they don’t duplicate.

### C. Two-tier compass + decisions register (most explicit)
Separates *direction* from *decisions* from *version work*.

```text
00_Core_Compass/                              # vault-wide compass (unchanged)
01_Harm_Ontology_Engine/
├── 00_Charter/                               # ontology constitution (very few notes)
│   ├── Ontology Charter - Vision and Non-negotiables.md
│   └── Ontology Architecture Overview.md
├── _Indexes_and_Ledgers/
│   ├── v0.03.01 — Feature Roadmap and Change Ledger.md
│   └── Architecture Decision Records/         # or keep ADRs as notes with a dataview index
├── _Harm Ontology Bookmark Index.md
└── v0.03.01/
    ├── 00_Design_Notes/                      # active-line explorations/proposals only
    ├── 01_Core_Model/ ...
```

- *Guiding light:* `00_Core_Compass/` (vault) + `00_Charter/` (ontology). 
- *Decisions:* `Decisions_Log.md` remains canonical; ADR-style notes are optional explanatory companions, never a second source of truth.
- *Version-specific:* only what is true/proposed for `v0.03.01`.
- **Pros:** crisp separation. **Cons:** highest ceremony; risks “where do I write this?” friction.

## Recommendation

For this vault, **B-lite** fits best (close to your instinct, minimal disruption):

1. **Keep `00_Core_Compass/` as the vault-wide guiding light.** Don’t move ontology principles there unless they truly orient the whole book+engine.
2. **Create `01_Harm_Ontology_Engine/00_Architecture/` for version-transcending ontology architecture** (overview, invariants, naming/modeling conventions, layer/schema boundaries). Seed it by *promoting/linking* the stable parts of [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]] and the Part 1/2 design notes, rather than copying them into a second canon.
3. **Keep `v0.03.01/00_Design_Notes/` for release-line work:** proposals, open questions, version-specific design notes, and “decided for v0.03.01” notes that still need the reasoning nearby.
4. **Keep `Decisions_Log.md` as the only settled-decision register.** When a design note becomes settled, add the log row and mark/link the note (`status` / `decided` per your template) — don’t create a parallel ADR log unless you genuinely want ADR files, and even then link each to the log row.
5. **Keep `_Indexes_and_Ledgers/` for cross-version ledgers/handoffs.** (It already holds the roadmap and the engine handoff.)
6. **Move session-shaped notes out of `00_Design_Notes/` to `00_Admin_and_Decisions/Admin/Sessions/`** (or link them there) to honor the existing convention.

The litmus test: *would this still be true if v0.03.01 were frozen and v0.04.00 opened?* If yes, it belongs at engine level (`00_Architecture/` or `_Indexes_and_Ledgers/`); if no, it belongs under the version folder. If it orients the whole vault, it belongs in `00_Core_Compass/`. If it is a settled commitment, it must leave a trace in `Decisions_Log.md`.
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","glob (search)","grep (search): .","read (read): 00_Admin_and_Decisions/Architecture_Master_Plan - Engine and Writers Room Separation.md","read (read): 00_Admin_and_Decisions/Handoff - Architecture Master Plan.md","read (read): 00_Core_Compass/_README.md","read (read): 00_Core_Compass/_Core Compass Bookmark Index.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md","read (read): 01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md"]} -->
[Timestamp: 2026/12/14 09:32:56]

**user**: our feature ledger doesnt yet formalize decisions of what to prioritize for subsequent updates and full versions
i am thinking that maybe a global ledger would exist at the overall level (core compass or other?) while a version specific ledger might exist at the level of the individual version folder?  maybe one would be generated and readonly so that the two versions don't drift apart?
[Timestamp: 2026/12/14 09:50:36]

**ai**: 

## Where the ledger belongs

Not `00_Core_Compass/`. The compass holds orientation (vision/principles/framings); a feature/prioritization ledger is planning and delivery. Mixing them blurs “what we stand for” with “what we do next.”

The natural global home is where it already is: `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/` (cross-version, engine-wide). The version folder is the right home for *release-specific* scope/acceptance, not for a second copy of the same items.

## The drift problem

Two editable ledgers will drift (same item, different status/priority/target). So the rule should be:

> **One canonical item register; version ledgers are views, not copies.**

That gives you a global backlog/prioritization surface *and* a version-specific plan, with a single source of truth.

## Options

### 1. One canonical ledger + version “release plan” views (recommended, no tooling)
- **Canonical (global):** keep a single ledger in `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/` (your current [[v0.03.01 — Feature Roadmap and Change Ledger]]). Consider a version-neutral filename/alias over time (e.g. `Ontology Roadmap and Feature Ledger`) since it already carries items that target v4/later.
- **Version-specific:** add `v0.03.01/` (e.g. `00_Design_Notes/` or a `Release Plan - v0.03.01.md` next to the release index) containing only the *release scope*: “accepted for this line” = links to ledger IDs, plus release goals/exit criteria. No duplicated item descriptions/status.
- **Prioritization:** formalize it in the canonical ledger, not per copy. Add explicit fields (columns) such as:
  - `Target` (v0.03.01 / v0.03.x / v0.04.00 / later / unassigned)
  - `Priority` (P0 must / P1 should / P2 could / P3 later — or Now/Next/Later)
  - `Disposition` (proposed / accepted-for-target / deferred / dropped) — separate from work `Status`
  - `Decision` (link to `Decisions_Log` row when accepted/dropped)
  - `Rationale / value` (one line) and existing `Blocks/Blocked by`
- **Pros:** minimal change, no drift by construction. **Cons:** the version “plan” is a curated list (manual), but it’s small.

### 2. One canonical ledger + generated read-only version extract (your idea)
- Canonical stays global; a small script emits `v0.03.01/Release Ledger (generated).md` filtered by `Target = v0.03.01` (or accepted-for-v0.03.01).
- Mark the extract as generated/read-only (header + `.md` is still editable in Obsidian, so “read-only” is a convention; the real guard is “regenerate, don’t hand-edit”).
- **Pros:** version folder gets a concrete snapshot; no drift if people obey the rule. **Cons:** needs a script + a regeneration habit; generated files can confuse search/links unless clearly named.

### 3. Atomic item notes + Bases views (zero-drift, higher structure)
- Make each item (HD/S/…) its own note with frontmatter (`id, type, status, target, priority, disposition, blocks, decision`). 
- One global Base/view in `_Indexes_and_Ledgers/` (all items, prioritized) and one filtered Base/view in `v0.03.01/` (`target = v0.03.01`). Both read the same notes.
- **Pros:** no duplication, real filtered “version ledger” views, works with Obsidian Bases. **Cons:** migration effort from the current single-table ledger.

## Practical suggestion

- Treat the **global** ledger as canonical at the engine level (`_Indexes_and_Ledgers/`) — it owns prioritization across versions.
- Treat the **version** artifact as a *release plan/scope view* for that folder (links/filtered view), not a second ledger.
- If you want the “generated/read-only” safety: do option 2 only for the version extract, never the other way round (global stays the hand-edited source; version file is derived). Option 3 is the clean end-state if the ledger keeps growing.
- Decision rule: a priority/target decision that commits the project is logged in [[Decisions_Log]]; the ledger holds the backlog and its current disposition. That keeps “planned” (ledger) distinct from “committed” (log).
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01 — Feature Roadmap and Change Ledger.md","grep (search): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers"]} -->
[Timestamp: 2026/12/14 09:50:36]

**user**: if we were to gAther existing notes accordingly can you propose homes for existing notes in thAt visual tree?
[Timestamp: 2026/12/14 10:12:35]

**ai**: 

## Proposed homes for existing notes (B-lite, no-drift ledger)

Legend: **keep** = already right · **move** = relocate · **promote/link** = make engine-level (alias/leave stub if moved) · **new** = small note to add

```text
00_Admin_and_Decisions/
├── Decisions_Log.md                                      [keep] canonical settled decisions
├── Architecture_Master_Plan - Engine and Writers Room Separation.md  [keep] vault-architecture (not ontology)
├── Handoff - Architecture Master Plan.md                 [keep]
├── 2026-12-02 Architecture Master Plan Session.md        [keep]
└── Admin/
    └── Sessions/
        ├── 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes).md   [move from v0.03.01/00_Design_Notes/]
        └── 2026-12-13 Pipeline v5 Top-Down Settlement.md                               [move from v0.03.01/00_Design_Notes/]

00_Core_Compass/                                          [keep] vault-wide guiding light (CC-*), not feature planning

01_Harm_Ontology_Engine/
├── _Harm Ontology Bookmark Index.md                      [keep] topic index (HO-*)
├── 00_Architecture/                                      [new folder] version-transcending ontology architecture
│   ├── 00 - Ontology Architecture Overview.md            [new] layers/boundaries/data+assessment flow; links down to version notes
│   ├── 01 - Ontology Invariants and Commitments.md       [promote/link] distilled from Design Guide + HO-000/HO-premise
│   │      (or move/alias the Design Guide here if you want one constitution file)
│   ├── 02 - Naming and Modeling Conventions.md           [new/promote] Assessment/Determination, neutrality, DUL rules
│   └── 03 - Schema-Vocabulary-Profile Boundary.md        [promote/link] points to Vocabulary Crosswalk / hub-spoke decisions
│
├── _Indexes_and_Ledgers/
│   ├── Ontology Roadmap and Feature Ledger.md            [keep/rename] CANONICAL global ledger (currently
│   │      "v0.03.01 — Feature Roadmap and Change Ledger.md"; keep old name as alias)
│   │      - owns prioritization across versions: Target, Priority, Disposition, Decision link
│   ├── Handoff - Harm Ontology.md                        [keep]
│   └── Handoff - Pipeline v5 Top-Down Proposal.md        [move from v0.03.01/00_Design_Notes/] (cross-workstream handoff)
│
├── v0.01.00/                                             [keep] frozen archive
└── v0.03.01/
    ├── _Harm Ontology v0.03.01 Bookmark Index.md         [keep]
    ├── Harm Ontology v0.03.01 Draft Model.md             [keep] release-root model
    ├── Release Plan - v0.03.01.md                        [new] VIEW ONLY (no duplicated items): goals, exit criteria,
    │      and links to accepted ledger IDs for this line; regenerated/curated from canonical ledger
    │
    ├── 00_Design_Notes/                                  [keep] release-line design work
    │   ├── Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale.md  [keep here OR promote to 00_Architecture/]
    │   ├── Harm Ontology v0.03.01 Design Notes - Part 1 - Assessment Architecture and Core Realizations.md  [keep; link from 00_Architecture/]
    │   ├── Harm Ontology v0.03.01 Design Notes - Part 2 - Harmfulness, Imagined Harm and Causal Chains.md    [keep; link from 00_Architecture/]
    │   │
    │   ├── decisions/  (optional subfolder)              [optional] settled-for-this-line notes
    │   │   └── Design Note - Dialog and Enumeration Mechanics (decided).md                 [move]
    │   │
    │   ├── proposals/ (optional subfolder)               [optional] open proposals/questions
    │   │   ├── Design Idea - Vocabulary Placement - Narrative, OWL Classes or Mixed.md     [move]
    │   │   ├── Design Note - Perspectives, Disciplines, Traditions and Agency (open).md    [move]
    │   │   ├── Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open).md  [move]
    │   │   ├── Design Note - Remedy as Perspectival Classification (proposal).md           [move]
    │   │   ├── Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review).md  [move]
    │   │   └── Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization.md  [move]
    │   │
    │   ├── pipeline-v5/ (optional subfolder)             [optional] one workstream's cluster
    │   │   ├── Design Note - Pipeline v5 - Design Process and Test Results.md              [move]
    │   │   ├── Design Note - Pipeline v5 - Top-Down Stage Table.md                         [move]
    │   │   └── Design Note - Pipeline v5 - Module Function Brief.md                        [move]
    │   │
    │   └── assessments/ (optional subfolder)             [optional]
    │       ├── design-note-harm-ontology-v0.03.01-gap-assessment.md                       [move]
    │       └── design-note-harm-ontology-v0.03.01-structured-inquiry-synthesis.md          [move]
    │
    ├── 01_Core_Model/ ... 06_Testing_and_Stress_Tests/  [keep]
```

## Notes on the key choices

- **Global vs version ledger (no drift):** the canonical ledger is the one in `_Indexes_and_Ledgers/`. `Release Plan - v0.03.01.md` is a *view* (links to IDs / filtered list), never a second editable copy of item rows. If you generate it, generate the version file from the global ledger and mark it read-only; do not generate the global one.
- **Design Guide placement:** either keep it in `v0.03.01/00_Design_Notes/` (release lineage) and make `00_Architecture/01 - Ontology Invariants...` a thin overview that links to it, or promote the Guide to `00_Architecture/` and alias the old name. Promoting is cleaner long-term but is a move+alias.
- **Sessions:** the two Pipeline v5 session notes fit your decided convention (sessions centralized) better in `00_Admin_and_Decisions/Admin/Sessions/`, linked from the Pipeline v5 notes/index.
- **Handoff:** `Handoff - Pipeline v5 Top-Down Proposal.md` fits `_Indexes_and_Ledgers/` beside the other engine handoff/ledger artifacts.
- **Optional subfolders** inside `00_Design_Notes/` are only for scanability; they don’t change the version/global rule. If you prefer flat folders, keep them flat and rely on the release index + frontmatter `status`.
[Timestamp: 2026/12/14 10:12:35]

**user**: does this proposal involve any refactoring or repointing any links or hardcoded paths?  or is it simpler since is just reorganizes informative notes?
[Timestamp: 2026/12/14 10:17:49]

**ai**: Mostly simple — it’s a reorganization of informative notes — with a few small caveats:

- **No hardcoded path/config refactor needed for the notes themselves.** I didn’t find path-based wikilinks to the specific notes proposed for moves (the session/handoff/ledger). References are by note name (e.g. `[[Handoff - Pipeline v5 Top-Down Proposal]]`, `[[v0.03.01 — Feature Roadmap and Change Ledger]]`), so moving a file while keeping its **filename the same** keeps those links working in Obsidian.
- **No `.base` / script / plugin config changes** are implicated by this proposal (unlike the vault migration). The migration log mentions the ledger, but that’s a historical record, not a live dependency.
- **Copilot conversation transcripts** contain old path strings in their text; they’re historical logs and shouldn’t be rewritten.

What *would* count as light refactor (only if you choose it):

1. **Renaming the ledger file** (e.g. to a version-neutral name). Avoid unless needed. Safer: keep the filename `v0.03.01 — Feature Roadmap and Change Ledger.md` and just add an alias like `Ontology Roadmap and Feature Ledger`; zero link changes.
2. **Moving the Design Guide** into `00_Architecture/`. Safe if filename stays the same (name-based links still resolve); add/keep aliases. If any note links to it by full path, that link would need updating (worth a quick grep before moving).
3. **Subfoldering inside `00_Design_Notes/`** (optional). Same rule: keep filenames unchanged => no wikilink refactor. Folder moves can touch Obsidian’s own cache, but not note content.
4. **New notes/folders** (`00_Architecture/`, `Release Plan - v0.03.01.md`, overview notes) are additive — no repointing.

So the safe version of this proposal is: **add folders/notes, move only where useful, keep filenames/aliases stable, don’t rename the ledger file**. If you want, I can do a quick pre-move check for path-based links to any specific note before you move it.
<!-- copilot-message {"tools":["grep (search): ."]} -->
[Timestamp: 2026/12/14 10:17:49]

**user**: yes.check.  especially our bookmarks index if its an issue
[Timestamp: 2026/12/14 12:32:06]

**ai**: **Verdict:** As proposed (add `00_Architecture/` + add a version release-plan view note; keep the ledger filename; move only the two Pipeline v5 session notes and the Pipeline v5 handoff; leave other `00_Design_Notes/` notes in place), this is mostly a no-refactor reorg. The main thing that makes it safe is **keeping filenames unchanged**.

## Bookmark indexes (not an issue)
- [[_Harm Ontology Bookmark Index]] — no path-based links to the affected notes/ledger (no `00_Design_Notes/` / ledger path strings found).
- [[_Harm Ontology v0.03.01 Bookmark Index]] — links by note name/alias only, e.g. `[[Harm Ontology v3.1 - Feature Roadmap and Change Ledger|...]]` and `[[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization|...]]`. No folder paths.
- [[_Core Compass Bookmark Index]] — no references to these engine design notes/ledger.

So moving notes between folders will **not** break these bookmark indexes, as long as the note filenames (and thus wikilink targets) stay the same.

## Real path/hardcoded refs (only if you move those specific files)
If you move the **three session/handoff notes** proposed for relocation, these path references would go stale (note-content links are name-based, but these are path strings):
- `.obsidian/workspace.json` — local Obsidian workspace state contains paths to [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]], [[Session - 2026-12-13 Pipeline v5 Top-Down Settlement]], [[Handoff - Pipeline v5 Top-Down Proposal]]. Not a vault note link; Obsidian will update it when files are opened/moved, but it will be stale until then (I would not hand-edit it unless needed).
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` (line 51) — hardcoded `dcterms:source` path to [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]]. **Only a refactor point if you move that design note** (the proposal does not move it).
- [[2026-12-10 Enumeration and Dialog Rules Review Session]] (line 56) — path-style text reference to `.../00_Design_Notes/Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review).md`. **Only a refactor point if you move that note**.

## Plan-text references (intentional, not broken links)
[[Architecture_Master_Plan - Engine and Writers Room Separation]] and [[Handoff - Architecture Master Plan]] mention `00_Design_Notes/` as target-structure/plan text. If you adopt a structure that changes that convention (e.g. add `00_Architecture/`), those plan notes should be updated to match the decision — but that’s a deliberate plan update, not a broken wikilink.

## Net
- **No link repointing needed** for the proposed moves, assuming filenames unchanged.
- **No bookmark-index edits needed**.
- **Only real code/path refactor** in scope right now: none, unless you also move [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] (then update `ho-def.ttl`) or the Enumeration/Dialog Rules design note (then update [[2026-12-10 Enumeration and Dialog Rules Review Session]]).
- **Safest rule for execution:** keep filenames stable; don’t rename [[v0.03.01 — Feature Roadmap and Change Ledger]] (add an alias only if you want a global-ledger name); skip `copilot/copilot-conversations/` historical logs entirely.
<!-- copilot-message {"tools":["grep (search): .","grep (search): 01_Harm_Ontology_Engine","rg -n \"00_Design_Notes/|Feature Roadmap and Change Ledger|Handoff - Pipeline v5 Top-Down Proposal|Session - 2026-12-12 Pipeline v5 Proposal|Session - 2026-12-13 Pipeline v5 Top-Down Settlement\" \"01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md\" \"01_Harm_Ontology_Engine/v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md\" \"00_Core_Compass/_Core Compass Bookmark Index.md\" (execute)","rg -n \"00_Design_Notes/\" \"01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl\" \"00_Admin_and_Decisions/Admin/Sessions/2026-12-10 Enumeration and Dialog Rules Review Session.md\" (execute)","rg -n \"01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/\" \"01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01\" --glob \"!copilot/**\" --glob \"!00_Admin_and_Decisions/Architecture_Master_Plan*\" --glob \"!00_Admin_and_Decisions/Handoff - Architecture Master Plan*\" (execute)","Select-String -Path \"01_Harm_Ontology_Engine\\_Harm Ontology Bookmark Index.md\",\"01_Harm_Ontology_Engine\\v0.03.01\\_Harm Ontology v0.03.01 Bookmark Index.md\",\"00_Core_Compass\\_Core Compass Bookmark Index.md\" -Pattern \"00_Design_Notes/|Feature Roadmap and Change Ledger|Handoff - Pipeline v5|Session - 2026-12-12 Pipeline v5|Session - 2026-12-13 Pipeline v5|00_Architecture|_Indexes_and_Ledgers/\" | Select-Object -ExpandProperty Line (execute)","Select-String -Path \"01_Harm_Ontology_Engine\\v0.03.01\\05_Schema_and_Technical\\ho-def.ttl\" -Pattern \"00_Design_Notes/\" | Select-Object LineNumber,Line | Format-List (execute)","Select-String -Path \"00_Admin_and_Decisions\\Admin\\Sessions\\2026-12-10 Enumeration and Dialog Rules Review Session.md\" -Pattern \"00_Design_Notes/\" | Select-Object LineNumber,Line | Format-List (execute)","Select-String -Path \"01_Harm_Ontology_Engine\\_Harm Ontology Bookmark Index.md\" -Pattern \"Pipeline v5|Session - 2026-12-1|Feature Roadmap|Change Ledger|Handoff - Pipeline\" | Select-Object -ExpandProperty Line (execute)","Select-String -Path \"00_Core_Compass\\_Core Compass Bookmark Index.md\" -Pattern \"Pipeline v5|Feature Roadmap|Change Ledger|Handoff - Pipeline|00_Design_Notes\" | Select-Object -ExpandProperty Line (execute)","Select-String -Path \"01_Harm_Ontology_Engine\\v0.03.01\\_Harm Ontology v0.03.01 Bookmark Index.md\" -Pattern \"Pipeline v5|Session - 2026-12-1|Handoff - Pipeline|Generative Council Instrument|Remedy as Perspectival|Hub and Spoke|Perspectives, Disciplines, Traditions|Vocabulary Placement|Dialog and Enumeration Mechanics|design-note-harm-ontology\" | Select-Object -ExpandProperty Line (execute)","Select-String -Path \"*.md\",\"*.ttl\",\"*.json\",\"*.yaml\",\"*.yml\" -Recurse -Pattern \"01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Session - 2026-12-12|01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Session - 2026-12-13|01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Handoff - Pipeline v5|v0.03.01/00_Design_Notes/Design Note - Generative Council Instrument\" | Where-Object { $_.Path -notmatch 'copilot[\\\\/]copilot-conversations' } | Select-Object Path,LineNumber,Line | Format-List (execute)","Get-ChildItem -Recurse -File -Include *.md,*.ttl,*.json,*.yaml,*.yml | Where-Object { $_.FullName -notmatch 'copilot[\\\\/]copilot-conversations' } | Select-String -Pattern \"01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Session - 2026-12-12|01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Session - 2026-12-13|01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Handoff - Pipeline v5|v0.03.01/00_Design_Notes/Design Note - Generative Council Instrument\" | Select-Object Path,LineNumber,Line | Format-List (execute)","Select-String -Path \"01_Harm_Ontology_Engine\\_Harm Ontology Bookmark Index.md\",\"01_Harm_Ontology_Engine\\v0.03.01\\_Harm Ontology v0.03.01 Bookmark Index.md\" -Pattern \"\\]\\(|01_Harm_Ontology_Engine/|00_Design_Notes/\" | Select-Object Filename,LineNumber,Line | Format-List (execute)","Select-String -Path \"00_Admin_and_Decisions\\Admin\\Sessions\\2026-12-10 Enumeration and Dialog Rules Review Session.md\" -Pattern \"00_Design_Notes/\" -Context 0,1 | Select-Object LineNumber,Line | Format-List (execute)"]} -->
[Timestamp: 2026/12/14 12:32:06]

**user**: lets do it
[Timestamp: 2026/12/14 12:36:17]

**ai**: Implemented the B-lite/no-drift proposal (no filename renames; no ledger duplication).

**Created (vault edits)**
- `01_Harm_Ontology_Engine/00_Architecture/README.md` — engine-wide architecture scope + decision rule (global compass vs architecture vs version vs decision log vs ledger).
- `01_Harm_Ontology_Engine/00_Architecture/Harm Ontology - Architectural Compass.md` — cross-version guiding-light/constitution note; includes the no-drift ledger rule.
- `01_Harm_Ontology_Engine/v0.03.01/_Indexes_and_Ledgers/Release Plan - v0.03.01.md` — version-scope **view only** pointing to the canonical global ledger (no copied status/priority rows).

**Edited (vault edits)**
- `01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md` — added an Architecture pointer ([[Harm Ontology - Architectural Compass]]) + canonical ledger pointer.
- `01_Harm_Ontology_Engine/v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md` — added [[Release Plan - v0.03.01]] as a view-only link next to the canonical ledger.

**Moved (shell move; filenames unchanged)**
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes).md` -> `00_Admin_and_Decisions/Admin/Sessions/Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes).md`
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Session - 2026-12-13 Pipeline v5 Top-Down Settlement.md` -> `00_Admin_and_Decisions/Admin/Sessions/Session - 2026-12-13 Pipeline v5 Top-Down Settlement.md`
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Handoff - Pipeline v5 Top-Down Proposal.md` -> `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md`

**Not changed (intentional)**
- [[v0.03.01 - Feature Roadmap and Change Ledger]] kept in place/name as the canonical global ledger (no rename; no alias change).
- Bookmark indexes needed no refactor for the moves (they use note-name wikilinks, not paths).
- Did not touch `copilot/copilot-conversations/` history, `ho-def.ttl`, or `.obsidian/workspace.json` (workspace.json contains stale local tab paths to the moved notes; Obsidian will refresh it naturally, and it’s not a note link).

**No-drift rule now in place:** global canonical ledger in `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/`; version release plan is a view only; if ever generated, generate read-only from the global ledger.
<!-- copilot-message {"tools":["Get-ChildItem \"00_Admin_and_Decisions\\Admin\\Sessions\" | Select-Object -ExpandProperty Name | Select-Object -Last 10 (execute)","Get-ChildItem \"01_Harm_Ontology_Engine\\_Indexes_and_Ledgers\" | Select-Object -ExpandProperty Name (execute)","Get-ChildItem \"01_Harm_Ontology_Engine\\v0.03.01\" | Select-Object -ExpandProperty Name (execute)","Get-ChildItem \"01_Harm_Ontology_Engine\\_Indexes_and_Ledgers\" | ForEach-Object { $_.Name } | ForEach-Object { $_ + \" | \" + [int][char]$_.ToCharArray()[10] } (execute)","Get-Content \"01_Harm_Ontology_Engine\\_Indexes_and_Ledgers\\v0.03.01 - Feature Roadmap and Change Ledger.md\" -TotalCount 20 (execute)","Get-ChildItem \"01_Harm_Ontology_Engine\\_Indexes_and_Ledgers\" | ForEach-Object { \"`\"$($_.Name)`\"\" } (execute)","$file = Get-ChildItem \"01_Harm_Ontology_Engine\\_Indexes_and_Ledgers\" | Where-Object { $_.Name -like '*Feature Roadmap*' }; Get-Content -LiteralPath $file.FullName -TotalCount 25 (execute)","New-Item -ItemType Directory -Force -Path \"01_Harm_Ontology_Engine\\00_Architecture\" | Out-Null; New-Item -ItemType Directory -Force -Path \"01_Harm_Ontology_Engine\\v0.03.01\\_Indexes_and_Ledgers\" | Out-Null; \"ok\" (execute)","write (edit): 01_Harm_Ontology_Engine/00_Architecture/README.md","write (edit): 01_Harm_Ontology_Engine/00_Architecture/Harm Ontology - Architectural Compass.md","write (edit): 01_Harm_Ontology_Engine/v0.03.01/_Indexes_and_Ledgers/Release Plan - v0.03.01.md","$moves = @( @{ Src = \"01_Harm_Ontology_Engine\\v0.03.01\\00_Design_Notes\\Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes).md\"; Dst = \"00_Admin_and_Decisions\\Admin\\Sessions\\Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes).md\" }, @{ Src = \"01_Harm_Ontology_Engine\\v0.03.01\\00_Design_Notes\\Session - 2026-12-13 Pipeline v5 Top-Down Settlement.md\"; Dst = \"00_Admin_and_Decisions\\Admin\\Sessions\\Session - 2026-12-13 Pipeline v5 Top-Down Settlement.md\" }, @{ Src = \"01_Harm_Ontology_Engine\\v0.03.01\\00_Design_Notes\\Handoff - Pipeline v5 Top-Down Proposal.md\"; Dst = \"01_Harm_Ontology_Engine\\_Indexes_and_Ledgers\\Handoff - Pipeline v5 Top-Down Proposal.md\" } ) foreach ($m in $moves) { if (!(Test-Path -LiteralPath $m.Src)) { throw \"Missing source: $($m.Src)\" } if (Test-Path -LiteralPath $m.Dst) { throw \"Destination exists: $($m.Dst)\" } } foreach ($m in $moves) { Move-Item -LiteralPath $m.Src -Destination $m.Dst \"moved: $($m.Src) -\u003e $($m.Dst)\" } (execute)","Get-Content \"01_Harm_Ontology_Engine\\_Harm Ontology Bookmark Index.md\" -TotalCount 80 (execute)","Get-Content \"01_Harm_Ontology_Engine\\v0.03.01\\_Harm Ontology v0.03.01 Bookmark Index.md\" -TotalCount 80 (execute)","edit (edit): 01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md","edit (edit): 01_Harm_Ontology_Engine/v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md","$file = Get-ChildItem \"01_Harm_Ontology_Engine\\v0.03.01\" | Where-Object { $_.Name -like '*Bookmark Index*' }; $lines = Get-Content -LiteralPath $file.FullName; $lines[20..28] | ForEach-Object { $_ } (execute)"]} -->
[Timestamp: 2026/12/14 12:36:17]

**user**: i dont see anything under 00_architercture
├── 00_Architecture/                          # version-transcending, slow-changing
│   ├── 00-ontology-overview.md               # layers, data/assessment flow, boundaries
│   ├── 01-core-invariants.md                 # "harm is assessment", neutrality, perspective-relative
│   ├── 02-naming-and-modeling-conventions.md # Assessment/Determination, hub/spoke, DUL rules
│   ├── 03-schema-vocabulary-boundary.md      # ho:/hosh:/hov:/hovoc: split (or link to crosswalk)
│   └── adr/    

is that because its there but doesnt show since its empty?
[Timestamp: 2026/12/14 12:47:34]

**ai**: It’s not empty — the files are there:

`01_Harm_Ontology_Engine/00_Architecture/`
- `README.md`
- `Harm Ontology - Architectural Compass.md`

If you don’t see them in Obsidian, it’s usually a view/refresh issue (or you’re looking at a different `00_Architecture` location). This folder is inside `01_Harm_Ontology_Engine/`, not at the vault root.

The tree you pasted ( `00-ontology-overview.md`, `01-core-invariants.md`, `adr/`, etc.) was the earlier *example* structure from the proposal; I didn’t create that full scaffold. I implemented the lighter B-lite version we settled on: a README + the [[Harm Ontology - Architectural Compass]] note as the global/cross-version home, plus the version [[Release Plan - v0.03.01]] view. If you want, I can expand it into that fuller scaffold (overview/invariants/conventions/adr folder) next.
<!-- copilot-message {"tools":["Get-ChildItem \"01_Harm_Ontology_Engine\\00_Architecture\" | Select-Object Name,Length (execute)"]} -->
[Timestamp: 2026/12/14 12:47:34]

**user**: yes do that. does it rearrange any notes?
[Timestamp: 2026/12/14 12:48:59]

**ai**: No notes were rearranged, moved, renamed, or link-repointed. This only **added** scaffold files under `01_Harm_Ontology_Engine/00_Architecture/`.

**Created**
- `01_Harm_Ontology_Engine/00_Architecture/00-ontology-overview.md`
- `01_Harm_Ontology_Engine/00_Architecture/01-core-invariants.md`
- `01_Harm_Ontology_Engine/00_Architecture/02-naming-and-modeling-conventions.md`
- `01_Harm_Ontology_Engine/00_Architecture/03-schema-vocabulary-boundary.md`
- `01_Harm_Ontology_Engine/00_Architecture/adr/README.md`

**Edited**
- `01_Harm_Ontology_Engine/00_Architecture/README.md` — added the scaffold contents/index.

**Notes**
- The new notes are lightweight cross-version stubs that point to existing canonical sources ([[Decisions_Log]], [[v0.03.01 - Feature Roadmap and Change Ledger]], [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]], etc.) to avoid drift.
- No bookmark-index refactor was needed (and none done beyond the earlier small pointers).
<!-- copilot-message {"tools":["New-Item -ItemType Directory -Force -Path \"01_Harm_Ontology_Engine\\00_Architecture\\adr\" | Out-Null; \"ok\" (execute)","write (edit): 01_Harm_Ontology_Engine/00_Architecture/00-ontology-overview.md","write (edit): 01_Harm_Ontology_Engine/00_Architecture/01-core-invariants.md","write (edit): 01_Harm_Ontology_Engine/00_Architecture/02-naming-and-modeling-conventions.md","write (edit): 01_Harm_Ontology_Engine/00_Architecture/03-schema-vocabulary-boundary.md","write (edit): 01_Harm_Ontology_Engine/00_Architecture/adr/README.md","edit (edit): 01_Harm_Ontology_Engine/00_Architecture/README.md"]} -->
[Timestamp: 2026/12/14 12:48:59]

**user**: great. now im imagining a genuine design guide for v0.03.01 and also a v0.03.01 compendium similar to the v1 and v2 compendium that could be a living document reflecting the accomplished decided implementations of the design guide.  i would want to keep the compendio
[Timestamp: 2026/12/14 12:54:01]

**ai**: 
<!-- copilot-message {"tools":["grep (search): .","grep (search): 01_Harm_Ontology_Engine"]} -->
[Timestamp: 2026/12/14 12:54:01]

**user**: great. now im imagining a genuine design guide for v0.03.01 and also a v0.03.01 compendium similar to the v1 and v2 compendium that could be a living document reflecting the accomplished decided implementations of the design guide. i would want to keep the compendium alive and changing rather than simply accumulating appended content. add new content but resolve inconsistancies with what is already listed
does this make sense? good idea?
[Timestamp: 2026/12/14 12:56:33]

**ai**: Yes, it makes sense. It’s a good split, as long as the two documents have different jobs and you make the “source of truth” rule explicit.

## The split
- **Design Guide (normative / intended design)** — why and by what rules the model is built: vision, commitments, invariants, architecture, naming/modeling rules, what counts as a valid change. It should change only when a real design decision changes. It answers “what are we trying to build, and what must remain true?”
- **Compendium (living descriptive spec / current implemented-decided state)** — what the model currently contains: layers, classes/properties/relations, definitions, scope notes, examples, status, and links to the decision/ledger/TTL that backs each part. It should be reconciled in place, not append-only. It answers “what is the model right now?”

That gives you a clean pair: guide = constitution/intended design; compendium = current body of the ontology.

## Why “living, reconciled” is the right rule for the compendium
- Append-only compendiums accumulate contradictions (old definition + new note + exception + “see also”).
- A reconciled living compendium keeps one current statement per element, with:
  - current definition/label/scope
  - status (`Proposed` / `Settled` / `Implemented in TTL` / `Superseded`)
  - source links ([[Decisions_Log]] entry, ledger ID, design note, TTL/schema location)
  - a short change note only when needed (not a running log)
- History belongs in git, [[Decisions_Log]], and [[v0.03.01 - Feature Roadmap and Change Ledger]] — not by leaving stale text in place.

## One thing to resolve explicitly (important)
There is an earlier settled decision (2026-11-15, in [[Decisions_Log]]) that the `.ttl` is the single source of truth and the readable compendium is generated from the `.ttl`, never hand-edited. That fits v1’s migration/generation goal, but v0.03.01 currently looks more like a working model with partial schema/design artifacts.

So pick one explicit rule for v0.03.01:

1. **Working-spec rule (practical now):** the v0.03.01 compendium is a hand-maintained living spec; `ho-def.ttl`/schema files must be brought into alignment with it, and later a generated view can replace or check it. (Requires consciously superseding/narrowing the 2026-11-15 “never hand-edited” rule for this phase.)
2. **Generated-rule (strict):** keep the compendium generated/read-only from TTL; don’t hand-edit it. Then the “living” work happens in TTL + small design notes, and the compendium is a build artifact.
3. **Hybrid (clear but disciplined):** hand-maintained compendium is the human spec until the TTL/generator catches up; mark it `working spec, not generated`. Once generation exists, freeze or replace it with generated output.

My recommendation: **3 (hybrid, explicitly labeled)**. It gives you a genuine living v0.03.01 compendium now, without silently violating the old decision.

## Concrete shape (fits your vault)
- **Design Guide (normative):** keep/promote [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]] as the genuine design guide (rewrite in place for coherence). Home: `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/` (or link it from `00_Architecture/` as version-specific).
- **Compendium (living current-state spec):** new note, e.g. `01_Harm_Ontology_Engine/v0.03.01/01_Core_Model/Harm Ontology v0.03.01 Compendium.md` (same role as v1/v2 compendiums, but for v0.03.01). It should mirror the useful v1/v2 compendium structure where it still fits (overview, layer map, taxonomy/model elements, properties/attributes, definitions, citations/provenance), but organized around the v0.03.01 assessment-first model rather than the old v1 meta-category-as-harm structure.

Suggested compendium rule at the top: “Living document. Update in place to reflect the current decided/implemented model; resolve inconsistencies instead of appending contradictory notes. Every non-trivial claim should link to a decision, ledger item, schema artifact, or design note.”

If you want, I can draft both: (1) a tightened “genuine” v0.03.01 Design Guide structure, and (2) a v0.03.01 Compendium skeleton with that reconciliation rule and status fields. I’d keep it no-drift (new files / in-place rewrite only where intended, no note moves).
<!-- copilot-message {"tools":["Get-Content \"01_Harm_Ontology_Engine\\v0.03.01\\00_Design_Notes\\Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale.md\" -TotalCount 90 (execute)","Get-Content \"01_Harm_Ontology_Engine\\v0.01.00\\01_Core_Model\\Interdisciplinary_Harm_Ontology_Compendium.md\" -TotalCount 80 (execute)","Get-Content \"04_Resources\\Research\\AI Governance & Safety\\Interdisciplinary_Harm_Ontology_Compendium v2.md\" -TotalCount 80 (execute)"]} -->
[Timestamp: 2026/12/14 12:56:33]