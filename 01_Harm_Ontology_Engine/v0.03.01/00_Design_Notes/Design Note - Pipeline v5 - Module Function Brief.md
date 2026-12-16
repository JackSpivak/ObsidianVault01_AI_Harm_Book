---
type: design-note
status: accepted-with-stage-table
version: v0.03.01
created: 2026-12-13
updated: 2026-12-15
tags: [harm-ontology, design-note, pipeline-v5, top-down, modules, functional-brief]
related:
  - "[[Design Note - Pipeline v5 - Top-Down Stage Table]]"
  - "[[Handoff - Pipeline v5 Top-Down Proposal]]"
  - "[[Session - 2026-12-13 Pipeline v5 Top-Down Settlement]]"
  - "[[Design Note - Pipeline v5 - Design Process and Test Results]]"
  - "copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md"
---

# Design Note: Pipeline v5 — Module Function Brief

## How to read this

A functional description of proposed v5, module by module, at the level a module rewrite needs. Each module has a purpose, a rationale and its operational mechanics. Gates appear once, at the end, and only where v5 changes their function.

It adds no decisions. It restates [[Design Note - Pipeline v5 - Top-Down Stage Table]] in the order the modules run, and the table remains the authority on status and on what was settled.

Eight modules, no new stage: 02 gains a pass, 03 gains a phase, 03b loses its main job. The flow:

> 01 roster → 02 proposals → 02b deliberation → 03 admission, then realisation ⇄ 03a critique → 03b verification → 04 metadata → 05 export.

## 01 — Council instantiator

**Purpose.** Build and calibrate the roster, and fix each member's `tradition_boundary`.

**Rationale.** Every later gate assumes a member whose tradition is a bounded, citable corpus. R-10's drift was a stage-02 fault against a roster fact nobody had written down. Writing the boundary at 01 makes the check mechanical, and gives Pass A a defence against a hallucinated classification scheme.

**Mechanics.** Unchanged: the roster (five in the last run) at full budget with `rival_ids`, `centroid_note`, `dimension_word_counts`, `persona_budget`, `run_seed` and `deliberation_mode`; the rejection gate is untouched. Added: `tradition_boundary` per member — the works, corpora and languages the persona may cite *as its own*, what it may not, and a one-line note. Comparative knowledge is not forbidden; it may not source a proposal. That distinction keeps a comparative council possible while stopping a terma persona from sourcing Pali canon.

## 02 — Domain enumerator (two passes)

**Purpose.** Produce the proposal batch and its evidence, in two passes, without writing concepts or edges.

**Rationale.** The top-down order needs a tradition-attested top before there are leaves, and the anti-reductionist rule needs a flat mechanism pass that no grouping can truncate. One stage, because both passes run under the same roster, persona constraint and proposal gate; a separate stage would duplicate the boundary check and split one batch across two gates.

**Mechanics.**
- **Pass A, per member, isolated.** Up to five grouping proposals, each with `trace_attests: grouping`, a grouping statement, a boundary statement, a containment axis, or a `proposal_shortfall` record. No member sees another's output.
- **Consolidation.** `proposal_batches[]` records the presented inventory. Presentation only: no record is merged, deduplicated or reordered.
- **Pass B, per member, inventory in view.** The flat `raw_inventory[]` in its v4 shape without `candidate_parent_hints`, and three to five leaf proposals, each with `trace_attests: instance`, `harm_category_mechanism` (causal pathway, as the source states it) and `domain_of_impact`, tagged to a resolving grouping proposal id or explicitly `untagged` with a reason.
- **Throughout.** G-P1 at write time; `rejection_summary` counts in-place rejections. No turns, no `concepts`, no edges.
- **The caps are per pass.** Five groupings and three to five leaves, so a member may write up to ten proposals and a five-member roster about fifty. That number is what 02b's turn cap is set against, and why deliberation anchors on the grouping.

### Deliberative sequence and intent

02 stages the deliberation; it does not conduct it. The sequence is fixed, and each step asks one question before the next is allowed.

| # | Step | Actor | Writes | Intent |
|---|---|---|---|---|
| 1 | Grouping proposals (Pass A) | each member, isolated | grouping `concept_proposals[]` | surface the tradition's own divisions before any other tradition is visible |
| 2 | Consolidation | orchestrator | `proposal_batches[]` | present the whole inventory without merging a record; overlap is data, not noise |
| 3 | Leaf proposals (Pass B) | each member, inventory in view | `raw_inventory[]`, leaf proposals, tags | place the tradition's injuries against the best grouping available, including another member's |
| 4 | Batch close | orchestrator | `rejection_summary`, `proposal_shortfall` | make the shape of the batch auditable before anyone argues |

