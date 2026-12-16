---
epoch: 1797381401086
mode: agent
backendId: opencode
sessionId: "ses_d83b996c0ffe5FICgq5sbZ0m3D"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Pipeline v5 top-down proposal"
usage: '{"usedTokens":18758,"contextWindow":200000,"updatedAt":1797382494830}'
---

**user**: read handoff
<!-- copilot-message {"notes":["01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md"]} -->
[Timestamp: 2026/12/15 17:36:41]

**ai**: 

## [[Handoff - Pipeline v5 Top-Down Proposal]]

**Workstream:** Harm Ontology / pipeline v5 (top-down, tradition-attested classes)  
**Status:** developing (updated 2026-12-15)  
**Latest session:** [[Session - 2026-12-15 Pipeline v5 Top-Down Framing and Capture Rules]]

### Status
- v5 is a **revision of v4** (copied to `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/`, v4 unchanged; first v5 changelog edit recorded).
- **Top-down proposal** is recorded as a direction, not a decision ([[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]]).
- **Stage table** drafted, not accepted: [[Design Note - Pipeline v5 - Top-Down Stage Table]] (settles untraced-proposal verdict, proposal-grade-field verdict, disposition locus; proposes stage/gate mapping).
- **Module function brief** drafted alongside: [[Design Note - Pipeline v5 - Module Function Brief]] (8 modules, 02 deliberative sequence, remaining proposed/residual gates).
- **v5 design note** remains draft-in-design: [[Design Note - Pipeline v5 - Design Process and Test Results]] (§3 gaps, §5 open decisions still apply).
- 2026-12-15 framing/capture discussion recorded (not a stage-table amendment): [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]].

### Where we are
- v4 bottom-up run produced a tree with no roster-attested parent (two editorial groupings over eight placed concepts; see [[Decisions_Log]] 2026-12-12 failed comparison).
- Proposal: reverse order — Stage 02 produces **provisional high-level HarmCategories** sourced to tradition classification literature; leaves proposed/tagged against them; council deliberates inclusion under `skos:broader` groupings.
- Goal: preserve modular structure, dialog mechanics, generation/friction balance, and source traceability as far as possible.

### Settlement so far (not re-litigated)
- **Confirmed (author):** (1) HarmCategories all the way up (`skos:Concept` in same scheme; no level numbers; generality from edges). (2) One `concept_proposals[]` array (no `class_proposals[]`, no stored node type). (3) Admission is a recorded deliberation outcome, not a stage-02 side effect (02 proposes; 02b deliberates; later stage writes `concepts`). (4) 02b preserved in slot with target changed (`grounded_in_proposal_ids[]`, `target_proposal_ids`, `new_concept`, `proposal_ids` on dissents, G-D4 re-read, `trajectory_hash` updated). (5) Five per member is a proposal cap, not a branch quota; shortfall handled by `proposal_shortfall` record (no failure/no re-offer). (6) Terminology rule in force: never call a HarmCategory a “class” in vocabulary prose; `ho:nodeType` token renamed (`editorialBroaderHarmCategory`).
- **Settled 2026-12-13:** (7) Untraced proposals rejected in place (`textual_provenance_fail`; own-trace fail vs tag-fail distinction; edge rejection vs admission). (8) Proposal-grade fields at 02, full obligations only at 04 (boundary statement survives as scope note). (9) Admission is 03 Phase 0 (one creator for admitted set; gate boundary kept by ordering; admission never edits an admitted concept).
- **Capacity finding:** 02b round 1 can’t cover ~55 proposals in one turn per member; anchor is member’s proposal batch as a whole (`proposal_batches[]`, `batch_id`/`target_proposal_ids[]`, `batch_outcome`).
- **Applied 2026-12-15 (not stage-table amendments):** (4) `ho:harmMechanism` renamed to `ho:harmCategoryMechanism` (namespace stays `ho:`; v5 spec/modules/scripts/fixtures updated; v4/history not rewritten). (5) Capture model clarified (citation/trace anchor; placement-judgment evidence; narrative-grounding material; 04 as constrained renderer/validator target; 4-bucket proposed-HarmCategory record A–D). (6) **HISL (S47) logged as TOP PRIORITY** (domain/impact/scope/locus collisions; subject level; resolve before fixing `domain_of_impact` / mapping 9 signature dimensions).

