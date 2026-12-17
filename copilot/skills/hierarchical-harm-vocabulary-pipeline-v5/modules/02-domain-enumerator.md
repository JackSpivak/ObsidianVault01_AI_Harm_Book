# Module 02: Domain Enumerator (V5)

## Objective
Produce the proposal batch and its evidence in two passes, without writing concepts or edges. Stage 02 surfaces tradition-attested groupings first, then leaf harm proposals tagged against those groupings. It writes `coverage_map[]`, `scan_cursor`, `concept_proposals[]`, `proposal_batches[]`, `raw_inventory[]`, and `rejection_summary`; it does not build the tree.

## Core Rules (must hold)
- **Anti-Reductionist Scope Rule:** Do not reduce a tradition's harm view to its root metaphysical/spiritual thesis. Extract harms at the full scope explicitly documented in primary texts (physical, relational, political, epistemic, ontological, institutional, etc.).
- **Anti-Symmetry Mandate:** No pre-prescribed branch counts, no uniform child counts, no forced balance. Jagged depth is required where provenance demands it.
- **Offer count (both passes, one rule):** each member offers **3-5** proposals per round, in each of Pass A (groupings) and Pass B (leaves). Five is a cap, not a quota. A member offering fewer than 3 must record a `proposal_shortfall` (`target: 3`, `offered`, `reason`, `stop_condition`); no re-offer to fill it.
- **Distinctness set:** "distinct from existing" means distinct from this run's admitted concepts only. Prior runs and named vocabularies are not compared.
- **Tradition boundary (G-P1):** A proposal's source must fall inside the proposing member's `tradition_boundary` (roster). Persona drift and out-of-boundary citation are validity failures.
- **Commentary quotes (G-P1):** Commentary may discover loci. A `quote_record` may come from commentary only if it carries `via_commentary` (commentary title, passage, and the foundational text and locator it cites). The foundational text must be in the member's boundary as `kind: foundational`, and the quote is checked against that foundational text, not the commentary's wording. In v5.1 the gate runs the verbatim substring check against the foundational `source_file` (never the commentary file); a commentary-wording quote fails. A commentary claim not stated by the foundational text must be marked as interpretation in `boundary_statement` or `harm_reading.interpretation`.
- **Textual Provenance Gate:** A grouping proposal must cite a passage that states the grouping/division or the target valuation used by the harm-reading bridge (`trace_attests: grouping`). A leaf proposal must cite a passage that attests the harm instance/mechanism (`trace_attests: instance`). A proposal whose own trace fails is rejected in place (`textual_provenance_fail`) and counted in `rejection_summary`; a weak tag is handled at admission as an edge decision, not by deleting the sourced proposal.
- **Split Discovery from Deliberation/Admission:** 02 records proposals only. No cross-examination, no turns, no `concepts`, no `broader_ids`/edges.

## Coverage Loop (required before synthesis)

### Corpus
- Corpus = all `kind: foundational` texts in the member's `tradition_boundary` with `verified: true`.
- Unverified foundational texts are listed in coverage but excluded from "scan complete"; they block completion unless marked `deferred` with reason.
- "Full corpus scan" means full coverage of every verified in-boundary foundational text. It does not mean texts outside the boundary.

### Worklist and cursor
1. Build `coverage_map[]` from every verified foundational text's `locator_policy`, enumerating scan units in order (book/chapter/section/Bekker range/page range as declared). Initialize every unit as `unread`.
2. Initialize `scan_cursor`: `current_text_id`, `next_unit`, `completed_unit_count`, `total_unit_count`.

### Iterate until no `unread` units remain
For the next `unread` unit:
1. Read the unit (or next chunk of it).
2. Run four passes:
   - **Division/principle-of-division pass:** "kinds", "classes", "divided into", "species", "genus", "parts of", "three kinds", "either...or", numbered lists, rule/criterion of division.
   - **Target-side pass:** goods, ends, functions, flourishing, valued things, capacities, what should be protected/preserved.
   - **Harm-side pass:** harm, injury, wrong, loss, ruin, deprivation, obstruction, destruction, diminish, corruption, impairment.
   - **Structure pattern pass:** lists and contrasts that group instances by mode, bearer, relation, norm, or process.