The sequence asks two questions in a fixed order: first what a tradition says its own divisions are, then where its injuries sit given every tradition's answer. The order is the proposal. A grouping is not inferred from a pile of leaves after the fact, and a leaf is not forced into whichever grouping was enumerated first.

Pass A is independent so the inventory is not a consensus document. Pass B is inventory-relative because placing an injury against a stated grouping is the mechanic. The only cross-member act inside 02 is a tag, and a tag is a claim, not an argument: it says "this belongs under that", and 02b is where the claim is tested. Friction begins in 02b.

## 02b — Deliberator

**Purpose.** Deliberate the proposal batch and produce the record admission consumes.

**Rationale.** One turn per proposal cannot be covered: fifteen turns against roughly fifty proposals. Inclusion is argued at the grouping, which is also the unit the 2026-12-12 proposal names for its deliberation round. Friction moves from mechanism distinctness to containment and attestation, which is where a top-down tree can actually be wrong.

**Mechanics.** Seeded rounds; at most three engagement turns per member per round; round 1 opens on a presented batch (`batch_id`); a turn targets a grouping and dispositions the leaves under it in `batch_outcome`; a trace reading is a turn output; a dissent may name a proposal (`proposal_ids`); `trajectory_hash` covers the new field order; no `concepts` writes. Output: `admission_recommendations[]` (contain, exclude, retag, merge groupings, split grouping, new concept, contest trace), `dissents[]`, `saturation_notes`, and `trace_readings[]`.

## 03 — Perspective iterator (admission, then realisation)

**Purpose.** Admit the batch into `concepts`, then realise the consequences of critique.

**Rationale.** The admitted set needs one creator, and admission must be followed immediately by critique coverage; a separate admission stage would end before 03a had seen anything it produced. Both jobs are `concepts` writes, so they share one stage and one exit condition.

**Mechanics.** *Phase 0, admission:* reads proposals, recommendations, readings and dissents; decides the node and each edge separately; writes `concepts`, `broader_ids`, `admission[]` (each record carrying its own `edge_decisions[]`) and the rejection reasons; passes G-A1 to G-A3 before Phase A begins. *Phase C, realisation:* `new_concept`, `split` with the distinctness and source check, `absorb`; writes `realised_by` and `last_changed_pass`; loops with 03a to a fixed point. One-way boundary: admission never edits an admitted concept, realisation never creates one without `admitted_from_proposal_id`.

## 03a — Critic

**Purpose.** Critique every admitted concept, grouping or leaf.

**Rationale.** This stage found the real faults in 2026-12-12: a misattributed citation, a paraphrase the source contradicted, a split that was a restatement, a node with no source. A grouping is also a claim: it can be false, too broad, duplicated, or a restatement of a narrower one.

**Mechanics.** One critique per concept; at most three concepts per member; seeded assignment; the five existing `critique_type` values; a `faulted_quote` that appears in the concept; permitted stop values enforced; consequences close through 03. Coverage includes groupings, and a grouping's proposer is excluded by the existing tradition-independence rule.

## 03b — Hierarchy verifier

**Purpose.** Verify and normalise the admitted structure.

**Rationale.** Placement is decided at admission, so 03b no longer chooses a parent. What remains is correctness, and independent proposals make cycles and redundant edges possible in a way v4's top-down placement could not.

**Mechanics.** Reads `concepts` only. Every concept is placed with resolving `broader_ids` or top with a `top_concept_justification`; the relation is acyclic; a parent's citation resolves. A `skos:broader` edge already implied by an attested chain of other edges is recorded as `redundant` and not exported: the record keeps it, the export does not. No leaf creation, no prose. `node_type` is written only on the 1B branch.

The redundancy rule is the one place this brief fills in a mechanic the table leaves at "normalises redundant edges". It removes nothing from the ledger, but it does decide which of two attested paths is exported, so it needs the author's sign-off with the rest.

## 04 — Metadata populator

**Purpose.** Populate the full property set the spec assigns to this stage.

**Rationale.** Admission is a verdict, not a record. One stage must own the spec's cardinality and word budgets, or no stage is judged against them.

