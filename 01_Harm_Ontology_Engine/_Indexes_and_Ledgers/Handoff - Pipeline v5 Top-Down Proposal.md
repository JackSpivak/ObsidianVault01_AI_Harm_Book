---
type: session
status: developing
tags: [handoff, pipeline-v5, proposal, top-down, HISL]
aliases: [Pipeline v5 Top-Down Handoff]
created: 2026-12-12
updated: 2026-12-16
workstream: Harm Ontology / pipeline v5 (top-down, tradition-attested classes)
latest_session: "[[Session - 2026-12-16 Pipeline v5 Scope, Harm Definition and Commentary Boundary]]"
parent_handoff: "[[Handoff - Harm Ontology]]"
---

# Handoff — Pipeline v5 top-down proposal

*Rolling, forward-facing note. Attach this note to start a new chat.*

## Status
- v5 is a **revision of v4**, not a rebuild. The skill is copied to `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/` (28 files), v4 is unchanged, and the first edit (v4 references replaced with v5) is recorded in `CHANGELOG.md`.
- The **top-down proposal** is recorded as a direction, not a decision: see [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]]. What has since been decided is in Settlement so far, below.
- The **stage table** is **accepted (2026-12-15)**: [[Design Note - Pipeline v5 - Top-Down Stage Table]] (§5/§6 + §9 implementation order). §1.2 was reconciled 2026-12-15 (target/dimension split + A/B/C/D carry-forward model); 1B was dropped.
- The **module function brief** carries the same verdict (accepted with the stage table): [[Design Note - Pipeline v5 - Module Function Brief]].
- The **design note** for v5 is [[Design Note - Pipeline v5 - Design Process and Test Results]], draft-in-design. Its §3 gap list and §5 open decisions still apply where not superseded by the accepted stage table/decisions.
- **2026-12-15 framing/capture discussion** (recorded, not a stage-table amendment): [[Session - 2026-12-15 Pipeline v5 Top-Down Framing and Capture Rules]] and [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]]. New top-down framing (user 0–6 sketch) was discussed against [[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]]; capture rules and a 4-bucket proposed-HarmCategory record were clarified; §1.2 of the stage table was reconciled to this model.

## Where we are
- v4's bottom-up order produced, on the last run, a tree with no roster-attested parent: two editorial groupings over eight placed concepts. See [[Decisions_Log]] (2026-12-12, failed comparison).
- The proposal reverses the order. Stage 02 produces **provisional high-level HarmCategories**, each sourced to the tradition's own classification literature. Leaves are then proposed against those groupings in a round, and the council deliberates their inclusion under the `skos:broader` groupings.
- The author's goals: preserve the modular structure, the dialog mechanics, the balance of generation and friction, and source traceability, as far as possible. Modification is expected.

## Settlement so far (2026-12-13)

Everything below was settled in the 2026-12-12/13 design conversation and is not re-litigated by a new session. Where the earlier text of this note says "class", read **HarmCategory**.

### Confirmed by the author

1. **HarmCategories all the way up.** A broader HarmCategory is a `skos:Concept` in the same scheme as a narrower one — not an `owl:Class`, not a separate layer. The tradition's classification literature is the *source* of a grouping; the grouping becomes a concept like any other. Test and rationale: [[Classes and Concepts - How Elements Are Represented]]. No level numbers in the vocabulary; generality is read from edges.
2. **One proposals array.** Stage 02 writes `concept_proposals[]`. The v4-era `class_proposals[]` key is not carried forward, and there is no stored node type: generality is read from `proposed_broader_ids`, and a node's role is derived at export from `broader_ids`/`narrower_ids`.
3. **Admission is a recorded deliberation outcome, not a stage-02 side effect (option 1).** Stage 02 writes proposals only; 02b deliberates them; a later stage writes `concepts`. Stage 02's existing "no `concepts` writes" contract is preserved intact. A proposal that is never admitted still exists in the record as a rejected proposal.
4. **02b is preserved in its slot with its target changed, not run twice.** Element changes already agreed:
   - `grounded_in_proposal_ids[]` alongside `grounded_in` (a member may anchor a turn to a proposal, not only to a concept);
   - `target_proposal_ids` alongside `target_concept_ids`;
   - `new_leaf` → `new_concept`;
   - `proposal_ids` on dissents, so a dissent can name the proposal it disputes;
   - G-D4's banned opening re-reads as cross-tradition overlap on a HarmCategory;
   - `trajectory_hash` field order updated to match.
