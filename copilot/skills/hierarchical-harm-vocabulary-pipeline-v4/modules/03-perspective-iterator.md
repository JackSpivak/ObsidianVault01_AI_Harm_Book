# Module 03: Perspective Iterator (V4)

## Objective
Run iterative passes (Pass 2, Pass 3, and beyond) that test existing harm leaves against rival viewpoints, surface overlooked harms, check neighbor boundaries, and detect saturation without symmetry or reductionist collapse.

## Core Rules (must hold)
- **Anti-Reductionist Scope Rule:** During sweeps, actively recover concrete physical/relational/political/institutional harms that were collapsed into metaphysical root theses.
- **Anti-Symmetry Mandate:** New branches may be deep or shallow; do not normalize shape.
- **Saturation & Convergence Gate:** Use the three stop-conditions as the primary saturation test.

## Procedure
1. Read `ledger.roster`, `ledger.raw_inventory`, and `ledger.concepts`.
2. Execute cross-examination sweeps along Dimension 5 friction lines:
   - Ask rival traditions/archetypes what harm mechanisms each existing leaf misses, misclassifies, or over-abstracts.
   - Re-check each tradition's primary texts for documented impacts missing from the current tree (scope-integrity sweep).
   - Compare close neighbors to verify distinct causal mechanism / normative failure mode vs overlap/absorption case.
3. Add genuinely distinct new leaves with new IDs and `status: "enumerated_unmerged"`. For each new leaf, also append its source extraction to `ledger.raw_inventory` (or link via `inventory_id`/notes) so discovery remains split from formatting.
4. When a candidate overlaps an existing leaf, keep the stronger canonical leaf and record comparison/absorption rationale in `neighbor_notes` rather than duplicating near-identical leaves.
5. When expansion is refused, record the stop-condition in `neighbor_notes` / iteration notes:
   - `ontological_distinction_fail` (synonym/scale/style only)
   - `textual_provenance_fail` (no primary-text anchor)
   - `inter_council_saturation` (already accounted for; no fresh tension)
6. Track marginal yield per pass:
   - Compute `(new_distinct_leaves_in_pass / total_leaves_before_pass) * 100`.
   - Mark `saturation_reached: true` when marginal yield is below 10% across a full pass **or** when remaining branches are blocked by Saturation & Convergence Gate conditions.

## Guardrails
- No new node without a textual anchor or an explicit, recorded inference from a cited text.
- No single-child compression introduced during iteration.
- No forced symmetry across branches/traditions.

## Ledger Output
Update `ledger.concepts`, `ledger.raw_inventory`, and `ledger.iteration_log`; record `03-perspective-iterator` in `ledger.completed_stages`; advance `ledger.active_stage` to `"04-metadata-populator"` once saturation or pass limits are met.