**Mechanics.** Batches of four. `prov:wasDerivedFrom` points at the proposal and its trace; the boundary statement becomes `skos:scopeNote`; the gloss becomes `skos:definition` within budget; `verbOfInjury` is required only where `trace_attests: instance`; `authorFigure` is required on every attested concept; `metadata_complete` only when the spec is satisfied.

## 05 — Exporter

**Purpose.** Serialise the ledger to SKOS/TTL and report.

**Rationale.** Hand-written TTL is a defect. The export is the audit of the ledger, not a second author.

**Mechanics.** Script only. It emits `skos:broader` only on an edge that the admission record dispositions as attested: `broader_ids` carries ids, so the per-edge verdict and `reading_id` are read from `admission[].edge_decisions[]`, not inferred from the child. It reports groupings by attestation status, and records a redundant edge as redundant without exporting it. Proposal fields are ledger-only, so no predicate is added and `ho-def.ttl` is unchanged.

## Remaining proposed and residual gates

Only the gates whose function is new or changed. The preserved ones — 01's rejection gate, 02's mechanism and no-cross-examination gates, G-D1, G-D2, G-D5, P4, G-C1 to G-C6, G-C9, the 04 property gate and the 05 export gate — keep their v4 function and are not restated.

| Gate | Status | Runs | Function |
|---|---|---|---|
| G-P1 proposal validity | New | 02, at write time | A proposal has its minimum fields, a resolving quote record, a permitted `trace_attests`, `harm_category_mechanism` if a leaf, and a source inside the member's `tradition_boundary`. Fails into an in-place rejection, not a stage stop. |
| G-P2 tag accounting | Replaces G-H2 | 02 and 03 | Every leaf proposal has a resolving tag or an explicit `untagged_reason`; every grouping proposal is used by an admitted concept or carries a rejection reason. |
| G-A1 admission coverage | New; replaces P14 and G-D6 | 03 Phase 0 | Every valid proposal in a presented batch has exactly one disposition, and every grouping has a reading by a non-proposer. An unread grouping fails and forces another round rather than being dropped. |
| G-A2 grouping statement gate | New | 03 Phase 0 | A non-editorial `skos:broader` edge needs `trace_attests: grouping`, a grouping statement, and an attested reading by a member other than the proposer, recorded before admission. The reading itself stays manual. |
| G-A3 admitted provenance | New | 03 Phase 0 | Every admitted concept carries `admitted_from_proposal_id`, source member and text, a grouping statement if a grouping, an instance trace if a leaf. |
| G-D3 peripheral latching | Re-read | 02b | The latched premise must belong to the containment argument, not paraphrase the grouping label. |
| G-D4 anti-centroid | Re-read | 02b | The banned opening is the cross-tradition overlap; the entry used must be a containment or attestation disagreement. |
| G-D7 dissent | Extended | 02b | The dissent floor is unchanged; a dissent may name the proposal it disputes, and a named proposal must resolve. The trace dispute is its main use. |
| G-D8 replay | Extended | 02b | `trajectory_hash` is present and covers the new turn field order. |
| G-C7 located fault | Extended | 03a | The faulted quote must appear in the target's label, `source_text` or `neighbor_notes`; a grouping's statement is its `source_text`. |
| G-C8 type-specific evidence | Extended | 03a | The type's required evidence is present — for `misclassification`, both `misclassified_as` and `should_be`, which must name a grouping or a top HarmCategory; for `duplicate`, a `duplicate_of` that carries the overlap merge. The permitted-consequence map keeps its v4 shape with `new_leaf` read as `new_concept`. |
| G-H3 placement | Moved | 03b | Every concept has a resolving parent edge or a top HarmCategory justification written at admission. The gate verifies; it no longer chooses. |
| G-H5 attested citation | Retargeted | 03b | An attested parent's `source_member_id` resolves and `source_text` is non-empty. It checks that a citation exists, not what the passage says; G-A2 read the passage at admission. |
| G-H6 acyclic and resolving | Load-bearing | 03b | No dangling id, no self-tag, no cycle. Independent proposals make this a live check rather than a formality. |
| G-H4 1B guards | Conditional | 03b | Only on the branch that keeps Decision 1B: an editorial grouping needs a justification, an axis and a falsifier. Dropped with 1B. |

## What this brief does not do

It does not write module text and does not fix wording or budgets. It does not settle Decision 1B: G-H4 and 03b's `node_type` are conditional on it. The stage table's statuses, and the three verdicts behind them, remain the author's to accept or amend.
