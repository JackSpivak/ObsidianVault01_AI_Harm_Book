# Module 03: Perspective Iterator / Admission + Realisation (V5)

## Objective
Admit the deliberated proposal batch into `ledger.concepts`, then realise the consequences of critique. Stage 03 is the one creator of the admitted concept set. It writes admission verdicts first (Phase 0), then runs critique-realisation loops (Phase C) until no unrealised consequence remains.

## Core Rules (must hold)
- **One creator / one-way boundary.** Only 03 creates admitted concepts. Admission never edits an admitted concept's content. Realisation never creates a concept without an `admitted_from_proposal_id` (and a corresponding admission/realisation basis). 03b verifies; 04 populates metadata.
- **G-A1 admission coverage (binding).** Every valid proposal in a presented batch has exactly one disposition in `ledger.admission[]`: `admitted`, `merged`, or `rejected`. No `deferred` (P14). A batch verdict must list the ids it dispositions; an unread grouping fails the gate and forces another round (handled in 02b/iteration, not by skipping).
- **G-A2 edge attestation.** A non-editorial `skos:broader` edge is written only when the grouping statement is attested by a cited passage (`trace_attests: grouping`) and that attestation is recorded by a member other than the proposer (`trace_readings[]` with `verdict: attested`). An unattested edge is rejected in `admission[].edge_decisions[]`; the sourced child proposal is not deleted because one tag failed.
- **G-A3 containment axis.** A grouping recorded as `axis_unstated` may be admitted as a label but may not admit children until an axis is recorded.
- **P4 Uptake for Node Critique:** a critic may not dismiss/revise a node by label alone (see 03a). 03 realises critiques; it does not invent them.
- **No silent dissent drop (D8):** 02b/03a dissents are consumed. Adopted as split/revision => record rationale and concept changes. Not adopted => record concrete rejection reason. Surviving unresolved dissents remain in `ledger.dissents[]`.
- **Anti-Reductionist / Anti-Symmetry:** preserve distinct causal mechanisms; no forced symmetry; no single-child compression for neatness.

## Input
- `ledger.roster`
- `ledger.concept_proposals[]`, `ledger.proposal_batches[]`
- `ledger.raw_inventory[]` (read-only context)
- `ledger.admission_recommendations[]`, `ledger.trace_readings[]`, `ledger.turns[]` (read-only deliberation context)
- `ledger.dissents[]`
- `ledger.critiques[]` (consequences to realise; Phase C)
- `ledger.concepts[]` (current tree; may be empty on first admission)
- `ledger.admission[]` (existing records; append, do not rewrite history)

## Output
- `ledger.admission[]` (Phase 0 verdicts + edge decisions)
- `ledger.concepts[]` (admitted/realised concept records)
- updated `ledger.concept_proposals[].status` / rejection fields as applicable
- `ledger.admission_recommendations[]` dispositions (G-A1/G-D6)
- `ledger.dissents[]` handling/reasons
- `ledger.critiques[]` realisation fields
- `ledger.iteration_log[]`
- No TTL export. No metadata completion (`04` owns it).

## Procedure

### Phase 0 — Admission (before any realisation)
1. Read presented `proposal_batches[]` and all valid `concept_proposals[]` they contain. Read `admission_recommendations[]` and `trace_readings[]`.
2. For each admission recommendation, record a disposition (`adopted` / `rejected` with reason / `merged_into`) on the recommendation (G-D6/G-A1 consumption). Do not leave `deferred`.
3. For every valid proposal in a presented batch, write exactly one `admission[]` record (`proposal_id`, `decision`, `round_id`, `decider_member_ids`, `rationale`):
   - **admitted**: create one concept record. Set `concept_id` to a deterministic id (`CP-[NN]` / prefix form). Carry admitted trace/anchor and essentials:
     - `prefLabel`, `tradition`, `archetype`, `author_figure`, `source_text`
     - `harm_category_mechanism`, `harm_category_target_of_impact`, `harm_category_dimension_of_impact` (as available; 04 enforces required-by-trace obligations)
     - `judgment_signature`, `source_material`, `boundary_statement` (from proposal)
     - `admitted_from_proposal_id` (required), `trace_attests` (carried from proposal)
     - `broader_ids` / `narrower_ids` from attested tags only (see edge decisions)
     - `status: "admitted_metadata_pending"`
     - `neighbor_notes` / `debate_origin` / `last_changed_pass` as context
   - **merged**: record `merged_from_proposal_ids` and point at retained `concept_id`. Do not create a duplicate concept. Update retained concept only by adding provenance/reference notes if needed; do not rewrite admitted content.
   - **rejected**: record concrete reason; keep proposal record. No concept created.
