---
name: hierarchical-harm-vocabulary-pipeline-v5
description: "V5: Coordinate a multi-stage, cross-platform workflow that builds a calibrated expert council, performs granular source-text harm decomposition, runs anti-reductionist asymmetrical enumeration/iteration, and populates a spec-defined concept property schema while preserving full provenance in a single state ledger. Use when building or extending a harm taxonomy/vocabulary with strict textual grounding, asymmetry, and saturation gates."
---

# hierarchical-harm-vocabulary-pipeline-v5

## Purpose
Coordinate a multi-stage, cross-platform workflow that builds a calibrated expert council, decomposes primary texts into concrete harm mechanisms, synthesizes a strictly asymmetrical harm hierarchy, iterates to saturation, and populates the concept property set declared in `schemas/concept-property-spec.json` while preserving full provenance in a single state ledger. The property set is count-agnostic: a property is added by adding a spec entry, never by renumbering a fixed block. Serialization is its own gated stage: the ledger is exported to SKOS/TTL only by `scripts/export-ttl.ps1` (stage `05-exporter`), using predicates declared in `ho-def.ttl`.

This V5 pipeline prevents the common failure modes: high-altitude philosophical reductionism, symmetric/flat taxonomies, single-node compression of rich traditions, and summary-first generation.

## Domain Scope and Harm Definition (apply to all stages)
**Scope.** Categories of harm, not individual harms. The run identifies and classifies categories under which harms can be grouped, across human life, living collective entities, living systems, artificial persons, artificial collections, and artificial systems, including socio-technical and AI-mediated contexts. Harms are the instances the categories classify; they are not themselves the output.

