# Module 03b: Hierarchy Verifier (V5)

## Objective
Verify and normalise the admitted structure. Placement is decided at admission (03 Phase 0), so this stage does not choose parents. It checks correctness: every concept is placed or justified as top, citations resolve, the broader relation is acyclic, and redundant edges are marked (not exported).

## Core rules (must hold)

- **Order is required.** Run only after `03-perspective-iterator` has completed Phase 0 admission and any required realisation (no unrealised critique consequences). This stage never adds a leaf/concept and never creates parent proposals.
- **Verify, don't invent.** 03b reads `concepts` and `admission[]`. It may normalise edge records (mark redundant) and may fail the gate with specific ids; it does not silently rewrite admission verdicts.
- **No 1B editorial branch.** Decision 1B is dropped. No `node_type`, no `editorialBroaderHarmCategory`, no hint-accounting channel.
- **Attested parent citation.** A parent/grouping concept that another concept names in `broader_ids` must have a resolvable source citation (`source_member_id` in roster; non-empty `source_text`). The gate checks citation existence/resolution, not the interpretive reading.
- **Redundant edge rule.** A `skos:broader` edge that is already implied by an attested chain of other attested edges is recorded as `redundant` (in `admission[].edge_decisions[]`, decision `redundant`, with reason) and not exported. The record keeps it; the exporter does not emit it.
- **No prose generation.** This stage writes structural verification outcomes only.

## Input
- `ledger.concepts[]` (read primary; structural fields only)
- `ledger.admission[]` (edge decisions / readings)
- `ledger.concept_proposals[]` (trace/quote context for verification)
- `ledger.roster` (member ids for citation resolution)

## Procedure

### Step 1 — Placement check
For every concept:
- **Placed:** `broader_ids` is non-empty and every parent id exists in `concepts`.
- **Top-level with recorded reason:** `broader_ids` is empty and `top_concept_justification` is non-empty (states why no parent was adopted / why top).
- Fail G-H3 on any concept with neither.

Also apply the leaf/branch test: if a concept's `harm_reading`/axis covers another concept as a narrower kind of setback, containment should be an attested grouping edge (or flagged for stage 03 realisation), not an unrelated sibling/top-level peer. A broader/grouping node must have `organizing_capacity: yes` (SKILL 2b) with a recorded `axis` and `harm_reading`. When a former leaf is promoted to branch, preserve its original attestation/proposal link and record promotion in `iteration_log`.

### Step 2 — Citation / attestation check
For every concept that is used as a parent (named in any other concept's `broader_ids`):
- confirm `source_member_id` resolves in `ledger.roster[].id` (or is an explicit documented source anchor as allowed by schema)
- confirm `source_text` is non-empty
- for non-top grouping concepts, confirm `trace_attests` and source evidence are present
Fail G-H5 on unresolved citation.

### Step 3 — Cycle and resolution check
- Verify every id in `broader_ids` / `narrower_ids` resolves to an existing concept.
- Verify the broader relation is acyclic (a self-loop is a cycle).
Fail G-H6 on dangling ref or cycle.

### Step 4 — Redundant edge normalisation
1. For each concept with `broader_ids`, determine whether any direct broader edge is implied by an attested chain of other accepted/attested edges.
2. If redundant, record/update the corresponding `admission[].edge_decisions[]` entry as `decision: "redundant"` with reason (e.g. "implied by attested chain X -> Y -> Z"). Keep the record; do not delete it.
3. Ensure exporter-facing structure excludes redundant edges (exporter reads edge decisions; 03b may also normalise `broader_ids`/`narrower_ids` only if consistent with the redundancy record and documented in notes — prefer recording redundancy in admission decisions as source of truth).
4. Do not mark a non-implied edge redundant.

### Step 5 — Gate run
Run the 03b gate scripts (updated in §9 step 7). Do not advance on failure. Report failing gate and specific ids.

## Gates

**G-H1 — Order.** 03 is completed; every concept to be verified exists in `ledger.concepts`; Phase 0 admission complete (no undisposed valid proposal in presented batches). Fail if missing.

**G-H3 — Placement (mechanical).** Every concept is either placed (non-empty, resolving `broader_ids`) or top-level with a non-empty `top_concept_justification`.

**G-H5 — Citation of attested parents/groupings (mechanical).** Every parent cited by `broader_ids` has a resolvable source member citation and non-empty `source_text`.

**G-H6 — Acyclic and resolving (mechanical).** `broader_ids`/`narrower_ids` resolve to existing concept ids, and the broader relation has no cycle.

**G-H2 (v4 hint accounting) — removed.** Hint channel removed in v5.

**G-H4 (Decision 1B suggested-node guards) — removed.** 1B dropped in v5.

## Ledger output
Write/normalise structural verification outcomes in `ledger.concepts` (only where needed for consistency) and `ledger.admission[].edge_decisions[]` (redundant markings). Record `03b-hierarchy` in `ledger.completed_stages`; set `ledger.active_stage` to `"04-metadata-populator"` only when G-H1, G-H3, G-H5, G-H6 pass.

If any gate fails, do not advance. Report the failing gate and the specific ids.

## What this stage does not do
- It does not populate prose metadata (`skos:definition`, scope note rendering, etc.). That is stage 04.
- It does not export. That is stage 05.
- It does not create concepts or choose parents.
- It does not apply Decision 1B editorial-node machinery.