4. **Edge decisions (per tagged grouping).** For each admitted leaf/grouping that carries `proposed_broader_ids` / tags:
   - write one `edge_decisions[]` entry per candidate edge (`child`, `grouping`, `decision`, `reason`, `reading_id`).
   - accept (`attested`) only when G-A2 holds (grouping trace attested; reading by a member other than proposer; reading predates admission record) and G-A3 allows children (grouping not `axis_unstated`).
   - reject unattested/axis_unstated edges with reason. The sourced child remains admitted when its own trace is valid.
   - write accepted edges into `broader_ids`/`narrower_ids` consistently.
5. **Top HarmCategory.** An admitted concept with no accepted broader edge is a top HarmCategory: it must carry a `top_concept_justification` (recorded at admission). "Top" is not a separate admission decision value.
6. **G-A3 check.** A grouping with `containment_axis: axis_unstated` may be admitted as a label (`admitted`) but all child-edge admissions under it are rejected until an axis is recorded.
7. Phase 0 completeness: every valid proposal in the presented batch has exactly one admission record; every recommendation has a disposition. Do not begin Phase C until G-A1–G-A3 pass for the admitted batch.

### Phase B - Discovery loop (intentional iteration)
Discovery is iterated on purpose, not by a one-off synthesis sweep. Each discovery round is a fresh offer round, not a re-enumeration of the existing set. The admitted set is the concept set; new concepts arise from admitted rounds and from Phase C realisation.

1. **Round trigger.** After Phase 0 admission of batch N and Phase C realisation settle, start round N+1 by returning to 02 (Pass A and Pass B) with the scope narrowed to territory not yet covered by admitted concepts. Proposals stay isolated per member, as in round 1. Scope narrowing does not exclude higher nodes: a round may propose a grouping above admitted concepts, which is then a parent for 03b placement.
2. **Distinctness.** Compare every new proposal against this run's admitted concepts (`ledger.concepts`) only. A proposal duplicating an admitted concept is rejected with reason, not admitted. Prior runs and named vocabularies are not compared.
3. **Admission.** Round N+1 proposals go through 02b (deliberation), Phase 0 admission (G-A1 to G-A3), and Phase C, exactly as round 1.
4. **Yield.** After each round compute `marginal_yield_pct = (new_distinct_concepts_admitted_in_round / total_concepts_before_round) * 100`.
5. **End condition.** Stop the discovery loop when marginal yield is below 10% for the round (the v4 end condition), or when every member has recorded a `proposal_shortfall` with `stop_condition: intra_council_saturation`. Record each round in `ledger.iteration_log` (`round_number`, `new_concepts_admitted`, `marginal_yield_pct`, `saturation_reached`, `saturation_gate`, notes).
6. **Safety cap.** Set a maximum round count in the run ledger (`ledger.discovery_max_rounds`) so the loop always terminates. Hitting the cap is recorded as `saturation_gate: round_cap_reached`, not as saturation.

New concepts also arise from admitted `new_concept`/split realisation in Phase C; those count toward yield in the round they are created.

### Phase C — Critique and realisation (03 + 03a loop)
Critiques are produced by `modules/03a-critic.md`; this stage owns realisation.