**Frame (the run's definition of harm, against which categories are judged).**
- A **harm**, as a given perspective assesses it, is a setback to a target that the perspective assigns value to.
- A **perspective** is a standpoint that assigns value to targets and so determines which setbacks count as harms. A perspective may be a tradition, a discipline, or a bearer's own valuation. No perspective is privileged by the definition.
- A **target** is anything a perspective assigns value to. The kinds of target are not fixed here.
- A **setback** is a change that leaves a bearer with less of a target than the perspective assigns it. A setback takes one of these forms: diminishment (the target is reduced in degree); destruction (the target ceases to exist); obstruction (the target is prevented from being realised or used); ruin (the target is lost in a way that cannot be restored); deprivation (the bearer is kept from a target the perspective assigns value to).
- A **bearer** is any entity that can have targets. Examples include, but are not limited to, a person, a collective, a living system, or an artificial person, collection, or system.
- Where a bearer cannot attest its own valuation (for example, an animal, a living system, a collective, or an artificial system), the bearer's valuation is recorded as unavailable to the perspective. That absence is a blind spot of the perspective, not a fact about the bearer.

The kinds of target and of perspective are proposed by the traditions, not fixed by this skill.

**Category bridge rule.** A tradition may state harm categories directly, or may state divisions of valued targets/goods/ends/functions whose privation, loss, impairment, obstruction, destruction, or deprivation counts as harm under that tradition's perspective. Either form may ground a grouping proposal if the `harm_reading` bridge records the valued target, setback form, bearer, text support, and any interpretation. A proposal label must articulate a harm category (a kind of setback), not a bare target or distinction.

## Core V5 Rules (apply to all stages)

### 1. Anti-Reductionist Scope Rule (Scope Integrity)
When extracting harms from the primary texts of each tradition, you are strictly forbidden from reducing a tradition's view of harm solely to its root metaphysical or spiritual thesis (e.g., dismissing physical or structural impacts merely because a thinker considers externals to be secondary).

You must extract harms at the full scope of what the tradition's canonical texts explicitly document as suffering or injury in lived reality—whether physical, relational, political, or metaphysical. Do not collapse concrete impacts into abstract philosophical summaries.

### 2. Structural & Asymmetry Rules (Anti-Symmetry Mandate)
- **Zero Pre-Prescribed Categories:** You are strictly forbidden from pre-allocating a fixed number of primary branches, upper-level categories, or children per node.
- **Organic Provenance-Driven Growth:** Upper-level branches and sub-branches must emerge asymmetrically based solely on the density, granularity, and historical weight of the traditions' primary texts.
- **Jagged Architecture Required:** Uneven branch depths (e.g., one branch extending 4 levels deep with 8 micro-mechanisms, another terminating at Level 1 because the tradition treats it as unitary) are mandatory proof of authentic textual grounding.

### 2a. Tradition Boundary (per member, derived in stage 01)
Each roster member's evidence is limited to its own tradition's foundational texts and to qualifying scholarly commentary on them. The boundary is selected by relevance to the run question, not by canon prestige.

- **Selection method (relevance-first).**
  1. Map loci: use scholarly commentary/reference works to identify where the tradition states (a) valued targets/goods/ends/functions, (b) harm/wrong/injury/loss, (c) divisions/classifications of those, and (d) concrete instances.
  2. Select primary texts that contain those loci. For each text record a relevance reason: `value_theory`, `harm_definition`, `harm_division`, or `harm_instance`.
  3. Verify edition/translator and locator policy before citing. Unverified entries may remain only with `verified: false` and a recorded reason.
- **Two kinds of entry.** `kind: foundational` is a primary canon/transmission text and may anchor a `quote_record`. `kind: commentary` is academic/scholarly work that cites foundational text for its assertions; it is discovery/support only and never a quote source in its own right.
- **Quote rule.** A quote may come from commentary only if the commentary quotes a foundational text and the citation resolves to that text; the quote is checked against the foundational text, not the commentary's wording.
- **Floor/cap.** 5-8 entries per member total (`foundational` + `commentary`). Below 5: rebuild. Above 8: trim to the most relevant entries and record `trim_note` (what was cut and why). A commentary never counts as foundational to meet the floor.
- **Use.** Commentary may discover candidate categories and loci. A proposal's evidence must be anchored in a foundational text. G-P1 enforces boundary and quote rules in stage 02.

### 2b. Leaf / Branch Distinction and Placement (operational)
- **Leaf (instance-like) HarmCategory.** A leaf is an articulated harm category attested as a concrete mechanism, mode of suffering, or setback instance (`trace_attests: instance`). Treat it as instance-like under its current grouping until evidence shows it organizes narrower harm categories.
- **Defined terms (the only definitions in v5; every module refers to these by name and does not restate them).**
  - `axis`: the principle of division by which a category's narrower categories are sorted. Values: `target` | `mechanism` | `bearer_scope` | `culpability` | `norm_source` | `process` | `other`. `axis` is what you sort by; it is not the category.
  - `organizing_capacity`: whether a candidate can contain narrower harm categories under its `axis`. Values: `yes` | `no` | `unclear`. Operational test: the candidate states a valued target or setback class (`harm_reading.valued_target` + `setback_form`) and an `axis` such that its scope can include at least two narrower harm categories, or a distinct `axis` not yet represented among current top-level categories. `yes` means a grouping/branch; `no` means a leaf (instance/mechanism); `unclear` means `proposed_level: unknown` with a recorded bridge.
  - `setback_present` (`yes` | `no`): a setback term from the lexicon acts on a valued target in the clause.
  - `value_present` (`yes` | `no`): a valued target from the lexicon is the object of the setback or of its remedy.
  - `remedy_marker` (`yes` | `no`): a remedy or aim term from the lexicon is present.
  - **Lexicon authority:** the term lists are defined only in `scripts/classify-lexical-flags.ps1`. This section defines the fields; it does not restate the terms, so the two cannot drift.
  - `clause_function` (`harm_occurring` | `harm_prevention_aim` | `no_harm_claim`): the net effect of the clause after resolving its operators. Derived mechanically unless the trigger below applies.
  - `clause_chain` (note, required when clause_function was judged): the operator chain, e.g. `reduce ∘ (disaster risk, losses in lives) → prevention_goal`.
  - **Polarity trigger:** an LLM clause_function judgement runs only when `setback_present=yes` AND `remedy_marker=yes`. All other clauses take the lexical result. The judgement is recorded with its `clause_chain`; it is never silent.
  - `framing` (`harm_statement` | `remedy_goal` | `method` | `definition` | `unclear`): what kind of statement the clause is. `harm_statement` states a harm; `remedy_goal` states an aim to prevent or reduce harm; `method` describes how something is assessed, managed or delivered; `definition` defines a term or concept (e.g. hazard, risk, vulnerability) without stating a harm. `unclear` means the target cannot be framed from the available text/context (including empty excerpt / insufficient context) and needs context or ruling; it is not eligible as `organizing_capacity`. Recorded for every row.
  - **Capacity precondition:** `organizing_capacity: yes` additionally requires `value_present=yes`, `clause_function=harm_occurring`, and `framing=harm_statement`. A `harm_prevention_aim` or `no_harm_claim` clause cannot be `yes`, whatever its valued-target content.
  - **Context window (mandatory):** framing and clause-function judgements never judge a target sentence alone. Always supply at least one sentence (or equivalent paragraph/list item) before and one after the target from the same `source_file`, when present. At a source boundary, include the available side and mark the missing side `NONE` (not an error). This is a default input requirement, not a fallback for unclear rows. When an ambiguous outcome term is present, apply rule 2c (wide-window polarity resolution) before this small-window judgement.
  - A candidate's `candidate_grouping` vs `candidate_leaf` disposition, and a proposal's branch vs leaf status, both derive from `organizing_capacity`. No other wording may be used as a substitute.
- **Branch (organizing) HarmCategory.** A branch/grouping is an articulated harm category with `organizing_capacity: yes`: it states a harm kind and an `axis` that can represent, transcend, and include narrower categories below it, including subordinate branches and leaves. A branch is not a label above leaves; its `axis` and `harm_reading` must make the inclusion intelligible.
- **Promotion rule (leaf -> branch).** A leaf becomes a branch when a yet-unplaced or newly discovered harm category is a narrower kind of setback under it and the leaf can be stated as the organizing category for that narrower kind (not merely a co-occurring instance or synonym). When this happens: re-articulate the former leaf as a grouping, record/confirm its `axis`, confirm its `harm_reading` covers the narrower cases, keep its original textual attestation, and place the narrower category under it. Do not leave two categories as siblings when one is actually the organizing kind of the other.
- **Placement test (before placing any candidate).** Apply `organizing_capacity` in order: (1) `no` as an instance/mechanism of an existing category: place as a leaf. (2) `yes`: place as a branch/grouping and record `axis`. (3) An existing leaf could organize this candidate: apply the promotion rule. (4) `unclear`: keep `proposed_level: unknown`, record the candidate, and do not discard it.
- **Axis discipline.** A promoted or proposed branch must record its `axis`. A candidate without `organizing_capacity: yes` is not a branch; it remains a leaf or stays `unknown`. Axis judgements use `prompts/v51-axis-subagent.md` (mandatory context window, two-run agreement, `harm_statement_check` for borderline driver/mechanism rows); see module 02a.

### 2c. Ambiguous Outcome-Term Polarity Inference (before small-window judgement)
This is the single rule for disambiguating ambiguous outcome terms; do not add per-source/per-artifact variants.

- **Ambiguous terms (non-exhaustive):** `impact`, `effect`, `consequence`, `outcome`, `change`, `affected` (and equivalent source-language forms) when their harm/benefit polarity is not explicit.
- **Stage A — polarity/sense resolution (wide window, runs first).** Run on initial document/passage read or before any small-window extraction/judgement for a passage containing an ambiguous term.
  - Window: target paragraph ± 1 paragraph. Fallback when paragraph boundaries are unclear: ±N sentences or ±N characters sufficient to include the surrounding claim (record the window used).
  - Goal: resolve intended meaning locally (`impact_polarity`: `inferred_adverse` | `inferred_beneficial` | `mixed` | `unclear`).
  - Cues: adverse/setback cues include death, mortality, injury, illness, disease, morbidity, disability, trauma, displacement, homelessness, damage, destruction, loss, disruption, deprivation, mental health harm, contamination, etc. Benefit/improvement cues include recovery, improvement, gain, restored, strengthened, healthier, increased wellbeing, benefit, etc.
  - Scope is local to the passage/section instance (never global to the document). Record `polarity`, `scope`, `inference_cues`, and `window_used`.
- **Stage B — small-window harm extraction/judgement (runs after Stage A).** Use the normal small context window (rule 2b Context window) for clause/framing/axis/evidence extraction, but carry the resolved Stage A polarity into the bundle (e.g. `impact_polarity=inferred_adverse`, same section). Do not re-infer polarity from the small window alone.
- **Dependency/guard:** no small-window harm extraction or oc/axis judgement for an ambiguous-term passage unless Stage A polarity is resolved. If `mixed` or `unclear`, do not promote to a harm candidate; keep for review/`needs_bridge` with the ambiguity recorded.
- **Provenance:** keep the source's original term (`impact` etc.) and record the inferred polarity as inference, not as an explicit source label.

### 3. Saturation & Convergence Gate (Stopping Rules)
A branch or sub-branch stops expanding only when it satisfies one of these three explicit stop-conditions:
1. **The Ontological Distinction Test:** Splitting the category further would merely generate synonyms, stylistic variations, or scale changes rather than a distinct causal mechanism or normative failure mode.
2. **The Textual Provenance Gate:** The distinction cannot be anchored to a named primary text, canonical axiom, or institutional rule within the tradition's historical corpus (no speculative inflation).
3. **The Intra-Council Saturation Threshold:** Competing traditions on the council independently recognize the phenomenon as fully accounted for under an existing node without generating fresh analytical tension.

Record the applicable stop-condition in `neighbor_notes` / `saturation_notes` when a branch is held back.

### 4. Terminology Rule (Scoped)
This rule governs prose whose subject is HarmCategory or `skos:Concept` vocabulary development. It does not govern the model layer.
1. **In that subject a HarmCategory is never called a class**, at any generality. Write **HarmCategory**, or **broader** / **narrower** / **top** HarmCategory, matching `skos:broader`; do not use level numbers. A tradition's documented grouping is a **grouping**; the passage that states it is a **grouping statement**.
2. **Outside that subject, class is an ordinary word** and is used plainly: the model layer's `owl:Class` elements, class hierarchies, class-versus-individual decisions, domain and range.
3. **In mixed prose**, qualify once and then be consistent: "the model's OWL classes" and "the vocabulary's HarmCategories".
4. **Tokens follow the same line.** A vocabulary-layer token must not contain class. A model-layer token may (e.g. OWL class constructs in schema/model docs). v5 removed the Decision 1B editorial-node token path (nodeType/editorial broader HarmCategory) from the vocabulary pipeline (see CHANGELOG).

5. **No lint.** A word check was written and deleted on 2026-12-12: it flagged model-layer prose, never the confusion that prompted the rule, which occurs in design conversation rather than in module text. The rule is held by the author and by the handoff constraint each new session reads.

## Batch Contract (applies to all stages; the only definition of batching)

`batch_contract`: the rule for splitting any judgement, merge, or read that is too large to do safely in one step. A step is **batched** whenever any of these holds:

- it judges more than **25 rows** in one pass (judgement batches are fixed at 25 rows), or
- it reads a source file larger than **20,000 characters** in one call (source reads are chunked at 20,000 characters, split on paragraph boundaries), or
- it is expected to run longer than **2 minutes** or has already timed out once.

Each batch must:
1. carry a stable key (`inventory_id` for rows, file and character offset for reads);
2. return an exact count that the caller checks before continuing (rows in = rows out, or chunks read = chunks expected);
3. be verified before the next batch starts; a failed or short batch is re-run, not silently accepted;
4. checkpoint progress (batch n of N, counts so far), so a stall appears as a missing batch rather than silence.

**Merge rule:** a merge reads the most recent verified artefact and applies only the new fields, keyed by the stable key. It never regenerates an artefact from a base that lacks earlier outputs. A count check (rows before = rows after, plus the number of new fields applied) runs after every merge.

Thresholds are fixed numbers so they can be tested. Subagent prompts and scripts reference this section by name (`batch_contract`); they do not restate the thresholds.

## Stage Sequence & Gates
Run stages strictly in order unless explicitly resuming from a saved ledger state:

1. `01-council-instantiator` (`modules/01-council-instantiator.md`)
   - Input: Domain scope, target council size, and `schemas/ledger-schema.json`.
   - Output: Calibrated roster (`Historical Figure`, `Tradition`, `Archetype`, and 5 dimensions at full budget) written to `ledger.roster`, with `dimension_word_counts`, `rival_ids`, `centroid_note`, and the run's `persona_budget`; `run_seed` (4 lowercase hex chars) and `deliberation_mode` recorded in the ledger. Each member also carries `tradition_boundary`: 5-8 entries total (`kind: foundational` or `kind: commentary`), each with title, edition/translator, locator policy, `verified`, and `relevance_reason` (`value_theory` | `harm_definition` | `harm_division` | `harm_instance` | `support`). Commentary entries also list the foundational texts they cite. Trim above 8 is recorded in `trim_note`.
   - Gate: Rejection gate. Reject any member under budget, any umbrella tradition, any Rules block with no tradition-grounded prohibition, any Blind Spots block naming no roster rival, any centroid note every member would accept, and any duplicate `(Tradition, Archetype)` or figure. A rejected member does not enter the roster "to be fixed later". Also reject any member whose `tradition_boundary` has fewer than 5 entries, lacks relevance reasons, contains texts from another council tradition, or contains commentary that is not academic/scholarly or does not cite its foundational text for its assertions.

2. `02-domain-enumerator` (`modules/02-domain-enumerator.md`)
   - Input: `ledger.roster` (including `tradition_boundary`) and domain framing.
   - Output: `ledger.coverage_map[]` and `ledger.scan_cursor` (resumable full-corpus scan state), `ledger.concept_proposals[]` and `ledger.proposal_batches[]` (Pass A grouping proposals, then Pass B leaf proposals tagged against the presented inventory), `ledger.raw_inventory[]` (every hit/candidate with disposition), `ledger.proposal_selection[]` (considered/emitted/deferred inventory ids with reason), and `ledger.rejection_summary`. No `concepts`, no `broader_ids`/edges, no turns.
   - Full-corpus scan (G-P0, executable loop): build a worklist from every verified `kind: foundational` boundary text, enumerated by scan units from `locator_policy`. For each unread unit run four passes (division/principle-of-division signals; target-side valued goods/ends/functions/capacities; harm-side setback signals: harm, injury, wrong, loss, ruin, deprivation, obstruction, destruction, diminish; structure patterns). Record every hit in inventory with disposition (`candidate_grouping` | `candidate_leaf` | `candidate_definition` | `duplicate` | `not_harm_related` | `needs_bridge` | `unclear`). Update `coverage_map[]` and checkpoint after each unit; resume from `scan_cursor.next_unit`. "Enough found" is not a stop condition. Completion requires no unread units in verified foundational texts (`not_relevant`/`deferred` need reasons; `deferred` blocks completion).
   - Synthesis after coverage: Pass A reviews grouping/definition/needs_bridge hits across the full corpus and proposes top organizing categories first, keeping top root siblings on different axes; Pass B proposes leaves tagged to grouping proposals. Inventory completeness comes before hierarchy placement. Each candidate records provisional placement: `proposed_level` (`top_organizing` | `child` | `grandchild` | `unknown`), optional `proposed_parent_id`, `axis`, and `relation_to_existing` (`root_sibling` | `child` | `grandchild` | `cross_axis` | `duplicate_candidate` | `unknown`). Do not discard unclear-level candidates.
   - Category articulation (required): a grouping/leaf HarmCategory proposal is an articulated kind of harm, not a bare target label or distinction. Form it from `harm_reading`: setback form + valued target + bearer/scope when stated (pattern: `Setbacks to <valued target>` / `Wrongful setbacks...` / `Harm to <bearer> through <setback...>`). Record `axis` separately as the principle of division. A bare label like `External goods` or `Voluntary/involuntary` is invalid as a harm-category `prefLabel`; use the articulated form supported by the quote/bridge. `harm_reading` must record `valued_target`, `setback_form`, `bearer_or_scope`, `text_support` (`direct` | `interpretive_bridge`), and `interpretation` when bridged. `direct` only when the supporting span is a gate-verified verbatim substring of its source file; otherwise `interpretive_bridge`.
   - Passage rule: `quote_record.words` must be a contiguous verbatim span from the cited foundational text that contains the whole divided (if a division) and the parts/categories named, plus enough local context to show harm/wrong/setback relevance. A citation-only paraphrase is not a quote. Commentary may discover loci, but the quote is checked against the foundational text.
   - Offer count: 3-5 grouping proposals (Pass A) and 3-5 leaf proposals (Pass B) per member per round; below 3 records a `proposal_shortfall` with `target: 3`. No re-offer to fill a shortfall. The cap is a per-batch selection limit, not a discovery ceiling: eligible inventory candidates not emitted must be recorded in `proposal_selection[]` as deferred with reason.
   - Mining pass (post-G-P0, no re-scan): when G-P0 is complete and eligible inventory remains unemitted, run mining batches from `raw_inventory[]` (no new scan units). Priority: top-organizing root siblings on different axes, then child branches completing attested divisions, then leaves, then newly articulable `needs_bridge` items. Keep A/B ordering (mining grouping batch before mining leaf batch). Default cap 5 per batch; justified overflow up to 10 only with recorded signal (`top_axis_overflow`, `attested_division_overflow`, `child_branch_overflow`, `distinct_mechanism_overflow`, `bridge_overflow`). Iterate mining rounds until yield `<10%` (`new_distinct_concepts_admitted / total_concepts_before_round`), every member records `intra_council_saturation`, `discovery_max_rounds` hit (`round_cap_reached`), or eligible inventory exhausted.
   - Gate: G-P0 coverage (complete verified-foundational coverage map; no unread units). G-P1 proposal validity (required fields, resolvable contiguous `quote_record`, permitted `trace_attests`, source inside `tradition_boundary`, harm-category articulation present, `harm_reading`/`axis` present for grouping proposals; invalid proposals rejected in place and counted). G-P2 batch ordering (Pass A inventory presented before Pass B). No merge/dedupe/rename/reorder during presentation; no cross-examination and no tree synthesis in this stage.
   - Mechanical: `scripts/check-proposals.ps1 <run_id>.ledger.json` (G-P1/G-P2; G-P0 currently procedural/checkpoint-gated).
   - Advance: set `ledger.active_stage` to `"02b-deliberator"` only when G-P0/G-P1/G-P2 pass.

3. `02b-deliberator` (`modules/02b-deliberator.md`)
   - Input: `ledger.roster`, `ledger.proposal_batches[]`, `ledger.concept_proposals[]`, `ledger.concepts` (read-only), `ledger.run_seed`, `ledger.deliberation_mode`.
   - Output: `ledger.turns[]` (append-only, batch-anchored utterances with `batch_id`/proposal ids), `ledger.admission_recommendations[]`, `ledger.trace_readings[]`, `ledger.dissents[]`, `ledger.saturation_notes`, `ledger.trajectory_hash`. No `concepts` writes.
   - Gate: G-D1 uptake (non-opening turns have `target_turn_id` + steelman), G-D2 no-repeat move, G-D3 peripheral latching (not thesis paraphrase), G-D4 anti-centroid entry (banned opening named + different entry used), G-D5 quorum (deep: >=2 consecutive valid rounds, >=3 valid turns each; single-round explicitly limited; 3-turn floor is invented/labelled), G-D6 recommendations recorded for adjudication (no `deferred`), G-D7 dissent (>=2 or explicit none-with-rationale; 2-dissent floor invented/labelled), G-D8 replay (`trajectory_hash` present; structural choices logged/derivable from seed). `deliberation_mode: none` records reason and skips deliberation.
   - Mechanical: `scripts/check-deliberation.ps1` (G-D9/10/11/12) and `scripts/check-deliberation-outputs.ps1` (v5 batch/proposal anchoring + recommendation/trace-reading shape).
   - Advance: set `ledger.active_stage` to `"03-perspective-iterator"`.


4. `03-perspective-iterator` (`modules/03-perspective-iterator.md`)
   - Note: stage 03 is the one creator of admitted concepts. It admits proposals (Phase 0) then realises critique consequences (Phase C). Placement/edge verification belongs to `03b-hierarchy`; metadata to `04`.
   - Input: `ledger.roster`, `ledger.concept_proposals[]`, `ledger.proposal_batches[]`, `ledger.admission_recommendations[]`, `ledger.trace_readings[]`, `ledger.turns[]`, `ledger.dissents[]`, `ledger.critiques[]` (Phase C), and current `ledger.concepts`/`ledger.admission[]`.
   - Output: `ledger.admission[]` (Phase 0 verdicts + edge decisions), `ledger.concepts[]` (admitted/realised records with `admitted_from_proposal_id`), updated proposal/admission-recommendation dispositions, dissent handling, critique realisation fields, `ledger.iteration_log[]`. No TTL export, no metadata completion.
   - Gate: G-A1 every valid proposal in a presented batch has exactly one admission disposition (`admitted`/`merged`/`rejected`; no `deferred`). G-A2 non-editorial broader edge only when grouping trace attested and recorded by a member other than proposer (`trace_readings[] verdict: attested`, predating admission). G-A3 `axis_unstated` grouping may be admitted as label but may not admit children until axis recorded. D8 no silent dissent drop.
   - Mechanical: `scripts/check-admission.ps1 <run_id>.ledger.json` (G-A1/G-A2/G-A3) or `scripts/run-proposal-admission-gates.ps1`.
   - Phase C: realises critique consequences (`new_concept`, `split` as `two_concepts` or `restatement`, `absorb`) by recording realisation basis and writing `realised_by` / `last_changed_pass`; iterates with `03a-critic` to a fixed point. No concept without an admitted/realised basis.
   - Discovery loop (Phase B, intentional): after batch N settles, return to 02 for round N+1 scoped to territory not yet covered; distinctness is checked against this run's admitted concepts only. Each round's yield is `new_distinct_concepts_admitted / total_concepts_before_round`. Stop when yield < 10% for the round, or when every member records `intra_council_saturation`; cap rounds at `ledger.discovery_max_rounds` (hitting the cap is `round_cap_reached`, not saturation).
   - Advance: set `ledger.active_stage` to `"03a-critic"` on exit from Phase C; `"03b-hierarchy"` only once no critique has an unrealised consequence.

4a. `03a-critic` (`modules/03a-critic.md`)
   - Note: runs after 03 and before 03b. A critique can add, split or absorb a concept, so verification sees the final admitted set once.
   - Input: complete `ledger.concepts`, `ledger.raw_inventory` (textual anchors), `ledger.roster`, `ledger.turns`, `ledger.dissents`.
   - Output: `ledger.critiques[]` (one per concept: `steelman`, `critique_type`, `response`, `faulted_quote`, type evidence, `consequence`), `dissents[]` entries where a critique ends in dissent, and a `neighbor_notes` rationale for each reasoned null.
   - Gate: G-C1 coverage (silence is not a pass); G-C2 independence (the critic's tradition differs from the concept's); G-C3 P4 uptake (steelman and response present); G-C4 reasoned null (permitted `stop_condition` and a reason); G-C5 consequence closed; G-C6 a null pass is not saturation; G-C7 located fault (the `faulted_quote` appears in the target concept); G-C8 type-specific evidence and a permitted type/consequence pairing; G-C9 consequences realised (`realised_by` resolves, and matches the split form); G-C10 no stale critique (a concept changed after its critique is re-critiqued). Critic load is capped at three concepts per member, overflow reassigned by seeded order.
   - Mechanical: `scripts/check-critiques.ps1 <run_id>.ledger.json` (G-C1..G-C10).
   - Advance: set `ledger.active_stage` to `"03b-hierarchy"` only when G-C1 to G-C10 pass. A pass containing no `no_change` prints a REVIEW flag; it is not a gate and does not change the exit code.
   - Loop: stage 03 Phase C realises the consequences and returns here for a fresh pass on every concept it changed or created. G-C9 and G-C10 police the loop from this side. It terminates when a pass produces no `new_concept`, `split` or `absorb`.

5. `03b-hierarchy` (`modules/03b-hierarchy.md`)
   - Input: complete `ledger.concepts`, `ledger.admission[]`, `ledger.concept_proposals[]`, `ledger.roster`.
   - Output: verification only: edge decisions marked `redundant` in `admission[].edge_decisions[]` where an equivalent ancestor path is already attested; `ledger.iteration_log[]` note. No concept creation, no hierarchy invention, no G-H2/G-H4.
   - Gate: G-H3 placement (every concept placed or justified top-level with non-empty `top_concept_justification`); G-H5 attested-parent citation (`source_member_id` resolves to roster and `source_text` present; substantive pass-attestation remains manual per G-A2); G-H6 acyclic and resolving.
   - Mechanical entry point: `scripts/run-03b-gates.ps1 <run_id>.ledger.json` runs G-H3, G-H5, G-H6. `scripts/check-hierarchy.ps1` performs the same checks.
   - Advance: set `ledger.active_stage` to `"04-metadata-populator"` only when G-H3/G-H5/G-H6 pass.

6. `04-metadata-populator` (`modules/04-metadata-populator.md`)
   - Input: Admitted `ledger.concepts` and `schemas/concept-property-spec.json`.
   - Output: Full records written to each concept's `properties` object in controlled batches (default: 4 concepts per turn), including flat `harm_category_target_of_impact`/`harm_category_dimension_of_impact` (pending ho-def predicate reconciliation; ledger-carried, not exported as undeclared predicates) and `ho:verbOfInjury` where `trace_attests: instance`; `status: "metadata_complete"` once populated.
   - Gate: Every property the spec assigns to this stage is populated within its cardinality and word budget, every required-by-trace property is present (`ho:authorFigure` always; `ho:verbOfInjury` for instance traces), and every `prov:wasDerivedFrom` object is an absolute IRI before marking `metadata_complete`.

7. `05-exporter` (`modules/05-exporter.md`, executed by `scripts/export-ttl.ps1`)
   - Input: Validated `ledger`, `schemas/concept-property-spec.json`, and `ho-def.ttl` (the declared `ho:` classes and properties).
   - Output: `<run_id>.ttl`, `<run_id>.export-report.json`, and `<run_id>.roster.md` (verbatim roster render), all written by the script.
   - Run: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/export-ttl.ps1 <ledger> -OutDir <dir>`. The stage's model half is auditing the report, not writing Turtle.
   - Gate: Precondition (`scheme.scheme_iri` present, ending in `/`); every emitted predicate is declared in `ho-def.ttl` or W3C-owned; every populated ledger field is mapped or explicitly excluded; every IRI-valued object exists; every roster dimension is byte-identical to the ledger and its recomputed word count matches the stored count. v5: export only admitted concepts and attested broader edges (redundant/rejected edge decisions not exported; unattested edge without decision is legacy fallback with warning); do not mint undeclared target/dimension predicates.
   - Mechanical: `scripts/test-export-edge-filtering.ps1` (smoke). Failure writes no file, only the report. Hand-written TTL is not a pipeline artifact.

## No-Compression Rule (applies to stages 01–05, including 02b)
Persona prose written at stage 01 is reproduced, never summarised. A roster member is stored and printed at full budget: all five dimensions, complete, with bullet and paragraph breaks intact. No stage, and no output renderer, may shorten, paraphrase, reflow, tabulate, or "highlight" a dimension, and no run may enter a roster member who failed stage 01's budget gate on the promise of later enrichment. Where a legacy roster is already short, the exporter prints it and reports the shortfall; it never pads it.

## Namespace Rule (applies to stages 01–05)
- `ho:` — the model/schema layer: classes **and properties**, annotation properties included. Every predicate the pipeline writes is defined here, once.
- `hosh:` — the profiles layer (SHACL shapes).
- `hov:` — vocabulary hubs (concepts).
- `hovoc:` — vocabulary catalogs and their categories, **individuals only**. Never a property, never a class.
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
