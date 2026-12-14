---
epoch: 1797265976662
mode: agent
backendId: opencode
sessionId: "ses_d8a9d7396ffeR5jLxPnmle0MmI"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Organizing ontology docs in vault"
usage: '{"usedTokens":66990,"contextWindow":200000,"updatedAt":1797266087464}'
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