1. **Critic pass.** Run 03a over concepts that are new or whose content changed since last critiqued (G-C10). Every admitted concept is critiqued in the pass it is admitted (a pre-admission critique cannot exist).
2. **Realisation.** For each critique whose `consequence` is `new_concept`, `split`, or `absorb` and whose `realised_by` is still empty:
   - `new_concept` — create one concept only when backed by an admitted proposal/trace basis (set `admitted_from_proposal_id`, carry trace/anchor fields, status `admitted_metadata_pending`). `realised_by = [new_id]`. If no admitted basis exists, record rejection reason and do not create.
   - `split` — `split_form` recorded on critique:
     - `two_concepts`: narrow target to `split_into[0]`; create one concept per remaining entry with admitted trace/proposal basis; `realised_by` includes target and every new id.
     - `restatement`: rewrite target `harm_category_mechanism` / `neighbor_notes` to carry both parts explicitly; no new concept; `realised_by = [target_id]`.
   - `absorb` - mark target `status: "absorbed"`, set `absorbed_into`, `realised_by = [absorbing id]`. Absorbed concept is neither placed nor exported.
   - `promotion (leaf -> branch)` - when a newly admitted/realised concept is a narrower kind under an existing leaf, promote the leaf to a branch: re-articulate it as a grouping with `axis` and `harm_reading` covering the narrower case, preserve its original `admitted_from_proposal_id`/attestation, and record the promotion in `iteration_log`. Do not leave the narrower concept as an orphan sibling when containment is attested.
   - `no_change` / `dissent` - no concept created.
3. Every concept this stage writes/creates/rewrites gets `last_changed_pass = current pass number`.
4. **Termination.** Stop the critique loop when a critique pass produces no `new_concept`, `split`, or `absorb` (only `no_change`/`dissent`). Record each iteration in `iteration_log`. The discovery loop (Phase B) has its own end condition.
5. No advance to 03b while any critique has an unrealised consequence (G-C9).

### Phase D — Dissent handling (D8)
1. For each dissent (02b/03a), determine whether it implies a candidate split/revision or a contested admission edge.
2. If adopted, realise/update concepts (with admitted basis where a new concept is created) and record rationale.
3. If not adopted, record a concrete rejection reason; do not silently drop.
4. Preserve surviving unresolved dissents in `ledger.dissents[]` for 04/05.

### Phase E - Saturation
1. Marginal yield is measured per discovery round in Phase B: `(new_distinct_concepts_admitted_in_round / total_concepts_before_round) * 100`.
2. Mark `saturation_reached: true` when marginal yield is below 10% for the round **or** when remaining branches are blocked by Saturation & Convergence Gate conditions.
3. Record each round in `ledger.iteration_log` (`round_number`, `new_concepts_admitted`, `marginal_yield_pct`, `saturation_reached`, `saturation_gate`, notes).

## Guardrails
- No new concept without a textual anchor / admitted proposal trace basis (or explicit recorded inference from cited text where the stage contract allows it).
- No admitted concept content edited by admission after creation; realisation changes are the only post-admission content changes in 03.
- No single-child compression introduced for neatness.
- No forced symmetry.
- No undisposed admission recommendation, and no undisposed valid proposal in a presented batch.
- No `deferred` disposition.

## Ledger Output
Update `ledger.admission[]`, `ledger.concepts[]` (including `admitted_from_proposal_id`, `trace_attests`, `last_changed_pass`), `ledger.concept_proposals[]` statuses as needed, `ledger.admission_recommendations[]` dispositions, `ledger.dissents[]`, `ledger.critiques[]` realisation, and `ledger.iteration_log`. Record `03-perspective-iterator` in `ledger.completed_stages`; advance `ledger.active_stage` to `"03a-critic"` when critique is required, and to `"03b-hierarchy"` only when no critique has an unrealised consequence and Phase 0/realisation gates pass.