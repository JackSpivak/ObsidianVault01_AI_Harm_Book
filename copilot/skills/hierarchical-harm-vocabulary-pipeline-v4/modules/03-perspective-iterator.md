# Module 03: Perspective Iterator / Synthesis (V4)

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
   - `harm_mechanism`
   - `domain_of_impact`
   - `debate_origin` (include turn/delta refs where applicable)
   - `broader_ids` / `narrower_ids` (asymmetrical; may be empty)
   - `neighbor_notes` (distinctions, absorption rationale, stop-condition)
   - `status`: `"enumerated_unmerged"`
4. Apply Saturation Gates before adding a child node: do not add synonyms, scale variants, ungrounded speculation, or cross-tradition duplicates.
5. **No single-child compression:** do not collapse two distinct extracted mechanisms into one node for neatness. If a node remains single-child, justify by Textual Provenance Gate.

### Phase C — Uptake-driven cross-examination sweeps
1. Execute sweeps along Dimension 5 friction lines using the P4 uptake schema. For each critique:
   - `target_node_id` / target concept
   - `steelman` — strongest version of the node's mechanism and provenance (what the node gets right, grounded in its source text)
   - `critique_type` — `omission` | `misclassification` | `over_abstraction` | `scope_collapse` | `duplicate`
   - `response` — the specific omission/misclassification/over-abstraction
   - `consequence` — `new_leaf` | `split` | `absorb` | `no_change` (with stop-condition) | `dissent`
2. Re-check each tradition's primary texts for documented impacts missing from the current tree (scope-integrity sweep).
3. Compare close neighbors to verify distinct causal mechanism / normative failure mode vs overlap/absorption case.
4. Add genuinely distinct new leaves with new IDs and `status: "enumerated_unmerged"`. For each new leaf, also append/link its source extraction in `ledger.raw_inventory` (or record `inventory_id`/notes) so discovery remains split from formatting.
5. When a candidate overlaps an existing leaf, keep the stronger canonical leaf and record comparison/absorption rationale in `neighbor_notes` rather than duplicating near-identical leaves.
6. When expansion is refused, record the stop-condition in `neighbor_notes` / iteration notes:
   - `ontological_distinction_fail` (synonym/scale/style only)
   - `textual_provenance_fail` (no primary-text anchor)
   - `inter_council_saturation` (already accounted for; no fresh tension)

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
Update `ledger.concepts`, `ledger.raw_inventory`, `ledger.candidate_deltas[]` (dispositions), `ledger.dissents[]` (handling/reasons), and `ledger.iteration_log`. Record `03-perspective-iterator` in `ledger.completed_stages`; advance `ledger.active_stage` to `"04-metadata-populator"` once saturation or pass limits are met.