3. For every hit, append a `raw_inventory[]` / hit row. No silent drops. Every hit gets a disposition: `candidate_grouping` | `candidate_leaf` | `candidate_definition` | `duplicate` | `not_harm_related` | `needs_bridge` | `unclear`.
4. Update the unit's `coverage_map[]` row: `scan_status` (`scanned` | `not_relevant`), `scan_passes` completed, `hit_ids`/count, `note`.
5. Checkpoint the ledger after each unit (or small batch). If interrupted, save `scan_cursor.next_unit` and stop; do not claim scan complete. Resume by loading the ledger and continuing at `next_unread_unit`.

### Gate G-P0 (coverage)
PASS only when:
- every verified foundational text has a coverage map;
- no verified foundational unit is `unread`;
- every `not_relevant` or `deferred` unit has a reason;
- no `deferred` unit remains for a text counted as scan-complete;
- every hit has a disposition.

Failure -> next action: return to the first unread/undisposed unit. Do not advance to 02b.

## Inventory Before Placement

Write all candidate groupings/leaves/definitions into inventory before hierarchy placement. For each candidate record:
- `inventory_id` (deterministic, e.g. `INV-[MEMBER]-001`)
- `member_id`, `source_text`, `locator`
- `signal_type` (`division` | `target` | `harm` | `structure` | `definition`)
- `excerpt_or_passage_pointer` (v5.1: a contiguous verbatim span copied from the cited source file, whitespace may be normalised). A locator alone is NOT a valid excerpt. If no verbatim span can be found, leave this field empty and set `disposition: needs_bridge` with the `locator` filled. Paraphrase is never stored in this field; it goes in `note` only.
- `source_file` (v5.1, required with any non-empty excerpt): the file name the excerpt was copied from, so the gate can check it.
- `disposition`
- provisional placement: `proposed_level` (`top_organizing` | `child` | `grandchild` | `unknown`), `proposed_parent_id` (optional), `axis` (`target` | `mechanism` | `bearer_scope` | `culpability` | `norm_source` | `process` | `other`), `relation_to_existing` (`root_sibling` | `child` | `grandchild` | `cross_axis` | `duplicate_candidate` | `unknown`)
- `note`
- **context windows (required for judgement/audit; see SKILL 2b Context window and 2c):**
  - `context_before` / `context_after`: the small-window text (at least one sentence/paragraph/list item before and after the target from the same `source_file` when present; `NONE` at a boundary). Store the actual text used for judgement (not only an offset), so the row is auditable.
  - `context_source_file`: source file the context came from (normally same as `source_file`).
- **ambiguous-term polarity resolution (SKILL 2c, required before small-window judgement when ambiguous outcome terms are present):**
  - `ambiguous_terms`: list of ambiguous terms detected (e.g. `impact`, `effect`, `consequence`, `outcome`, `change`, `affected`), or empty/absent when none.
  - `stageA_window_before` / `stageA_window_after`: the wide Stage A window text used (target paragraph ±1 paragraph; fallback window recorded).
  - `impact_polarity`: `inferred_adverse` | `inferred_beneficial` | `mixed` | `unclear` | `not_applicable`.
  - `inference_cues`: short list/note of cues supporting the polarity.
  - `polarity_scope`: local passage/section scope used for the inference.
  - `window_used`: what wide window was actually used.
  - `stageA_resolved`: `true`/`false` (or `not_applicable` when no ambiguous term). Small-window harm extraction/oc/axis judgement is blocked until resolved (or `unclear/mixed` routed to review/`needs_bridge`).

Inventory completeness comes from coverage; hierarchy comes after inventory. Do not discard a candidate because its level is unclear; mark `unknown` and keep it.

