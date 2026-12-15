# Module 02: Domain Enumerator (V5)

## Objective
Run granular, source-grounded enumeration of candidate harm types across the calibrated council so every tradition and archetype contributes distinct, non-reduced harm mechanisms. This stage produces discovery artifacts only: raw inventory and grounded projections. It does not build the tree.

## Core Rules (must hold)
- **Anti-Reductionist Scope Rule:** Do not reduce a tradition's harm view to its root metaphysical/spiritual thesis. Extract harms at the full scope explicitly documented in primary texts (physical, relational, political, metaphysical, institutional, etc.).
- **Anti-Symmetry Mandate:** No pre-prescribed branch counts, no uniform child counts, no forced balance. Jagged depth is required where provenance demands it (enforced later in synthesis; do not pre-shape the inventory toward symmetry).
- **Saturation & Convergence Gate:** Expand/stop using (1) Ontological Distinction Test, (2) Textual Provenance Gate, (3) Inter-Council Saturation Threshold. Record the applicable stop-condition when a candidate is held back.
- **Split Discovery from Formatting/Synthesis:** Produce the raw flat inventory before any tree/hierarchy. This module does not synthesize concepts.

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
   - `verb_of_injury` or `harm_category_mechanism` (concise causal/mechanism statement)
   - `domain_of_impact` (as documented: physical, relational, political, epistemic, ontological, institutional, etc.)
   - `extraction_notes`
   - `candidate_parent_hints` (optional; see step 5)
5. **Hint capture (loose gate, stage 02 only).** Record a `candidate_parent_hint` on an inventory item when a council member's **own words** identify a higher-level group that this harm falls under, in any phrasing. Examples that qualify: "one of many possible harms to the body"; "a harm of the psyche, as opposed to the body"; "a kind of injury to the polity". Each hint carries:
   - `hint_id` (e.g. `HINT-001`, stable within the run),
   - `hint_text` (the grouping as named, e.g. "harms to the body"),
   - `source_member_id` (the roster id of the member who named it),
   - `basis` (a **verbatim quotation** of the member's words that name the grouping).
   - `quote_record` (**required**, written at the moment the hint is captured): `member_id` (the same as `source_member_id`), `words` (the exact words the member used, copied character for character, and equal to `basis` after whitespace normalisation), and `source` (where the words came from: a persona dimension such as `roster R-03 mental_models`, a projection, or a turn id). The quote record is what 03b checks against. A hint without one fails the verbatim check and cannot be accounted for.
   - Copy the words from the member's own text. Do not reconstruct them from memory or from a summary. If the words cannot be located exactly in their source, the hint is not recorded.
   - **Never infer.** A grouping you notice yourself, because several items share a mechanism, is **not** a hint. Recording it would turn every shared mechanism into a "grouping". If no member said it, record nothing.
   - **Empty is normal.** Most items carry no hints. Do not invent one to fill the field.
   - **Do not drop a hint you have recorded.** Every hint is consumed by `03b-hierarchy` and must be adopted or rejected there with a reason. Recording one is a commitment that it will be used.
   - A hint is a lead, not a conclusion. Do not treat it as a parent, do not write `broader`, and do not decide whether the grouping is correct: that is `03b`'s job.

### Phase 2 — Grounded Projections (No Cross-Examination, No Synthesis)
1. For each roster member, record a brief projection grounded in their raw inventory items: the foundational mechanism(s) of harm they would foreground first, with inventory ids as anchors.
2. Projections are discovery context for stage 02b; they are not turns, not steelmans, not cross-examination, and not tree nodes.
3. Do not build `concepts`, do not assign concept IDs, do not create parent/child links, and do not run cross-examination. Cross-examination and uptake belong to `02b-deliberator`; synthesis belongs to `03-perspective-iterator`.

## Guardrails
- Focus on distinct causal mechanisms and normative failure modes, not umbrella labels alone.
- Keep `tradition` and `archetype` separate on every item.
- Preserve concrete impacts even when a tradition frames them as secondary.
- Do not force a top-level branch per tradition; branches emerge from evidence.
- Do not write `ledger.concepts` in this stage.
- Record a grouping only when a council member's own words name it (`candidate_parent_hints`, Phase 1 step 5). Never infer one from shared mechanisms, and never drop a recorded hint: 03b must adopt or reject each.

## Ledger Output
Write `ledger.raw_inventory` (and projection notes in `ledger.saturation_notes` or extraction notes as needed). Record `02-domain-enumerator` in `ledger.completed_stages`, and set `ledger.active_stage` to `"02b-deliberator"`. Do not append synthesized leaves to `ledger.concepts`.