### Open (after the table)
1. **Decision 1B** (editorial parents fallback) — recommended dropped; `verbOfInjury` contradiction resolvable by conditioning on `trace_attests`.
2. **Rule 4 placement** — move out of “Core V5 Rules (apply to all stages)”.
3. **P7 containment axis** — required per grouping, used to resolve overlap; axis vocabulary (`mechanism`, `locus`, `remedy`) still proposed.
4. **HISL/S47 (top priority)** — resolve before mapping 9 judgment-signature dimensions or revising `domain_of_impact`.
5. **9-dimension-to-schema mapping** (#1–#9 to existing/derived/proposal-only/new fields).
6. **Proposal signature timing** (A/B/C/D buckets: candidate admission / before promotion / 04-composed-only).
7. **Conversation dynamics for 0–6 sketch** (deliberation+generation in one turn vs stage-separated; record/gate shape).

### Next step
1. Author accepts/amends/rejects the stage table ([[Design Note - Pipeline v5 - Top-Down Stage Table]] §5–§6), including **G-A2 Grouping Statement Gate**.
2. Author accepts/amends the module function brief ([[Design Note - Pipeline v5 - Module Function Brief]]) (same verdict as table).
3. On acceptance, implement in stage-table §9 order (schema → 02 → 02b → 03 → 03b → 04/05+spec → scripts/fixtures), one `CHANGELOG.md` edit per step.
4. **Do not implement before acceptance.**

### Decisions/constraints to respect
- Proposal **not decided**; author decides.
- **Source traceability required** (grouping sourced to passage stating grouping; untraced cannot carry attested `skos:broader` edge).
- **Do not restore editorial-parent route as default** (1B unsettled).
- **Do not overwrite v4**; all v5 work stays in v5 folder + v5 changelog.
- **Record, don’t rely on chat** (ledger records per stage).
- **Terminology (scoped):** in HarmCategory/`skos:Concept` vocabulary prose, never call a HarmCategory a class; use broader/narrower/top HarmCategory and “grouping”.

### Flags carried from v4
- Persona drift (R-10) — addressed in table via `tradition_boundary` checked by G-P1.
- Untraced output (R-11) — addressed: G-P1 rejects in place + counted `rejection_summary`.
- Hint channel never exercised — replaced (member-named grouping is a proposal; leaf tag `proposed_broader_ids`; G-P2 can’t pass vacuously).
- Imported terms (“role”, “function”) without sources — **still open**.
- Confounds from 2026-12-12 comparison (model mismatch, inventory shape) — **still open**; matched rerun needed before v5/v4 comparison.
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md"]} -->
[Timestamp: 2026/12/15 17:36:41]

**user**: what is the current decision required for open decision 4
[Timestamp: 2026/12/15 17:53:54]

**ai**: **Open decision 4 (HISL/S47, top priority)** — per [[Handoff - Pipeline v5 Top-Down Proposal]] and [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]]:

### Decision required now
Resolve the **Harm Impact-Scope-Locus (HISL) cluster** before mapping the 9 judgment-signature dimensions or revising `domain_of_impact`. The decision is not just a field rename; it is a cluster resolution with an explicit choice for each colliding term/axis:

1. **Subject level** — does the term belong to a **HarmCategory type**, a **lens/perspective**, or an **assessed-harm instance**?
2. **Canonical definition** — what the term means (one definition per term).
3. **Enum/vocabulary reconciliation** — which controlled values apply (and which existing values are drift/conflict).
4. **Mapping decision** — reuse an existing `ho:` field, derive it, keep it proposal-only/judgment-signature-only, or add a new schema field.
5. **Migration path** — how to handle conflicting draft/schema values already in use.

### Colliding members to resolve (S47)
From [[v0.03.01 — Feature Roadmap and Change Ledger]] (S47, HISL):
- `ho:domainOfImpact` — HarmCategory property (sphere of life harmed). Core enum: `bodily/psychic/relational/political/material/spiritual`; v5 draft drifted to `physical/relational/political/epistemic/institutional/ontological`; historical ledgers used ad hoc values.
- `ho:socialScope` — perspective/lens axis (social group size/level).
- `ho:developmentalAltitude` / Integral altitude (`int:altitude`, Wilber) — perspective/lens axis (developmental/value inclusiveness).
- `moralCircle` — perspective/lens axis (which beings count).
- `spatialScope` / `temporalScope` / `scaleValidity` — perspective/lens scope-validity axes.
- “harmful effect locus” — ambiguous sketch term, unmapped.
- Note dim **#1 Object Class** (kind of entity affected) and note dim **#9 Emergent Scope** (individual vs systemic/group-level).

### Why it blocks
- Blocks a clean HarmCategory judgment signature and `domain_of_impact` field definition (v5 proposal/signature design).
- Blocks v5 open items 5 and 6 in the handoff (9-dimension-to-schema mapping; proposal signature timing depends on what is finalized where).
- Active semantic drift spans core schema (`ho-def.ttl`/spec), v5 proposal record, v5 judgment-signature design, and perspective schema (per S47).

*Note:* the roadmap ledger currently contains a numbering collision (another row is also labeled S47, “Remedy-harm recursion”); the handoff/distillation reference the HISL cluster S47 above.
<!-- copilot-message {"tools":["grep (search): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md","grep (search): 01_Harm_Ontology_Engine/_Working_Notes","glob (search)","grep (search): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules.md","grep (search): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Top-Down Stage Table.md","grep (search): 01_Harm_Ontology_Engine/v0.03.01/v0.03.01 — Feature Roadmap and Change Ledger.md","grep (search): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01 — Feature Roadmap and Change Ledger.md"]} -->
[Timestamp: 2026/12/15 17:53:54]