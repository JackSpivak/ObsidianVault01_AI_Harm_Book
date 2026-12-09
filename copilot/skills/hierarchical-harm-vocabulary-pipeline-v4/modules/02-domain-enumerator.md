# Module 02: Domain Enumerator (V4)

## Objective
Run granular, source-grounded enumeration of candidate harm types across the calibrated council so every tradition and archetype contributes distinct, non-reduced harm mechanisms, then synthesize them into an asymmetrical candidate hierarchy.

## Core Rules (must hold)
- **Anti-Reductionist Scope Rule:** Do not reduce a tradition's harm view to its root metaphysical/spiritual thesis. Extract harms at the full scope explicitly documented in primary texts (physical, relational, political, metaphysical, institutional, etc.).
- **Anti-Symmetry Mandate:** No pre-prescribed branch counts, no uniform child counts, no forced balance. Jagged depth is required where provenance demands it.
- **Saturation & Convergence Gate:** Expand/stop using (1) Ontological Distinction Test, (2) Textual Provenance Gate, (3) Inter-Council Saturation Threshold.
- **Split Discovery from Formatting:** Produce the raw flat inventory before any tree/hierarchy.

## Procedure

### Phase 1 — Granular Source-Text Decomposition (Raw Inventory)
1. Read `ledger.roster` and the domain framing in `ledger`.
2. For each roster member, scan their anchored primary texts/canonical doctrines and extract every distinct **verb of injury, pathological mechanism, or mode of suffering** explicitly documented.
3. **Mandatory Multi-Node Generation:** Every major primary text corpus must yield at least **two** distinct causal mechanisms unless the Textual Provenance Gate explicitly justifies fewer (record justification in `extraction_notes`).
4. Do **not** merge, cluster, or tree these yet. Record each extracted item in `ledger.raw_inventory` with:
   - `inventory_id` (deterministic, e.g., `INV-[FIG]-01`)
   - `prefLabel`
   - `tradition`
   - `archetype`
   - `author_figure`
   - `source_text` (primary text / doctrine / rule anchor)
   - `verb_of_injury` or `harm_mechanism` (concise causal/mechanism statement)
   - `domain_of_impact` (as documented: physical, relational, political, epistemic, ontological, institutional, etc.)
   - `extraction_notes`

### Phase 2 — Deliberation (Projections + Cross-Examination)
1. **Turn 1 (Projections):** Each expert declares their tradition's foundational mechanism(s) of harm, grounded in the raw inventory.
2. **Turn 2 (Cross-Examination):** Experts challenge omissions and conflations. Explicitly test for missing somatic, psychical, epistemic, ontological, and institutional impacts as they arise from texts (not as pre-prescribed branches). Record `debate_origin` notes.

### Phase 3 — Asymmetrical Synthesis (Hierarchy Construction)
1. Group raw inventory items into candidate concept leaves/nodes only after Phase 1 inventory exists.
2. Assign each concept a deterministic ID (e.g., `CP-01`, `[PREFIX]-[NN]`).
3. For each candidate leaf/node, record:
   - `id`
   - `prefLabel`
   - `tradition` / `archetype` / `author_figure`
   - `source_text`
   - `harm_mechanism`
   - `domain_of_impact`
   - `debate_origin`
   - `broader_ids` / `narrower_ids` (asymmetrical; may be empty)
   - `neighbor_notes` (distinctions, absorption rationale, stop-condition)
   - `status`: `"enumerated_unmerged"`
4. Apply Saturation Gates before adding a child node: do not add synonyms, scale variants, ungrounded speculation, or cross-tradition duplicates.
5. **No single-child compression:** do not collapse two distinct extracted mechanisms into one node for neatness. If a node remains single-child, justify by Textual Provenance Gate.

## Guardrails
- Focus on distinct causal mechanisms and normative failure modes, not umbrella labels alone.
- Keep `tradition` and `archetype` separate on every item.
- Preserve concrete impacts even when a tradition frames them as secondary.
- Do not force a top-level branch per tradition; branches emerge from evidence.

## Ledger Output
Write `ledger.raw_inventory`, append synthesized leaves to `ledger.concepts`, record `02-domain-enumerator` in `ledger.completed_stages`, and set `ledger.active_stage` to `"03-perspective-iterator"`.
