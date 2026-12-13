---
name: hierarchical-harm-vocabulary-pipeline-v5
description: "V5: Coordinate a multi-stage, cross-platform workflow that builds a calibrated expert council, performs granular source-text harm decomposition, runs anti-reductionist asymmetrical enumeration/iteration, and populates a spec-defined concept property schema while preserving full provenance in a single state ledger. Use when building or extending a harm taxonomy/vocabulary with strict textual grounding, asymmetry, and saturation gates."
---

# hierarchical-harm-vocabulary-pipeline-v5

## Purpose
Coordinate a multi-stage, cross-platform workflow that builds a calibrated expert council, decomposes primary texts into concrete harm mechanisms, synthesizes a strictly asymmetrical harm hierarchy, iterates to saturation, and populates the concept property set declared in `schemas/concept-property-spec.json` while preserving full provenance in a single state ledger. The property set is count-agnostic: a property is added by adding a spec entry, never by renumbering a fixed block. Serialization is its own gated stage: the ledger is exported to SKOS/TTL only by `scripts/export-ttl.ps1` (stage `05-exporter`), using predicates declared in `ho-def.ttl`.

This V5 pipeline prevents the common failure modes: high-altitude philosophical reductionism, symmetric/flat taxonomies, single-node compression of rich traditions, and summary-first generation.

## Core V5 Rules (apply to all stages)

### 1. Anti-Reductionist Scope Rule (Scope Integrity)
When extracting harms from the primary texts of each tradition, you are strictly forbidden from reducing a tradition's view of harm solely to its root metaphysical or spiritual thesis (e.g., dismissing physical or structural impacts merely because a thinker considers externals to be secondary).

You must extract harms at the full scope of what the tradition's canonical texts explicitly document as suffering or injury in lived reality—whether physical, relational, political, or metaphysical. Do not collapse concrete impacts into abstract philosophical summaries.

### 2. Structural & Asymmetry Rules (Anti-Symmetry Mandate)
- **Zero Pre-Prescribed Categories:** You are strictly forbidden from pre-allocating a fixed number of primary branches, upper-level categories, or children per node.
- **Organic Provenance-Driven Growth:** Upper-level branches and sub-branches must emerge asymmetrically based solely on the density, granularity, and historical weight of the traditions' primary texts.
- **Jagged Architecture Required:** Uneven branch depths (e.g., one branch extending 4 levels deep with 8 micro-mechanisms, another terminating at Level 1 because the tradition treats it as unitary) are mandatory proof of authentic textual grounding.

### 3. Saturation & Convergence Gate (Stopping Rules)
A branch or sub-branch stops expanding only when it satisfies one of these three explicit stop-conditions:
1. **The Ontological Distinction Test:** Splitting the category further would merely generate synonyms, stylistic variations, or scale changes rather than a distinct causal mechanism or normative failure mode.
2. **The Textual Provenance Gate:** The distinction cannot be anchored to a named primary text, canonical axiom, or institutional rule within the tradition's historical corpus (no speculative inflation).
3. **The Inter-Council Saturation Threshold:** Competing traditions on the council independently recognize the phenomenon as fully accounted for under an existing node without generating fresh analytical tension.

Record the applicable stop-condition in `neighbor_notes` / `saturation_notes` when a branch is held back.

### 4. Terminology Rule (Scoped to Vocabulary Prose)
<!-- terminology-check:off -->
This rule governs prose whose subject is HarmCategory or `skos:Concept` vocabulary development. It does not govern the model layer.
1. **In that subject a HarmCategory is never called a class**, at any generality. Write **HarmCategory**, or **broader** / **narrower** / **top** HarmCategory, matching `skos:broader`; do not use level numbers. A tradition's documented grouping is a **grouping**; the passage that states it is a **grouping statement**.
2. **Outside that subject, class is an ordinary word** and is used plainly: the model layer's `owl:Class` elements, class hierarchies, class-versus-individual decisions, domain and range.
3. **In mixed prose**, qualify once and then be consistent: "the model's OWL classes" and "the vocabulary's HarmCategories".
4. **Tokens follow the same line.** A vocabulary-layer token must not contain class. A model-layer token may: `ho:nodeType` values name a node's structural role, so `editorialUpperClass` stands (see the v5 CHANGELOG, Edit 2).
5. **The rule is checked, not promised.** `scripts/check-terminology.ps1` reads this file and modules 02, 02b, 03, 03a, 03b, 04, 05. It skips this block and allows a line that carries `owl:Class` or the marker `<!-- terminology-ok -->`.
<!-- terminology-check:on -->

## Stage Sequence & Gates
Run stages strictly in order unless explicitly resuming from a saved ledger state:

1. `01-council-instantiator` (`modules/01-council-instantiator.md`)
   - Input: Domain scope, target council size, and `schemas/ledger-schema.json`.
   - Output: Calibrated roster (`Historical Figure`, `Tradition`, `Archetype`, and 5 dimensions at full budget) written to `ledger.roster`, with `dimension_word_counts`, `rival_ids`, `centroid_note`, and the run's `persona_budget`; `run_seed` (4 lowercase hex chars) and `deliberation_mode` recorded in the ledger.
   - Gate: Rejection gate. Reject any member under budget, any umbrella tradition, any Rules block with no tradition-grounded prohibition, any Blind Spots block naming no roster rival, any centroid note every member would accept, and any duplicate `(Tradition, Archetype)` or figure. A rejected member does not enter the roster "to be fixed later".

2. `02-domain-enumerator` (`modules/02-domain-enumerator.md`)
   - Input: `ledger.roster` and domain framing.
   - Output: Phase 1 raw flat inventory (`ledger.raw_inventory`) of extracted harm mechanisms/verbs of injury with primary-text anchors, plus per-member projections grounded in that inventory. No tree synthesis, no `concepts` writes.
   - Gate: Every roster member yields at least two distinct causal mechanisms unless Textual Provenance Gate explicitly justifies fewer; raw inventory exists for the active scope; no pre-prescribed branch counts; no cross-examination and no tree synthesis in this stage.
   - Advance: set `ledger.active_stage` to `"02b-deliberator"`.

3. `02b-deliberator` (`modules/02b-deliberator.md`)
   - Input: `ledger.roster`, `ledger.raw_inventory`, `ledger.concepts` (read-only), `ledger.run_seed`, `ledger.deliberation_mode`.
   - Output: `ledger.turns[]` (append-only turn records = utterances), `ledger.candidate_deltas[]`, `ledger.dissents[]`, `ledger.saturation_notes`, `ledger.trajectory_hash`. No `concepts` writes.
   - Gate: G-D1 uptake (non-opening turns have `target_turn_id` + steelman), G-D2 no-repeat move, G-D3 peripheral latching (not thesis paraphrase), G-D4 anti-centroid entry (banned opening named + different entry used), G-D5 quorum (deep: ≥2 consecutive valid rounds, ≥3 valid turns each; single-round explicitly limited; 3-turn floor is invented/labelled), G-D7 dissent (≥2 or explicit none-with-rationale; 2-dissent floor invented/labelled), G-D8 replay (`trajectory_hash` present; structural choices logged/derivable from seed). `deliberation_mode: none` records reason and skips deliberation.
   - Advance: set `ledger.active_stage` to `"03-perspective-iterator"`. G-D6 (P14 delta consumption) is enforced in stage 03.

4. `03-perspective-iterator` (`modules/03-perspective-iterator.md`)
   - Note: stage 03 no longer places hierarchy. Placement belongs to `03b-hierarchy`.
   - Input: `ledger.roster`, `ledger.raw_inventory`, `ledger.turns[]`, `ledger.candidate_deltas[]`, `ledger.dissents[]`, and current `ledger.concepts`.
   - Output: Asymmetrical candidate concept tree/leaves in `ledger.concepts` (synthesis), plus additional non-overlapping leaves from uptake-driven sweeps; neighbor comparison/absorption/saturation notes; delta dispositions; dissent handling.
   - Gate: P14 consumption — every `candidate_delta` has a disposition in the same pass (`adopted` / `rejected` with reason / `merged_into`); no "deferred". P4 uptake — every node-critique names target node, steelmans mechanism/provenance, then states omission/misclassification/over-abstraction. Stop when marginal new leaf discovery drops below 10% across a full sweep **or** when Saturation & Convergence Gate conditions are met for remaining open branches (record which). Asymmetry and scope integrity must hold.
   - Phase C: this stage owns the realisation of critique consequences (`new_leaf`, `split` as `two_concepts` or `restatement`, `absorb`), writing `realised_by` and `last_changed_pass`. It iterates with `03a-critic` to a fixed point.
   - Advance: set `ledger.active_stage` to `"03a-critic"` on exit from Phase C; `"03b-hierarchy"` only once no critique has an unrealised consequence.

4a. `03a-critic` (`modules/03a-critic.md`)
   - Note: runs after 03 and before 03b. A critique can add, split or absorb a leaf, so placement sees the final leaf set once.
   - Input: complete `ledger.concepts`, `ledger.raw_inventory` (textual anchors), `ledger.roster`, `ledger.turns`, `ledger.dissents`.
   - Output: `ledger.critiques[]` (one per concept: `steelman`, `critique_type`, `response`, `faulted_quote`, type evidence, `consequence`), `dissents[]` entries where a critique ends in dissent, and a `neighbor_notes` rationale for each reasoned null.
   - Gate: G-C1 coverage (silence is not a pass); G-C2 independence (the critic's tradition differs from the concept's); G-C3 P4 uptake (steelman and response present); G-C4 reasoned null (permitted `stop_condition` and a reason); G-C5 consequence closed; G-C6 a null pass is not saturation; G-C7 located fault (the `faulted_quote` appears in the target concept); G-C8 type-specific evidence and a permitted type/consequence pairing; G-C9 consequences realised (`realised_by` resolves, and matches the split form); G-C10 no stale critique (a concept changed after its critique is re-critiqued). Critic load is capped at three concepts per member, overflow reassigned by seeded order.
   - Advance: set `ledger.active_stage` to `"03b-hierarchy"` only when G-C1 to G-C10 pass. A pass containing no `no_change` prints a REVIEW flag; it is not a gate and does not change the exit code.
   - Loop: stage 03 Phase C realises the consequences and returns here for a fresh pass on every concept it changed or created. G-C9 and G-C10 police the loop from this side. It terminates when a pass produces no `new_leaf`, `split` or `absorb`.

