# Module 02: Domain Enumerator (V5)

## Objective
Produce the proposal batch and its evidence in two passes, without writing concepts or edges. Stage 02 surfaces tradition-attested groupings first, then leaf harm proposals tagged against those groupings. It writes `concept_proposals[]`, `proposal_batches[]`, `raw_inventory[]`, and `rejection_summary`; it does not build the tree.

## Core Rules (must hold)
- **Anti-Reductionist Scope Rule:** Do not reduce a tradition's harm view to its root metaphysical/spiritual thesis. Extract harms at the full scope explicitly documented in primary texts (physical, relational, political, epistemic, ontological, institutional, etc.).
- **Anti-Symmetry Mandate:** No pre-prescribed branch counts, no uniform child counts, no forced balance. Jagged depth is required where provenance demands it.
- **Offer count (both passes, one rule):** each member offers **3–5** proposals per round, in each of Pass A (groupings) and Pass B (leaves). Five is a cap, not a quota. A member offering fewer than 3 must record a `proposal_shortfall` (`target: 3`, `offered`, `reason`, `stop_condition`); no re-offer to fill it. A member offering 3–5 is compliant without shortfall.
- **Foundational division requirement (Pass A, round 1):** Propose a foundational division of harm: a set of at least three core kinds of harm, each stated in the member's own texts as a basic category of harm, that together cover the tradition's account of harm, and each not reducible to another in the set. Propose the most inclusive such division first. Propose narrower groupings only after it, or after recording that none qualifies (`proposal_shortfall`, `reason: no_qualifying_division`, with the texts checked). Never propose an unattested category; the Textual Provenance Gate still applies.
- **Text-coverage map (before any Pass A proposal):** for each boundary text, record the full table of contents (every book, chapter, or section) and mark which parts have been read. A grouping may cite a text only if the classification scan below has covered the whole text, or the proposal names the unread sections and states why they do not bear on it.
- **Classification scan (whole text):** search every section of the boundary text for division language: "kinds", "classes", "divided into", "species", "genus", "there are three", "two kinds", "parts of". Record each hit with its location. Each hit is a candidate division, to be tested against the foundational division requirement.
- **Axis statement (each proposed division):** name the axis the division is on: what is harmed (target), how the harm comes about (mechanism), or what is done about it (remedy). A division on one axis is not a division on another, and the hierarchy records the axis for each grouping. For a target-axis division, state what is harmed (for example, goods, and which kinds of goods), and whether the source states that harm is the loss of those goods or only that the division exists.
- **Higher nodes in later rounds:** a later round may propose a grouping that subsumes already-admitted concepts. Such a proposal is evaluated as a parent, not as a duplicate, and its children are placed under it in 03b.
- **Distinctness set:** "distinct from existing" means distinct from this run's admitted concepts only. Prior runs and named vocabularies are not compared.
- **Tradition boundary (G-P1):** A proposal's source must fall inside the proposing member's `tradition_boundary` (roster). Persona drift and out-of-boundary citation are validity failures.
- **Commentary quotes (G-P1):** A proposal may rest on scholarly commentary as support. A `quote_record` may come from commentary only if it carries `via_commentary` (commentary title, passage, and the foundational text and locator it cites). The foundational text must be in the member's boundary as `kind: foundational`, and the quote is checked against that text, not against the commentary's wording. A commentary claim that the foundational text does not itself state must be marked as interpretation in `boundary_statement`.
- **Textual Provenance Gate:** A grouping proposal must cite a passage that states the grouping (`trace_attests: grouping`). A leaf proposal must cite a passage that attests the harm instance/mechanism (`trace_attests: instance`). A proposal whose own trace fails is rejected in place (`textual_provenance_fail`) and counted in `rejection_summary`; a weak tag is handled at admission as an edge decision, not by deleting the sourced proposal.
- **Split Discovery from Deliberation/Admission:** 02 records proposals only. No cross-examination, no turns, no `concepts`, no `broader_ids`/edges.

## Procedure

