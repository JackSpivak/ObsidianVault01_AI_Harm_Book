# Module 03: Perspective Iterator

## Objective
Run iterative passes (Pass 2, Pass 3, and beyond) that test existing harm leaves against rival viewpoints, check neighbor boundaries, surface overlooked harms, and detect saturation.

## Procedure
1. Read existing `ledger.concepts` and `ledger.roster`.
2. Execute cross-examination sweeps along Dimension 5 friction lines:
   - Ask rival traditions/archetypes what harm mechanisms each existing leaf misses or misclassifies.
   - Compare close neighbors to verify whether a candidate represents a distinct mechanism or an overlap/absorption case.
3. Add genuinely distinct new leaves with new IDs and `status: "enumerated_unmerged"`.
4. When a candidate closely overlaps an existing leaf, keep the stronger canonical leaf and record the comparison/absorption rationale in `neighbor_notes` rather than duplicating near-identical leaves.
5. Track marginal yield per pass:
   - Compute `(new_distinct_leaves_in_pass / total_leaves_before_pass) * 100`.
   - Flag `saturation_reached: true` when marginal yield is less than 10% across a full pass or when max passes are reached.

## Ledger Output
Update `ledger.concepts` and `ledger.iteration_log`, record `03-perspective-iterator` in `ledger.completed_stages`, and advance `ledger.active_stage` to `"04-metadata-populator"` once saturation or pass limits are met.