**Ambiguous-term polarity + organizing-capacity classification (required at scan/judgement time; see SKILL 2b/2c for the single-source rules).** For any passage containing an ambiguous outcome term (`impact/effect/consequence/outcome/change/affected` etc.), run Stage A wide-window polarity resolution first (SKILL 2c) and store its outputs before any small-window judgement. Then run small-window clause/framing/axis judgement with the resolved polarity carried forward. Record the lexical flags (`setback_present`, `value_present`, `remedy_marker`) for every row, judge `clause_function` where the clause_function trigger applies (recording `clause_chain`), and only then set `organizing_capacity`. Do not restate the rules here. Every hit scanned under this rule carries `scan_schema_version: "v5.1"`. Legacy hits without that version are exempt from the field and are not backfilled by inference. For every hit, record `organizing_capacity` (`yes` | `no` | `unclear`) and the `axis` it would be sorted by, with the reason in `note`. Disposition follows directly: `yes` -> `candidate_grouping`; `no` -> `candidate_leaf`; `unclear` -> `needs_bridge` (preferred) or `unclear`. A hit that states a valued target or setback class whose scope can include narrower categories is `yes` even if its wording looks like a single setback; do not default to `candidate_leaf` on grammar or surface signal alone. Do not discard `unclear`.

## Synthesis (after G-P0 passes)