### Pass A — Grouping proposals (per member, isolated)
1. Read `ledger.roster` (including `tradition_boundary`) and the domain framing in `ledger`.
2. For each roster member, in isolation (no member sees another's output), propose **3–5** grouping HarmCategory proposals grounded in that tradition's own classification literature, applying the top-level preference above.
3. For each grouping proposal write a `concept_proposals[]` record (status `proposed` unless rejected in place by G-P1):
   - `proposal_id` (deterministic, e.g. `PROP-[MEMBER]-G01`)
   - `proposal_round`: `grouping`
   - `prefLabel`, `gloss` (one sentence, member's own wording where possible)
   - `harm_category_mechanism`, `harm_category_target_of_impact`, `harm_category_dimension_of_impact` (optional for a grouping; include when the source states them)
   - `judgment_signature` (minimal structured block; per-dimension `value`/`status`/`source` as available)
   - `proposed_broader_ids`: `[]` (or an intra-member broader grouping proposal id only when the same member's tradition states the nesting)
   - `trace_attests`: `grouping`
   - `source_member_id`, `source_text`
   - `quote_record` (`member_id`, `words` verbatim, `source` locator) — required
   - `source_material` (bucket C, placement-independent, source-visible; not final spec prose): explanation/tradition-history/example/citation material as available
   - `boundary_statement` (required for grouping): what this grouping does not cover
   - `containment_axis`: `mechanism` | `locus` | `remedy` | `axis_unstated`
   - `status`, `rejection_reason`
4. A member with fewer than 3 groupings records a `proposal_shortfall` (on the member's batch/proposal record as appropriate): `target: 3`, `offered`, `reason`, `stop_condition` (`ontological_distinction_fail` | `textual_provenance_fail` | `inter_council_saturation`). Do not re-offer to fill the shortfall.
5. **G-P1 at write time:** reject in place any proposal with missing minimum fields, non-resolving `quote_record`, non-permitted `trace_attests`, or source outside `tradition_boundary`. Record reason and increment `rejection_summary`.

### Consolidation (orchestrator, presentation only)
1. Assemble the presented inventory of all Pass A proposals into `proposal_batches[]` (one record per round/batch): `batch_id`, `round`, `proposal_ids[]`, `presented_to_member_ids[]`, `purpose`.
2. **Presentation only:** do not merge, deduplicate, rename, or reorder proposals. Overlap is data for deliberation/admission.

### Pass B — Leaf proposals (per member, inventory in view)
1. For each roster member, with the presented Pass A inventory in view, scan anchored primary texts/canonical doctrines and extract distinct verbs of injury, pathological mechanisms, or modes of suffering explicitly documented.
2. **Mandatory Multi-Node Generation:** Every major primary text corpus must yield at least **two** distinct causal mechanisms unless Textual Provenance Gate explicitly justifies fewer (record justification in `extraction_notes` and/or `proposal_shortfall`).
3. Write the flat `raw_inventory[]` (v4 shape, no `candidate_parent_hints`). Each item:
   - `inventory_id` (deterministic, e.g. `INV-[FIG]-01`)
   - `prefLabel`, `tradition`, `archetype`, `author_figure`, `source_text`
   - `verb_of_injury` and/or `harm_category_mechanism`
   - `harm_category_target_of_impact`, `harm_category_dimension_of_impact` (as available)
   - `extraction_notes`
4. For each member, propose **3-5** leaf HarmCategory proposals (a member under 3 records a `proposal_shortfall` with `target: 3`, as in Pass A). Each leaf proposal:
   - `proposal_round`: `leaf`
   - `trace_attests`: `instance`
   - `harm_category_mechanism` (required; causal pathway as the source states it)
   - `harm_category_target_of_impact` (required; specific `dul:Entity` subclass, not `dul:Entity` itself)
   - `harm_category_dimension_of_impact` (required; controlled term/enum, reconciliation pending)
   - `judgment_signature` minimal block (at least target/dimension/mechanism as available)
   - `proposed_broader_ids`: one or more resolving grouping proposal ids from the presented inventory, or `[]` with `untagged_reason` (explicit)
   - cites supporting `raw_inventory` ids in `source_material.citations` / extraction notes as appropriate
   - `boundary_statement` recommended
   - required anchor fields as in Pass A (`quote_record`, `source_member_id`, `source_text`, `source_material` placement-independent)
5. A leaf may carry multiple tags; each tagged edge will be decided separately at admission (attested edge accepted, unattested edge rejected; the sourced leaf is not deleted because one tag fails).
6. An untagged leaf is not dropped: it carries `untagged_reason` and may be admitted as a top HarmCategory with justification or retagged during deliberation.
7. Apply G-P1 at write time; count in-place rejections in `rejection_summary`.

### Batch close (orchestrator)
1. Write/refresh `proposal_batches[]` for the Pass B batch as needed (presented inventory for 02b).
2. Write `rejection_summary` (total, by reason, by `trace_attests`).
3. Ensure every `proposal_shortfall` is recorded. No turns, no `concepts`, no edges.

## Guardrails
- Focus on distinct causal mechanisms and normative failure modes, not umbrella labels alone.
- Keep `tradition` and `archetype` separate on every item/proposal.
- Preserve concrete impacts even when a tradition frames them as secondary.
- Do not force a top-level branch per tradition; top/grouping structure emerges from attested proposals and admission.
- Do not write `ledger.concepts` in this stage.
- Do not invent grouping hints from shared mechanisms. A grouping is a proposal with a grouping trace (`trace_attests: grouping`) or it is not recorded.
- A proposal with a failed own-trace is rejected in place; a proposal with a valid own-trace but weak tag is not deleted at 02.

## Ledger Output
Write `ledger.concept_proposals`, `ledger.proposal_batches`, `ledger.raw_inventory`, and `ledger.rejection_summary` (and `proposal_shortfall` records as applicable). Record `02-domain-enumerator` in `ledger.completed_stages`, and set `ledger.active_stage` to `"02b-deliberator"`. Do not append to `ledger.concepts`.