5. **Five per member is a proposal cap, not a branch quota.** The v4 branch-quota reading is dropped: a member is not required to end with five admitted children, and a stage does not fail for having fewer. Anti-Symmetry rule 2 (the re-offer/withdrawal bound) stays in force. *What a member records when its tradition documents fewer than five groupings is now settled*: a `proposal_shortfall` record, no stage failure, no re-offer. See the stage table, §5.
6. **Terminology rule in force** (`SKILL.md` Core V5 Rules 4): in prose about HarmCategory or `skos:Concept` vocabulary, a HarmCategory is never called a class at any generality. The `ho:nodeType` token was renamed to match: `editorialUpperClass` → `editorialBroaderHarmCategory`, key `editorial_broader_harm_category_exemptions`. Recorded in the v5 `CHANGELOG.md`, Edit 2.

### Settled 2026-12-13, second pass

7. **Untraced proposals are rejected in place** — verdict confirmed, with one distinction added. A proposal whose own trace fails is rejected in place with `textual_provenance_fail` and the claimed `trace_attests` value (`grouping` or `instance`). A proposal whose own trace holds but whose tag fails is admitted, and the **edge** is rejected. Stage 02 may reject a malformed proposal; only admission may reject a well-formed one, which is why this does not breach item 3. Reasoning and record shapes: [[Design Note - Pipeline v5 - Top-Down Stage Table]] §1.1.
8. **Proposal-grade fields at stage 02, full obligations only at 04** — verdict confirmed. The proposal record, and the fields deliberately excluded from it, are fixed in the same note, §1.2. The boundary statement survives admission as the concept's scope note.
9. **Admission is 03 Phase 0, not a separate stage** — settled. One creator for the admitted set (v4 split it between 03 for leaves and 03b for inferred parents); admission is followed immediately by critique coverage of what it admitted; the gate boundary is kept by ordering; admission never edits an admitted concept and realisation never creates one without an `admitted_from_proposal_id`.

### Capacity finding (decided by the above, but worth stating)

02b's round 1 is one turn per member. With up to ~55 proposals from five members, one opening turn cannot cover the batch. The anchor is therefore **the member's proposal batch as a whole**, not one proposal, and the cap of three engagement turns per member per round is a structural under-coverage, not a tuning choice. Any stage table must say how batch-level anchoring is recorded. *Done, in the stage table §2:* one `proposal_batches[]` record per round, `turns[].batch_id` and `target_proposal_ids[]`, and a `batch_outcome` that lists the ids it dispositions.

### Applied decisions / clarifications (2026-12-15, not stage-table amendments)