5. `03b-hierarchy` (`modules/03b-hierarchy.md`)
   - Input: complete `ledger.concepts` (all leaves exist), `ledger.raw_inventory[].candidate_parent_hints`, `ledger.roster`, `ledger.turns`, `ledger.dissents`.
   - Output: `broader_ids`, `narrower_ids`, `origin_hint_ids`, `source_member_id`, `node_type`, `top_concept_justification` on `ledger.concepts`; suggested parent concepts; `ledger.hint_rejections[]`.
   - Gate: G-H1 order (manual); G-H2 hint accounting (every `hint_id` adopted via `origin_hint_ids` or rejected with reason); G-H3 placement (placed or justified top-level); G-H4 suggested-node guards (Decision 1B, manual, vacuous while no editorial node exists); G-H5 attested-parent citation (`source_member_id` resolving to `ledger.roster[].id` plus non-empty `source_text`); G-H6 acyclic and resolving.
   - Mechanical entry point: `scripts/run-03b-gates.ps1 <run_id>.ledger.json` runs G-H2, G-H3, G-H5 and G-H6. Its output names G-H1 and G-H4 as manual, so exit 0 is not full clearance.
   - Advance: set `ledger.active_stage` to `"04-metadata-populator"` only when G-H1 to G-H6 all pass.

6. `04-metadata-populator` (`modules/04-metadata-populator.md`)
   - Input: Merged `ledger.concepts` and `schemas/concept-property-spec.json`.
   - Output: Full records written to each concept's `properties` object in controlled batches (default: 4 concepts per turn), with `status: "metadata_complete"` once populated.
   - Gate: Every property the spec assigns to this stage is populated within its cardinality and word budget, every required property is present, and every `prov:wasDerivedFrom` object is an absolute IRI before marking `metadata_complete`.

6. `05-exporter` (`modules/05-exporter.md`, executed by `scripts/export-ttl.ps1`)
   - Input: Validated `ledger`, `schemas/concept-property-spec.json`, and `ho-def.ttl` (the declared `ho:` classes and properties). <!-- terminology-ok: ho: is the model layer -->
   - Output: `<run_id>.ttl`, `<run_id>.export-report.json`, and `<run_id>.roster.md` (verbatim roster render), all written by the script.
   - Run: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/export-ttl.ps1 <ledger> -OutDir <dir>`. The stage's model half is auditing the report, not writing Turtle.
   - Gate: Precondition (`scheme.scheme_iri` present, ending in `/`); every emitted predicate is declared in `ho-def.ttl` or W3C-owned; every populated ledger field is mapped or explicitly excluded; every IRI-valued object exists; every roster dimension is byte-identical to the ledger and its recomputed word count matches the stored count. Failure writes no file, only the report. Hand-written TTL is not a pipeline artifact.

## No-Compression Rule (applies to stages 01–05, including 02b)
Persona prose written at stage 01 is reproduced, never summarised. A roster member is stored and printed at full budget: all five dimensions, complete, with bullet and paragraph breaks intact. No stage, and no output renderer, may shorten, paraphrase, reflow, tabulate, or "highlight" a dimension, and no run may enter a roster member who failed stage 01's budget gate on the promise of later enrichment. Where a legacy roster is already short, the exporter prints it and reports the shortfall; it never pads it.

## Namespace Rule (applies to stages 01–05)
- `ho:` — the model/schema layer: classes **and properties**, annotation properties included. Every predicate the pipeline writes is defined here, once. <!-- terminology-ok: model layer -->
- `hosh:` — the profiles layer (SHACL shapes).
- `hov:` — vocabulary hubs (concepts).
- `hovoc:` — vocabulary catalogs and their categories, **individuals only**. Never a property, never an `owl:Class`.
- `skos:`, `dcterms:` — W3C-owned; used, never redefined.

A property is defined where the ontology is defined, not where it is used. If a predicate has no declaration in `ho-def.ttl`, that is a missing decision, not a licence to mint it locally.


## Execution Protocol for Any Chat Interface
- Always read the current `ledger` JSON passed into the turn as the authoritative state.
- Execute only the requested stage or batch size unless told to run a full single-pass draft.
- Never generate the hierarchy before the raw inventory for the active pass/scope exists (Split Discovery from Formatting).
- Never write TTL by hand. RDF output is produced only by `scripts/export-ttl.ps1` (stage 05), and only for predicates declared in `ho-def.ttl`. Patching or concatenating TTL fragments is the same defect as writing it.
- At the end of each turn, output:
  1. A brief summary of state changes and stage-gate status.
  2. The updated `ledger` JSON block (or full updated ledger when small enough to fit cleanly without truncation).