### Pass A - Grouping proposals (per member)
1. Review all `candidate_grouping` / `candidate_definition` / `needs_bridge` hits across the full corpus for the member.
2. Form top organizing categories first, but keep all qualifying top root siblings on different axes. "Found one top grouping" is not a stop condition.
3. Apply the foundational division requirement (round 1): propose a foundational division of harm where the source states one: at least three core kinds, each stated in the member's own texts as a basic category of harm, together covering that account, each not reducible to another in the set. Propose the most inclusive such division first. Narrower groupings come after it, or after recording that none qualifies (`proposal_shortfall`, `reason: no_qualifying_division`, with texts checked).
4. For each grouping proposal write a `concept_proposals[]` record (status `proposed` unless rejected in place by G-P1):
   - `proposal_id` (deterministic, e.g. `PROP-[MEMBER]-G01`)
   - `proposal_round`: `grouping`
   - `prefLabel`, `gloss` (one sentence, member's own wording where possible)
   - `category_form`: `harm_articulation` (default)
   - `axis` (required): principle of division (`target` | `mechanism` | `bearer_scope` | `culpability` | `norm_source` | `process` | `other`)
   - `harm_reading` (required):
     - `perspective`
     - `valued_target`
     - `setback_form` (diminishment | destruction | obstruction | ruin | deprivation | mixed | unspecified, as supported)
     - `bearer_or_scope`
     - `text_support` (`direct` | `interpretive_bridge`). `direct` may be used only when the supporting span is a verbatim substring of its source file (gate-checked). Any reading not supported by such a span is `interpretive_bridge` and requires `interpretation`.
     - `interpretation` (required when `text_support=interpretive_bridge`; otherwise optional)
   - `harm_category_mechanism`, `harm_category_target_of_impact`, `harm_category_dimension_of_impact` (optional for grouping; include when source states them)
   - `judgment_signature` (minimal structured block)
   - `proposed_broader_ids`: `[]` (or an intra-member broader grouping proposal id only when the same member's tradition states the nesting)
   - `trace_attests`: `grouping`
   - `source_member_id`, `source_text`
   - `quote_record` (`member_id`, `words` verbatim contiguous span, `source` locator) - required
   - `source_material` (bucket C, placement-independent, source-visible): explanation/tradition-history/example/citation material as available
   - `boundary_statement` (required for grouping): what this grouping does not cover
   - `containment_axis`: `mechanism` | `locus` | `remedy` | `axis_unstated` (legacy compatibility; keep aligned with `axis`)
   - `status`, `rejection_reason`
5. **Category articulation rule (G-P1):** `prefLabel` must articulate a harm category (setback + valued target + bearer/scope when stated). Do not use a bare target or distinction as `prefLabel` (`External goods`, `Body`, `Written/unwritten`). If the source states a target division directly, record the bridge in `harm_reading` and articulate the category as `Setbacks to ...` only when that bridge is justified.
6. **Passage rule (G-P1, v5.1):** `quote_record.words` must be a contiguous verbatim span from the cited foundational text (`quote_record.source_file`), containing the whole divided and the parts/categories named (for divisions), plus local context showing harm/wrong/setback relevance. The proposal's quote must trace to an inventory row whose `excerpt_or_passage_pointer` is a verified verbatim span; a quote with no verified inventory source fails. A locator-only paraphrase fails. The gate checks the substring against `source_file` mechanically (`check-proposals.ps1 -SourceDir`).
7. A member with fewer than 3 groupings records a `proposal_shortfall` (`target: 3`, `offered`, `reason`, `stop_condition`).
8. **G-P1 at write time:** reject in place any proposal with missing minimum fields, non-resolving/non-contiguous quote record, non-permitted `trace_attests`, source outside `tradition_boundary`, missing harm-category articulation, or missing `harm_reading`/`axis` for a grouping. Record reason and increment `rejection_summary`.

### Consolidation (orchestrator, presentation only)
1. Assemble the presented inventory of all Pass A proposals into `proposal_batches[]`: `batch_id`, `round`, `proposal_ids[]`, `presented_to_member_ids[]`, `purpose`.
2. **Presentation only:** do not merge, deduplicate, rename, or reorder proposals. Overlap is data for deliberation/admission.

### Pass B - Leaf proposals (per member, inventory in view)
1. For each member, with the presented Pass A inventory in view, review `candidate_leaf` / harm-instance hits from the full-corpus scan and extract distinct verbs of injury, pathological mechanisms, or modes of suffering explicitly documented.
2. **Mandatory Multi-Node Generation:** Every major primary text corpus must yield at least **two** distinct causal mechanisms unless Textual Provenance Gate explicitly justifies fewer (record justification in `extraction_notes` and/or `proposal_shortfall`).
3. Write/update flat `raw_inventory[]` (v4 shape compatible, no `candidate_parent_hints`) for leaf/instance items.
4. For each member, propose **3-5** leaf HarmCategory proposals. Each leaf proposal:
   - `proposal_round`: `leaf`
   - `trace_attests`: `instance`
   - `prefLabel` articulated as harm category where applicable
   - `axis` when relevant
   - `harm_reading` (required)
   - `harm_category_mechanism` (required; causal pathway as the source states it)
   - `harm_category_target_of_impact` (required; specific `dul:Entity` subclass, not `dul:Entity` itself)
   - `harm_category_dimension_of_impact` (required; controlled term/enum, reconciliation pending)
   - `judgment_signature` minimal block
   - `proposed_broader_ids`: one or more resolving grouping proposal ids from the presented inventory, or `[]` with `untagged_reason` (explicit)
   - cites supporting `raw_inventory` ids in `source_material.citations` / extraction notes as appropriate
   - `boundary_statement` recommended
   - required anchor fields as in Pass A (`quote_record`, `source_member_id`, `source_text`, `source_material` placement-independent)
5. A leaf may carry multiple tags; each tagged edge will be decided separately at admission.
6. An untagged leaf is not dropped: it carries `untagged_reason` and may be admitted as a top HarmCategory with justification or retagged during deliberation.
7. Apply G-P1 at write time; count in-place rejections in `rejection_summary`.

### Batch close (orchestrator)
1. Write/refresh `proposal_batches[]` for the Pass B batch as needed.
2. Write `rejection_summary` (total, by reason, by `trace_attests`).
3. Write `proposal_selection[]` for the round/pass: `member_id`, `round`, `pass`, `considered_inventory_ids`, `emitted_proposal_ids`, `deferred_inventory_ids`, `deferred_reason`, `overflow_justification` (when cap exceeded by justified signal).
4. Ensure every `proposal_shortfall` is recorded. No turns, no `concepts`, no edges.

## Mining Pass (post-G-P0, no re-scan)
Use when G-P0 is complete and eligible inventory remains unemitted. Do not re-scan text.

1. **Inputs:** `coverage_map[]`, `raw_inventory[]`, existing `concept_proposals[]`/`proposal_selection[]`, and admitted concepts (if any). Exclude inventory items already emitted, admitted/rejected-equivalent, or disposed as `duplicate`/`not_harm_related`.
2. **Eligible pool:** `candidate_grouping`, `candidate_definition`, `candidate_leaf`, `needs_bridge` (only when articulable now). Keep `unknown` items only when they can be articulated with a recorded bridge.
3. **Priority:** (1) top-organizing root siblings on different axes, (2) child branches completing an attested division, (3) leaves, (4) newly articulable `needs_bridge`.
4. **A/B ordering preserved:** emit a mining grouping batch first, then a mining leaf batch tagged against the updated presented inventory.
5. **Cap:** default 5 per batch; justified overflow up to 10 with recorded signal (`top_axis_overflow`, `attested_division_overflow`, `child_branch_overflow`, `distinct_mechanism_overflow`, `bridge_overflow`). Record deferred remainder in `proposal_selection[]`.
6. **Promotion test:** before emitting a leaf, apply the leaf/branch test; if the candidate organizes narrower candidates, emit/revise as grouping. If an emitted leaf should now be a branch, record promotion for stage 03 realisation (do not silently create contradictory sibling placement).
7. **Stop:** when eligible inventory exhausted, yield `<10%`, every member records `intra_council_saturation`, or `discovery_max_rounds` reached (`round_cap_reached`). Record round/yield/stop reason in `iteration_log`.

## Gate -> Next Action

| Gate failure | Next action |
|---|---|
| G-P0 unread/undisposed unit | Resume at `scan_cursor.next_unit`; scan/fill disposition; checkpoint. |
| G-P0 missing coverage map for verified foundational text | Build worklist rows for that text; scan. |
| G-P1 invalid proposal | Repair or reject in place with reason; recount `rejection_summary`. |
| G-P1 missing harm articulation / harm_reading / axis | Re-form proposal from bridge fields; do not keep bare target label. |
| G-P2 ordering | Create/fix Pass A batch before Pass B proposals. |

## Guardrails
- Focus on distinct causal mechanisms and normative failure modes, not umbrella labels alone.
- Keep `tradition` and `archetype` separate on every item/proposal.
- Preserve concrete impacts even when a tradition frames them as secondary.
- Do not force a top-level branch per tradition; top/grouping structure emerges from attested proposals and admission.
- Do not write `ledger.concepts` in this stage.
- Do not invent grouping hints from shared mechanisms. A grouping is a proposal with a grouping trace (`trace_attests: grouping`) or it is not recorded.
- A proposal with a failed own-trace is rejected in place; a proposal with a valid own-trace but weak tag is not deleted at 02.
- A category label is not a target label. The axis is the principle of division; the category is the articulated harm/setback kind.
- A leaf is instance-like, not permanently a leaf: promote it to a branch (`organizing_capacity: yes`) when attested narrower harm categories fall under it by a stated or bridgeable `axis`.
- A branch must have `organizing_capacity: yes` with a recorded `axis` and `harm_reading` that covers its narrower categories, including subordinate branches.
- Cap is a batch limit, not a discovery ceiling. Eligible unemitted inventory candidates must be recorded as deferred with reason, not silently dropped.

## Ledger Output
Write `ledger.coverage_map`, `ledger.scan_cursor`, `ledger.concept_proposals`, `ledger.proposal_batches`, `ledger.raw_inventory`, and `ledger.rejection_summary` (and `proposal_shortfall` records as applicable). Record `02-domain-enumerator` in `ledger.completed_stages`, and set `ledger.active_stage` to `"02b-deliberator"` only when G-P0/G-P1/G-P2 pass. Do not append to `ledger.concepts`.