4. **`ho:harmMechanism` renamed to `ho:harmCategoryMechanism` (applied).** Namespace stays `ho:` (schema/definition namespace; `hovoc:` is concept-instance namespace). "Assessed..." rename rejected because the property is category-level. Core schema (`ho-def.ttl`), v5 spec/modules/scripts/fixtures, and v5 stage table/module brief updated; v4/history not rewritten. v5 `CHANGELOG.md` Edit 3.
5. **Capture model clarified (direction, pending stage-table integration).** Three layers: (1) citation/trace anchor, (2) placement-judgment evidence, (3) narrative-grounding material. Rule: capture evidence at proposal/admission time; compose metadata at 04. 04 is target-state a constrained renderer/validator (render only from frozen source-visible material + admitted placement/edge decisions; no outside reconstruction). Placement-independence test: finalize early only if true under retag/promote-to-top/move/merge. Field classification and 4-bucket proposed-HarmCategory record (A anchor, B judgment-signature JSON — canonical list in [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]] §5, C early-finalized source-grounded narrative/provenance, D placement/process placeholders) recorded in [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]].
6. **HISL (S47) logged as TOP PRIORITY open issue.** Harm Impact-Scope-Locus Cluster: `ho:domainOfImpact` enum/meaning drift, `socialScope`, `developmentalAltitude`/Integral altitude, `moralCircle`, scope-validity axes, "harmful effect locus" (unmapped), note dims #1 Object Class / #9 Emergent Scope. Must be resolved before fixing `domain_of_impact` and mapping judgment-signature dimensions. See [[v0.03.01 — Feature Roadmap and Change Ledger]] S47.
7. **HISL/S47 partial decision (2026-12-15, recorded).** For v5 HarmCategory impact modeling, `ho:domainOfImpact` is decomposed into `ho:harmCategoryTargetOfImpact` (who/what is harmed; specific `dul:Entity` subclass, not `dul:Entity` itself, not limited to `dul:Object`) and `ho:harmCategoryDimensionOfImpact` (how/in what dimension/capacity harm is manifested; controlled term/enum, reconciliation pending). Both are category-local HarmCategory type properties. `ho:harmCategoryOrganizationlLevelOfImpact` is deferred (open/TBD). This unblocks the v5 judgment-signature target/dimension mapping for this slice; remaining S47 collisions stay open. See [[Decisions_Log]] 2026-12-15.

### Open — after the table

