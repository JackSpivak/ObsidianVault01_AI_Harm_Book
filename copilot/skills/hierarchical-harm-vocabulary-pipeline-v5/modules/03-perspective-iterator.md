# Module 03: Perspective Iterator / Synthesis (V5)

## Objective
Synthesize the asymmetrical candidate hierarchy from the raw inventory and deliberation deltas, then run uptake-driven sweeps that test existing nodes against rival viewpoints, surface overlooked harms, and detect saturation without symmetry or reductionist collapse.

This stage owns tree construction. Stage 02 produces inventory; stage 02b produces turn records, candidate deltas, and dissents; this stage disposes of those deltas and writes `concepts`.

## Core Rules (must hold)
- **P14 Consumption Gate (binding):** Every `candidate_delta` from 02b must receive a disposition in the same pass: `adopted`, `rejected` with a reason, or `merged_into` another delta. A delta with no disposition is a hole and the pass fails. `deferred` is not a disposition.
- **P4 Uptake for Node Critique:** A critic may not dismiss or revise a node by label alone. Every node-critique must name the target node, steelman the node's mechanism and provenance (strongest version the author/tradition would accept), then show the omission, misclassification, or over-abstraction.
- **Anti-Reductionist Scope Rule:** During sweeps, actively recover concrete physical/relational/political/institutional harms that were collapsed into metaphysical root theses.
- **Anti-Symmetry Mandate:** New branches may be deep or shallow; do not normalize shape. No pre-prescribed branch counts.
- **Saturation & Convergence Gate:** Use the three stop-conditions as the primary saturation test.
- **No silent dissent drop (D8):** 02b produces `dissents[]`. This stage consumes them as candidate splits/revisions and records a rejection reason for each it does not adopt. Surviving dissents remain in `ledger.dissents[]` for stage 04/05.

## Input
- `ledger.roster`
- `ledger.raw_inventory`
- `ledger.turns[]` (read-only trajectory context)
- `ledger.candidate_deltas[]`
- `ledger.dissents[]`
- `ledger.critiques[]` (consequences to realise; Phase C)
- `ledger.concepts` (current tree; may be empty on first synthesis)

## Procedure

### Phase A — Delta disposition (P14, first)
1. Read all `candidate_deltas[]` with null disposition.
2. For each delta, record one disposition:
   - `adopted` — delta is realized in the tree (create/update/split/absorb concept as specified). Record `disposition_reason` and the resulting concept id(s) in notes/rationale context.
   - `rejected` — do not realize. Record a concrete `disposition_reason` (why the mechanism is not distinct / not grounded / already accounted for / out of scope). Rejection requires a reason.
   - `merged_into` — delta is the same proposal as another delta. Set `merged_into_delta_id` and `disposition_reason`.
3. Do not leave any delta undisposed. Do not mark `deferred`.

### Phase B — Asymmetrical synthesis (tree construction/revision)
1. Build or revise `ledger.concepts` from `raw_inventory` plus adopted deltas. Group raw inventory items into candidate concept leaves/nodes only after the inventory exists.
2. Assign each concept a deterministic ID (e.g., `CP-01`, `[PREFIX]-[NN]`).
3. For each candidate leaf/node, record:
   - `id`
   - `prefLabel`
   - `tradition` / `archetype` / `author_figure`
   - `source_text`
   - `harm_category_mechanism`
   - `domain_of_impact`
   - `debate_origin` (include turn/delta refs where applicable)
   - `broader_ids` / `narrower_ids`: leave empty. Stage 03 does not place; 03b-hierarchy is the only writer of `broader_ids` and `narrower_ids` (Decision 3B).
   - `neighbor_notes` (distinctions, absorption rationale, stop-condition)
   - `status`: `"enumerated_unmerged"`
4. Apply Saturation Gates before adding a child node: do not add synonyms, scale variants, ungrounded speculation, or cross-tradition duplicates.
5. **No single-child compression:** do not collapse two distinct extracted mechanisms into one node for neatness. If a node remains single-child, justify by Textual Provenance Gate.

### Phase C — Critique and realisation (the 03 ↔ 03a loop)
Critiques are produced by `modules/03a-critic.md`; **this stage owns their realisation.** The pair runs to a fixed point: critique, realise, re-critique what changed, repeat. The sweep mechanics (steelman, critique types, stop-conditions) live in 03a and are not repeated here.

1. **Critic pass.** Run 03a over the concepts that are new or whose content changed since they were last critiqued (G-C10). Each critique carries `pass_number`.
2. **Realisation.** For each critique whose `consequence` is `new_leaf`, `split` or `absorb` and whose `realised_by` is still empty:
   - `new_leaf` — create one concept carrying the proposed mechanism: new id, `status: "enumerated_unmerged"`, `neighbor_notes` stating what distinguishes it from its closest neighbour. `realised_by` = `[new_id]`.
   - `split` — the form is recorded on the critique as `split_form`:
     - `two_concepts` — the target held two mechanisms. Narrow the target to `split_into[0]`, and create one concept per remaining entry. `realised_by` includes the target and every new id.
     - `restatement` — the parts are stages of one mechanism, or one part is an existing concept. Rewrite the target's `harm_category_mechanism` (and `neighbor_notes`) to carry both parts explicitly. No new concept. `realised_by` = `[target_id]`.
   - `absorb` — the target is merged into `duplicate_of`: `status: "absorbed"`, `absorbed_into`, `realised_by` = `[absorbing id]`. An absorbed concept is neither placed nor exported.
3. Every concept this stage writes, creates or rewrites gets `last_changed_pass` = the current pass number.
4. **Termination.** The loop stops when a critique pass produces no `new_leaf`, `split` or `absorb` (every consequence `no_change` or `dissent`), or when Phase E's yield rule fires. Record each iteration in `iteration_log`.
5. No advance to 03b while any critique has an unrealised consequence (G-C9).

### Phase D — Dissent handling (D8)
1. For each dissent produced by 02b, determine whether it implies a candidate split/revision.
2. If adopted as a split/revision, update concepts and record the adoption rationale.
3. If not adopted, record a concrete rejection reason on/alongside the dissent record (do not silently drop it).
4. Preserve surviving unresolved dissents in `ledger.dissents[]` for stage 04 metadata and stage 05 export (`ho:dissentingMember`).

### Phase E — Saturation
1. Track marginal yield per pass:
   - Compute `(new_distinct_leaves_in_pass / total_leaves_before_pass) * 100`.
   - Mark `saturation_reached: true` when marginal yield is below 10% across a full pass **or** when remaining branches are blocked by Saturation & Convergence Gate conditions.
2. Record pass in `ledger.iteration_log` with `pass_number`, `new_concepts_added`, `marginal_yield_pct`, `saturation_reached`, `saturation_gate`, and notes.

## Guardrails
- No new node without a textual anchor or an explicit, recorded inference from a cited text.
- No single-child compression introduced during iteration.
- No forced symmetry across branches/traditions.
- No node critique without a steelman of mechanism and provenance.
- No undisposed candidate delta.

## Ledger Output
Update `ledger.concepts` (including `last_changed_pass` and any `realised_by` consequences), `ledger.raw_inventory`, `ledger.candidate_deltas[]` (dispositions), `ledger.dissents[]` (handling/reasons), `ledger.critiques[]` (realisation), and `ledger.iteration_log`. Record `03-perspective-iterator` in `ledger.completed_stages`; advance `ledger.active_stage` to `"03a-critic"` on exit from Phase C, and to `"03b-hierarchy"` only once no critique has an unrealised consequence and saturation or pass limits are met.