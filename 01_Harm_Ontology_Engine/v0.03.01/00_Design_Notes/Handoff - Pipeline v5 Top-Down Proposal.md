---
type: session
status: developing
tags: [handoff, pipeline-v5, proposal, top-down]
aliases: [Pipeline v5 Top-Down Handoff]
created: 2026-12-12
updated: 2026-12-13
workstream: Harm Ontology / pipeline v5 (top-down, tradition-attested classes)
latest_session: "[[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]]"
parent_handoff: "[[Handoff - Harm Ontology]]"
---

# Handoff — Pipeline v5 top-down proposal

*Rolling, forward-facing note. Attach this note to start a new chat.*

## Status
- v5 is a **revision of v4**, not a rebuild. The skill is copied to `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/` (28 files), v4 is unchanged, and the first edit (v4 references replaced with v5) is recorded in `CHANGELOG.md`.
- The **top-down proposal** is recorded as a direction, not a decision: see [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]]. What has since been decided is in Settlement so far, below.
- The **design note** for v5 is [[Design Note - Pipeline v5 - Design Process and Test Results]], draft-in-design. Its §3 gap list and §5 open decisions still apply, and this proposal changes how several of them are answered.

## Where we are
- v4's bottom-up order produced, on the last run, a tree with no roster-attested parent: two editorial groupings over eight placed concepts. See [[Decisions_Log]] (2026-12-12, failed comparison).
- The proposal reverses the order. Stage 02 produces **provisional high-level classes**, each sourced to the tradition's own classification literature. Leaves are then proposed against those classes in a round, and the council deliberates their inclusion under the `skos:broader` classes.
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
5. **Five per member is a proposal cap, not a branch quota.** The v4 branch-quota reading is dropped: a member is not required to end with five admitted children, and a stage does not fail for having fewer. Anti-Symmetry rule 2 (the re-offer/withdrawal bound) stays in force. *What a member records when its tradition documents fewer than five groupings is not settled here* — it is schema work, listed under Next step.
6. **Terminology rule in force** (`SKILL.md` Core V5 Rules 4): in prose about HarmCategory or `skos:Concept` vocabulary, a HarmCategory is never called a class at any generality. The `ho:nodeType` token was renamed to match: `editorialUpperClass` → `editorialBroaderHarmCategory`, key `editorial_broader_harm_category_exemptions`. Recorded in the v5 `CHANGELOG.md`, Edit 2.

### Capacity finding (decided by the above, but worth stating)

02b's round 1 is one turn per member. With up to ~55 proposals from five members, one opening turn cannot cover the batch. The anchor is therefore **the member's proposal batch as a whole**, not one proposal, and the cap of three engagement turns per member per round is a structural under-coverage, not a tuning choice. Any stage table must say how batch-level anchoring is recorded.

### Agreed in principle, verdict not stated explicitly

- **Untraced proposals are rejected in place**, with `textual_provenance_fail` and a `trace_attests` value of `grouping` or `instance`, rather than silently promoted or dropped. The author has not said "yes" in so many words; treat as a recommendation until confirmed.
- **Proposal-grade fields at stage 02, full obligations only on admission.** Stage 02 proposals carry what is needed to judge them (label, gloss, proposed broader ids, the cited passage); the full property set is populated at 04, after admission. A boundary statement (what the proposal excludes) is retained after admission as the concept's scope note.

### Open — settle these before writing the stage table

1. **Disposition locus.** Does 03 Phase 0 carry out admission (current recommendation), or is admission its own stage between 02b and 03?
2. **Decision 1B.** Does [[Design Note - Dialog and Enumeration Mechanics (decided)]] §1's editorial broader HarmCategory survive at all now that any member may propose a broader HarmCategory with a grouping trace? If it does, does it keep its exemptions? Today `editorial_broader_harm_category_exemptions` still exists in the spec, which contradicts "every admitted concept carries `authorFigure` and `verbOfInjury`". Recorded as a contradiction, not resolved.
3. **Rule 4's placement.** It sits under "Core V5 Rules (apply to all stages)" while declaring that it does not govern the model layer. Move it to its own section, or qualify the heading.

## Next step (first task in the new conversation)

1. **Settle the three open items above** — disposition locus, Decision 1B, rule 4 placement — in that order, since the first two change the stage table.
2. **Build the stage-by-stage table.** For each v4 stage and gate, state **preserved**, **replaced** or **dropped**, and why. In particular:
   - **Stage 02** — the grouping inventory. Output schema for `concept_proposals[]`, including a required trace on the grouping itself (`trace_attests: grouping`). Define what a member does when its tradition documents fewer than five groupings.
   - **The proposal round** — how a proposal is tagged to a broader HarmCategory, and how an untagged candidate is treated.
   - **Stage 02b** — the deliberation round against proposals, applying the settled element changes and stating what friction looks like against a broader HarmCategory rather than a leaf.
   - **Gates** — which of G-C7 to G-C10, G-H2, G-H3, G-H5 and G-H6 are preserved, replaced or dropped. **Name the traceability gate that replaces the leaf-level source check for a broader HarmCategory.** This is the gate the whole proposal turns on: a grouping without a grouping statement may not carry a `skos:broader` edge as if attested.
   - **Overlap** — several members naming the same broader HarmCategory is the expected case, resolved in deliberation (not by restricting stage 02), and recorded.

## Decisions the new conversation must respect
- The proposal is **not decided**. The new conversation proposes; the author decides.
- **Source traceability is required.** A class must be sourced to a passage that states the grouping. A class without one is `untraced` and may not carry a `skos:broader` edge as if attested.
- **Do not restore the editorial-parent route as the default.** Decision 1B editorial parents are an option the author has not settled (design note §5.1). The proposal exists to avoid relying on them.
- **Do not overwrite v4.** All v5 work stays in the v5 folder and is recorded in its changelog.
- **Record, do not rely on chat.** Each stage's output is a record in the ledger, as in v4.
- **Terminology (scoped).** In prose about HarmCategory or `skos:Concept` vocabulary, a HarmCategory is never called a class at any generality: write **broader / narrower / top HarmCategory**, and call a tradition's documented grouping a **grouping**. Outside that subject the word is ordinary (the model layer, `owl:Class`, class hierarchies). Stated in `SKILL.md` Core rule 4. There is no lint, so this rule is held by hand, in this note and in every session.

## Flags carried from v4 (do not resolve silently)
- Persona drift: R-10's terma persona drew on Pali/Sanskrit Buddhism. Stage 02 needs a persona constraint.
- Untraced output: R-11 returned all-untraced material. Traceability must be a gate, not prose.
- Hint channel: never exercised. A top-down stage 02 still needs a hint-equivalent, or the claim that the channel is preserved is false.
- Imported terms: "role" and "function" were used without their sources. The class inventory must not repeat this.
- Confounds from the 2026-12-12 comparison (model mismatch, inventory shape) apply to any test of v5: a matched rerun is needed before v5 is compared with v4.

## Read first
1. [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]] — the proposal as stated, and the points left for the next session.
2. [[Design Note - Pipeline v5 - Design Process and Test Results]] — the test results and the v5 gap list.
3. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md` — what has changed in the v5 copy so far.
4. [[Design Note - Dialog and Enumeration Mechanics (decided)]] — the v4 dialog mechanics to preserve or adapt.
5. [[Decisions_Log]] — the 2026-12-12 failed-comparison entry.

## Previous sessions
- [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]] — the top-down proposal, recorded as a direction.
- 2026-12-12 — the Opening Share test, its failed comparison, and the v5 copy (see the design note and the Decisions_Log).