1. **Decision 1B — settled (2026-12-15, dropped).** No editorial-parent fallback in v5 pipeline. Overlap resolved by merging attested groupings. `ho:verbOfInjury` required only where `trace_attests: instance` (not for `trace_attests: grouping`); `ho:authorFigure` required for every attested concept. `node_type`/`editorialBroaderHarmCategory` to leave schema on v5 implementation; G-H4/checks removed. See [[Decisions_Log]] 2026-12-15.
2. **Rule 4's placement.** Recommended: move it out of "Core V5 Rules (apply to all stages)" into its own section, and drop "apply to all stages" from its heading, because the heading asserts the universality the rule denies. One-line edit, no effect on the table.
3. **P7's containment axis.** Now required per grouping and used to resolve overlap; the axis vocabulary (`mechanism`, `locus`, `remedy`) is still a proposal, not a decision.
4. **HISL/S47 (top priority, partially resolved 2026-12-15).** **Settled (slice):** `ho:domainOfImpact` is decomposed for v5 HarmCategory impact modeling into `ho:harmCategoryTargetOfImpact` (who/what is harmed; value = specific `dul:Entity` subclass, not `dul:Entity` itself, not limited to `dul:Object`) and `ho:harmCategoryDimensionOfImpact` (how/in what dimension/capacity harm is manifested; controlled term/enum, reconciliation pending). Both are category-local HarmCategory type properties. `ho:harmCategoryOrganizationlLevelOfImpact` is deferred (open/TBD). This slice unblocks the v5 judgment-signature target/dimension mapping. **Still open:** #11 level-of-organization axis, harmful effect locus, #10 emergent scope vs social/spatial/scale-validity axes, subject-level mapping for `socialScope`/`developmentalAltitude`/`moralCircle`, and DimensionOfImpact enum reconciliation/migration; `ho:domainOfImpact` remains legacy in core schema until migration is decided. See [[Decisions_Log]] 2026-12-15.
5. **Judgment-signature-to-schema mapping.** Map the canonical judgment-signature dimensions (see [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]] §5; extensible, not a fixed count) to existing `ho:` fields / derived values / proposal-only judgment fields / new schema candidates (esp. #3 Mechanism Type vs `ho:harmCategoryMechanism`; #1 Target / #2 Dimension vs legacy `ho:domainOfImpact`; #10/#11 S47-sensitive).
6. **Proposal signature timing.** Decide required-at-candidate-admission / required-before-promotion / 04-composed-only for A/B/C/D buckets.
7. **Conversation dynamics for 0–6 sketch.** Decide whether deliberation and generation co-occur in one turn or remain stage-separated; define record/gate shape.

## Next step

**Priority sequence (2026-12-15, recorded):** build several spoke (perspective/tradition) harm-category vocabularies first (spoke-building skill in progress). Hub design is the next priority after several spoke vocabularies exist, so there is sufficient infrastructure and real spoke outputs to test spoke→hub mapping. Use the common judgment-signature/facet properties (`ho:harmCategoryTargetOfImpact`, `ho:harmCategoryDimensionOfImpact`, `ho:harmCategoryMechanism`) as the comparison surface; see [[Design Note - Faceted Harm Hub Vocabularies and OWL Attachment (open)]] and [[Decisions_Log]] 2026-12-15.

1. **[Done 2026-12-15] Stage table accepted** — [[Design Note - Pipeline v5 - Top-Down Stage Table]] §5–§6 accepted (with §1.2 reconciled; 1B dropped).
2. **[Done 2026-12-15] Module function brief accepted** — [[Design Note - Pipeline v5 - Module Function Brief]] carries the same verdict.
3. **Implement in §9 order when ready** (one v5 `CHANGELOG.md` edit per step): schema → 02 → 02b → 03 → 03b → 04/05+spec → scripts/fixtures. Resolve remaining open items as they are encountered (Rule 4 placement, P7 containment-axis vocabulary, judgment-signature mapping/timing, 0–6 conversation dynamics, remaining HISL/enum reconciliation, test corpus/matched rerun, source-grounded terms, naming).
4. **No implementation done in this session.** Skill files/schemas/scripts remain unchanged except prior recorded v5 edits.

## Decisions the new conversation must respect
- The proposal is **not decided**. The new conversation proposes; the author decides.
- **Source traceability is required.** A HarmCategory must be sourced to a passage that states the grouping. A grouping without one is `untraced` and may not carry a `skos:broader` edge as if attested.
- **Do not restore the editorial-parent route as the default.** Decision 1B editorial parents are an option the author has not settled (design note §5.1). The proposal exists to avoid relying on them.
- **Do not overwrite v4.** All v5 work stays in the v5 folder and is recorded in its changelog.
- **Record, do not rely on chat.** Each stage's output is a record in the ledger, as in v4.
- **Terminology (scoped).** In prose about HarmCategory or `skos:Concept` vocabulary, a HarmCategory is never called a class at any generality: write **broader / narrower / top HarmCategory**, and call a tradition's documented grouping a **grouping**. Outside that subject the word is ordinary (the model layer, `owl:Class`, class hierarchies). Stated in `SKILL.md` Core rule 4. There is no lint, so this rule is held by hand, in this note and in every session.

## Flags carried from v4 (do not resolve silently)
- Persona drift: R-10's terma persona drew on Pali/Sanskrit Buddhism. Stage 02 needs a persona constraint. *Addressed in the stage table:* `tradition_boundary` on each roster member, checked by G-P1.
- Untraced output: R-11 returned all-untraced material. Traceability must be a gate, not prose. *Addressed:* G-P1 rejects in place and a counted `rejection_summary` reports it.
- Hint channel: never exercised. A top-down stage 02 still needs a hint-equivalent, or the claim that the channel is preserved is false. *Replaced, not merely kept:* a member-named grouping is now a grouping proposal, and a leaf's tag is `proposed_broader_ids`; G-P2 cannot pass vacuously.
- Imported terms: "role" and "function" were used without their sources. The grouping inventory must not repeat this. *Still open* (design note §5.4).
- Confounds from the 2026-12-12 comparison (model mismatch, inventory shape) apply to any test of v5: a matched rerun is needed before v5 is compared with v4. *Still open.*

## 2026-12-16 — scope, harm frame and commentary boundary (recorded)

A separate thread from the top-down stage table: the **council-run harm pipeline** (the `hierarchical-harm-vocabulary-pipeline-v5` skill, run `hovoc-v5-classical-council-20261215-7c4e`). Settled and recorded in [[Decisions_Log]] (2026-12-16) and [[Session - 2026-12-16 Pipeline v5 Scope, Harm Definition and Commentary Boundary]]:

- **Scope:** categories of harm, not harm. Harms are the instances the categories classify.
- **Frame:** a harm is a setback to a target that a **perspective** assigns value to. Valuation is perspective-relative; no perspective is privileged; the bearer's own valuation is a perspective only where attestable. Kinds of target and perspective are proposed by the traditions. Setback forms: diminishment, destruction, obstruction, ruin, deprivation. Full text in SKILL.md "Domain Scope and Harm Definition".
- **Boundary:** foundational texts (5–8, quote sources) plus qualifying academic commentary (support only). A quote may come from commentary only if its citation resolves to a foundational text in the member's boundary (`via_commentary`).
- **Stage 02 text-checking:** coverage map, whole-text classification scan, axis statement. Foundational division rule: at least three core kinds, each stated in the member's texts as a basic category, none reducible to another.
- **Skill and gate:** SKILL.md, modules 01 and 02, and `check-proposals.ps1` now carry these. Changelog Edit 20.

**Gate state at close:** G-P1 fails on six Lucretius proposals (ros-06) that cite Bailey's introduction, which is commentary with no `via_commentary` block. G-P2 passes. Stage 02 has not been regenerated under the foundational division rule.

**Open for the next session:**
1. Repair the six Lucretius proposals: re-source to *De Rerum Natura*, or add a `via_commentary` block.
2. Add `kind`, `aliases` and `harm_definition` to `schemas/ledger-schema.json` (not yet declared).
3. Regenerate stage 02 under the foundational division rule, then redo 02b and 03.
4. Source Padmasambhava and Marpa (`pending_roster`): Padmasambhava has no clean free primary text; Marpa's Chang Milarepa copy is OCR-garbled, Hevajra root tantra English is pending (84000), Chakrasamvara English not found.
5. Check Part 2 note sections 1–5 and 9 against a saved transcript when one exists; sections 6–8 are marked paraphrase.

The Part 2 design note is at `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 2 - Scope, Harm Definition, Boundary and Text-Checking Rules.md`.

## Read first
0. [[Session - 2026-12-16 Pipeline v5 Scope, Harm Definition and Commentary Boundary]] — the council-run harm pipeline's settlements of 2026-12-16 (above).
1. [[Design Note - Pipeline v5 - Top-Down Stage Table]] — the settlements, the stage and gate tables, G-A2, and the implementation order.
2. [[Design Note - Pipeline v5 - Module Function Brief]] — the same design module by module: purpose, rationale, mechanics, 02's sequence, and the changed gates.
3. [[Session - 2026-12-13 Pipeline v5 Top-Down Settlement]] — the short record of what was settled and what awaits the author.
4. [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]] — the proposal as stated, and the points left for the next session.
5. [[Design Note - Pipeline v5 - Design Process and Test Results]] — the test results and the v5 gap list.
6. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md` — what has changed in the v5 copy so far.
7. [[Design Note - Dialog and Enumeration Mechanics (decided)]] — the v4 dialog mechanics to preserve or adapt.
8. [[Decisions_Log]] — the 2026-12-12 failed-comparison entry.

## Previous sessions
- [[Session - 2026-12-16 Pipeline v5 Scope, Harm Definition and Commentary Boundary]] — the council-run harm definition, categories-of-harm scope, commentary boundary, and text-checking steps.
- [[Session - 2026-12-13 Pipeline v5 Top-Down Settlement]] — the three verdicts and the stage table, proposed.
- [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]] — the top-down proposal, recorded as a direction.
- 2026-12-12 — the Opening Share test, its failed comparison, and the v5 copy (see the design note and the Decisions_Log).
