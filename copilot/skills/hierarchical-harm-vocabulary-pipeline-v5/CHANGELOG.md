# Changelog â€” hierarchical-harm-vocabulary-pipeline-v5

## v5 (in progress)

**Origin.** Copied from `hierarchical-harm-vocabulary-pipeline-v4` (28 files). v4 is unchanged. v5 revises and upgrades rather than rebuilds.

### Edit 1 â€” references to v4 replaced with v5
- `SKILL.md`: name, description, title, and the "Core V5 Rules" heading.
- Module titles 01, 02, 02b, 03, 03a, 03b, 04, 05: "(V5)".
- `schemas/ledger-schema.json`: schema title and the inventory description.
- `scripts/export-ttl.ps1`: header line "05-exporter (V5)".
- `scripts/tests/README.md`: scope line.

### Edit 2 â€” terminology rule (scoped)
- `SKILL.md`: Core V5 Rules gains rule 4. It applies to prose whose subject is HarmCategory or `skos:Concept` vocabulary; outside that subject the word "class" is ordinary and stays in use (the model layer, `owl:Class`, class hierarchies, class-versus-individual decisions).
- Prose fixed where the subject is vocabulary: 04 "exempt for an editorial upper class" â†’ "exempt for an editorial broader HarmCategory"; 04 "The upper-class exemptions are listed" â†’ "The exemptions listed"; 05 "any id duplicated within its class" and "known field for its class" â†’ "within its record type". Two substitutions from the same pass were reverted: `hovoc:` "never a class" is a model-layer sentence the rule does not govern, and `prov:wasDerivedFrom` "(v1 class)" was restored because "v1 `owl:Class`" asserted a fact about the v1 model that was not checked.
- **Token renamed: `editorialUpperClass` â†’ `editorialBroaderHarmCategory`; `editorial_upper_class_exemptions` â†’ `editorial_broader_harm_category_exemptions`.** The old value named the confusion rule 4 forbids, and it was model-layer, not a vocabulary concept. No ledger under `copilot/runs` carries the old value, so the rename breaks no record. Files: `ho-def.ttl` (scope note records the old name as superseded), `ledger-schema.json`, `concept-property-spec.json`, modules 03b, 04, 05, `check-hierarchy.ps1`, `export-ttl.ps1` (with its two local variables), `scripts/tests/README.md`. Historical run notes keep the old word and are not rewritten.
- **Withdrawn in the same session.** `scripts/check-terminology.ps1`, a word lint over `SKILL.md` and modules 02â€“05, was written and deleted. Its first run returned eleven hits: all legitimate model-layer prose or mechanical phrasing ("within its class"), none the confusion that prompted the rule, which occurred in design notes and chat, where a file lint cannot read. Staying green would have required three exemptions â€” a per-line marker, a line allowlist and a fenced block. Rule 4 clause 5 records the withdrawal so the next session does not rebuild it.

### Edit 3 â€” `ho:harmMechanism` renamed to `ho:harmCategoryMechanism` (category-level clarity)
- **Decision (2026-12-15, design discussion):** keep the property in the `ho:` definition namespace (schema/term namespace); do **not** rename to an "assessed..." form. Rename to make the category-level subject explicit and distinguish it from a possible future assessed-harm-instance mechanism.
- **Core schema:** `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` â€” term IRI and label renamed (`ho:harmMechanism` / "harm mechanism" â†’ `ho:harmCategoryMechanism` / "harm category mechanism"); definition text kept (already category-level: separates sibling categories).
- **v5 spec:** `schemas/concept-property-spec.json` â€” property key `ho:harmMechanism` â†’ `ho:harmCategoryMechanism`, `ledger_field` `harm_mechanism` â†’ `harm_category_mechanism`.
- **v5 skill/modules/scripts/tests:** module 02, 03, 03a, 04, 05; `ledger-schema.json`; `sample-ledger.json`; `scripts/export-ttl.ps1`; `scripts/check-critiques.ps1`; `scripts/tests/fixtures/base-03a.ledger.json`; `scripts/tests/fixtures/base-03b.ledger.json`. All `ho:harmMechanism` / `harm_mechanism` references updated to `ho:harmCategoryMechanism` / `harm_category_mechanism`.
- **v5 design notes updated for consistency:** `Design Note - Pipeline v5 - Top-Down Stage Table.md` and `Design Note - Pipeline v5 - Module Function Brief.md` (proposal-record field name aligned). The draft proposal-field description ("the injury this leaf names") remains a separate semantic issue flagged in discussion, not changed by this rename.
- **Not rewritten:** v4 skill, historical run ledgers/TTLs under `copilot/runs/`, and session notes/logs (they record what existed at the time). Existing exported TTL/ledger data using `harm_mechanism` is therefore historical; a migration would be needed if those records are re-exported under the renamed schema.

### References to v4 deliberately kept
These name existing data or record history. Renaming them would break a link or falsely attribute a source.
- `schemas/concept-property-spec.json`, `budget_source` fields ("v4 spec (2026-12-08)" and similar). These record where each word budget came from. The v4 spec is the source, so the attribution is correct.
- `schemas/sample-ledger.json`, `run_id` "classical-philosophy-v4-sample". Existing sample identifier.
- `scripts/export-ttl.ps1`, usage example path `hovoc-v4-ancient-council-20261208-01.ledger.json`. Points at an existing run file.

### Known defects carried from v4 (to be revised in later edits)
Recorded from the 2026-12-12 Opening Share test. These are the target of the v5 revision, not yet changed:
1. Stage 02 does not capture candidate parent hints, so the hint channel (G-H2) never runs.
2. Stage 02 permits knowledge beyond the persona, producing persona drift (R-10) and untraced output (R-11).
3. Traceability is a prose requirement, not a gate the checker reads.
4. The 03 realisation step creates splits without a distinctness check (CP-16 was a restatement; CP-17 was unsourced).
5. The 03a stop-condition values are not enforced (CP-04 and CP-14 used non-standard values).
6. The test harness does not enforce a matched model across the comparison arms.

### Reusable from v4 and the Opening Share test (to be retained, possibly revised)
- The Opening Share Rule (`design note: Design Idea - Opening Share Rule for Generative Deliberation`), as an optional, flagged stage-02 variant. Off by default; the 2026-12-12 test did not show it helps.
- The gates that caught real faults: G-C7 (verbatim faulted quote), G-C8 (type-specific evidence), G-C9 and G-C10 (realisation and staleness), G-H5 (attested citation resolves), and the REVIEW flag for a pass with no null.
- The seeded derivation `sha256(seed|round|roster_index|claim)` with author exclusion, verified against the baseline's recorded schedule.
- The record-not-transcript principle for deliberation.

### Open for decision before later edits
- Whether the Decision 1B editorial-parent machinery is kept, given that it produced two thin suggested groupings in the test run. **Settled 2026-12-15: dropped (Decision 1B).**
- Whether the Adikia, Stoic, Daoist and Buddhist material from the 2026-12-12 run is carried into v5 as a test corpus.

### Edit 4 â€” Â§9 step 1 schema (accepted stage table; 1B dropped; Â§1.2 reconciled)
- **`schemas/ledger-schema.json`:** removed `raw_inventory[].candidate_parent_hints`, top-level `hint_rejections[]`, and `concepts[].origin_hint_ids` (hint channel replaced by proposal/tag model). Removed `concepts[].node_type` and editorial-branch field (1B dropped). Replaced `domain_of_impact` with `harm_category_target_of_impact` and `harm_category_dimension_of_impact` on raw inventory/concepts (HISL slice; enum reconciliation pending). Added `concepts[].admitted_from_proposal_id` and `concepts[].trace_attests`. Renamed critique consequence `new_leaf` -> `new_concept`; widened `misclassification.should_be` to include `top`; added `critiques[].proposal_ids`. Added turn fields `batch_id`, `target_proposal_ids[]`, `grounded_in_proposal_ids[]`, `batch_outcome`. Added top-level `concept_proposals[]` (A/B/C buckets, trace/quote, source_material, boundary/containment/shortfall), `proposal_batches[]`, `trace_readings[]`, `admission[]` (with `edge_decisions[]`), and `rejection_summary`.
- **`schemas/concept-property-spec.json`:** replaced `editorial_broader_harm_category_exemptions` with `grouping_exemptions` (`ho:verbOfInjury`) per 1B drop / trace-conditioned obligation. Updated enforcement scope text to remove `nodeType`/editorial branch. Updated `ho:verbOfInjury` rule: required when `trace_attests` is instance; not required when `trace_attests` is grouping.
- **Not changed yet (later Â§9 steps):** modules 02/02b/03/03b/04/05/spec text, scripts (`check-proposals.ps1`, `check-admission.ps1`, hierarchy/hint-accounting retirement), fixtures/sample ledger. Sample ledger still uses old hint/leaf shape and will need migration in step 7.

### Edit 5 â€” Â§9 step 2 module 02 (Pass A/B proposal model)
- **`modules/02-domain-enumerator.md`:** rewritten for v5 top-down. Replaced hint-capture/projection flow with Pass A grouping proposals (isolated, trace_attests grouping, boundary/containment axis, shortfall record), consolidation into `proposal_batches[]` (presentation only), Pass B leaf proposals (inventory in view, tagged to grouping proposal ids or explicit `untagged_reason`, required mechanism/target/dimension for leaves), and batch close (`rejection_summary`). G-P1 validity/tradition_boundary checks at write time; in-place rejection counted, not silent. No `concepts`, no edges, no turns. Raw inventory retained (no `candidate_parent_hints`).

### Edit 6 â€” Â§9 step 3 module 02b (batch anchoring + admission recommendations)
- **`modules/02b-deliberator.md`:** rewritten for v5 top-down deliberation. Unit is a grouping + tagged leaves (batch anchoring), not one turn per proposal. Round 1 opens on a `proposal_batches[]` batch; turns carry `batch_id`, `target_proposal_ids[]`, `grounded_in_proposal_ids[]`, and required `batch_outcome` dispositions. Adds `trace_readings[]` (attested/not_attested/ambiguous; other-than-proposer reading required before non-editorial edge passes G-A2 at admission). Replaces `candidate_deltas` with `admission_recommendations[]` (contain/exclude/retag/merge_groupings/split_grouping/new_concept/contest_trace/no_change); 03 sets disposition. Dissents may name `proposal_ids`. No `concepts` writes; trajectory hash covers v5 turn fields.
- **`schemas/ledger-schema.json`:** added top-level `admission_recommendations[]` (missed in Edit 4). Fixed `critiques[].should_be` to declare enum `sibling|child|parent|top|null` (Edit 4 patch had targeted wrong path).

### Edit 7 â€” Â§9 step 4 module 03 (Phase 0 admission + Phase C realisation)
- **`modules/03-perspective-iterator.md`:** rewritten for v5. Added Phase 0 admission (one creator): disposes every valid proposal in presented batch as `admitted|merged|rejected` (no `deferred`), writes `admission[]` with per-edge decisions/readings, creates concepts with `admitted_from_proposal_id`, `trace_attests`, carried A/B/C essentials, `status: admitted_metadata_pending`; writes `broader_ids`/`narrower_ids` only for attested accepted edges; top = admitted concept with no accepted broader edge + `top_concept_justification`. Enforces G-A1-G-A3 and one-way boundary (admission never edits admitted concept content; realisation never creates concept without admitted basis). Phase B synthesis sweep dropped (admitted set is the set). Phase C realises critiques with `new_concept` consequence name and admitted-basis requirement; no_change/dissent create nothing. Consumes admission_recommendations + dissents.

### Edit 8 â€” Â§9 step 5 module 03b verifier-only (+ 03a alignment)
- **`modules/03b-hierarchy.md`:** rewritten as verifier/normaliser. Removed hint-accounting (G-H2), parent-proposal creation, and Decision 1B/editorial-node guards (G-H4/nodeType). 03b now verifies admitted structure only: placement/top justification (G-H3 re-check), parent citation resolution (G-H5), acyclic/resolving broader relation (G-H6), and order (G-H1). Adds redundant-edge normalisation: a direct edge implied by an attested chain is marked `redundant` in `admission[].edge_decisions[]` (kept in record, not exported).
- **`modules/03a-critic.md`:** aligned consequence vocabulary to v5 (`new_leaf` -> `new_concept`; `candidate_deltas` reference -> `admission_recommendations`); clarified 03 realises new concepts only with admitted proposal/trace basis.
- **`schemas/ledger-schema.json`:** extended `admission[].edge_decisions[].decision` enum with `redundant` (attested-but-implied; exporter skips).

### Edit 9 â€” Â§9 step 6 module 04/05 + spec alignment
- **`modules/04-metadata-populator.md`:** rewritten for v5 admission model. Filters `admitted_metadata_pending` (legacy statuses tolerated). Renders from admitted A/B/C material (`boundary_statement` -> `skos:scopeNote`, gloss -> `skos:definition`, `prov:wasDerivedFrom` points to proposal/trace). Conditional obligations: `ho:authorFigure` required for every attested concept; `ho:verbOfInjury` required only when `trace_attests=instance`; target/dimension required flat fields for admitted leaf/instance concepts. No 1B editorial exemptions. No reconstruction of missing source-visible material.
- **`modules/05-exporter.md`:** rewritten for v5. Exporter emits `skos:broader` only for edges dispositioned `attested` in `admission[].edge_decisions[]` (not inferred from child `broader_ids` alone); does not export `redundant`/`rejected` edges. Removes `ho:nodeType`/1B branch. Reports groupings by attestation status and redundant-edge count. Target/dimension remain ledger-carried until ho-def declares predicates.
- **`schemas/concept-property-spec.json`:** replaced `ho:domainOfImpact` with `ho:harmCategoryTargetOfImpact` and `ho:harmCategoryDimensionOfImpact` as flat ledger-carried fields (`in_metadata_block: false`, populated by 03/admission; required for admitted leaf/instance concepts by 04 gate) pending ho-def predicate declaration/enum reconciliation.

### Edit 10 - §9 step 7 scripts/fixtures (core pass; fixtures partially migrated)
- **scripts/check-proposals.ps1 (new):** mechanical G-P1/G-P2 checks (proposal required fields/quote/trace/boundary/containment/leaf fields, batch refs, rejection_summary count, leaf tag-or-untagged_reason, grouping accounting).
- **scripts/check-admission.ps1 (new):** mechanical G-A1-G-A3 checks (presented-batch proposal coverage, one admission record, no deferred, recommendation dispositions; attested/redundant edge requires reading verdict attested by non-proposer; axis_unstated grouping cannot admit child edges).
- **scripts/check-hierarchy.ps1:** updated to v5 (removed node_type/1B exemption; G-H3/G-H5/G-H6 only).
- **scripts/run-03b-gates.ps1:** updated to v5 (runs G-H3/G-H5/G-H6 only; marks G-H2/G-H4 removed, G-H1 manual).
- **scripts/check-hint-accounting.ps1:** retired as tombstone (exits 2 with pointer to new scripts).
- **scripts/check-critiques.ps1:** aligned consequence token new_leaf -> new_concept.
- **scripts/export-ttl.ps1:** minimal v5 patches - filters broader_ids export by admission[].edge_decisions[] (exports only attested; drops/reports redundant/rejected; warns on missing decision), removes nodeType/1B emission/exemption, makes domain_of_impact legacy-only, updates known-field lists for v5 concept/proposal/admission fields.
- **schemas/sample-ledger.json:** migrated to minimal v5-shaped sample (proposals/batches/admission/trace_readings, target/dimension, admitted_from_proposal_id, admitted_metadata_pending).
- **Tests/fixtures:** migrated 03b fixtures/harness to v5 (G-H3/G-H5/G-H6 only; hint/G-H2 cases removed) and verified pass (8/8). Migrated 03a fixtures/harness to v5 `new_concept` semantics (cases + test header updated; schema critique consequence enum fixed from v4 object/new_leaf to flat v5 string/new_concept) and verified pass (26/26). Migrated 02b base/fixture generator/harness to v5-shaped ledger context (proposal_batches/concept_proposals/admission_recommendations/trace_readings + turn batch/proposal anchor fields); G-D9/10/11/12 cases unchanged and verified pass (11/11). `check-deliberation.ps1` unchanged (turn-engagement gates still applicable). scripts/tests/README.md annotated. Remaining follow-up: add check-proposals/check-admission smoke tests (and optional runner); add export-ttl v5 admission-edge filtering/redundant-reporting fixture coverage; consider mechanical checks for v5 02b batch/trace/admission-recommendation outputs.


### Edit 11 - §9 step 7 smoke tests for proposal/admission gates
- **Added:** `scripts/tests/fixtures/base-proposals.ledger.json`, `base-admission.ledger.json`, `scripts/tests/new-proposal-fixtures.ps1`, `scripts/tests/new-admission-fixtures.ps1`, `scripts/tests/test-proposal-gates.ps1` (13/13 pass), `scripts/tests/test-admission-gates.ps1` (10/10 pass).
- **Fixed:** `scripts/check-admission.ps1` G-A3 now treats an admitted concept id as axis_unstated when its source grouping proposal (or admission record) is xis_unstated (caught by new smoke test).
- **Remaining:** export-ttl.ps1 v5 admission-edge filtering/redundant-reporting fixture coverage; residual mechanical gap for v5 02b batch/trace/admission-recommendation outputs.

### Edit 12 - §9 step 7 export-ttl v5 edge-filtering fixture coverage + bug fixes
- **Added:** `scripts/tests/test-export-edge-filtering.ps1` - smoke test for export-ttl v5 admission-edge filtering (attested exported; redundant/rejected not exported; missing edge decision exported as legacy fallback with warning). Passes.
- **Fixed (export-ttl.ps1 regressions from Edit 10 patch):** repaired mangled variable names in the admission-edge filtering block (shell here-string replacement had stripped `$` vars); made `domain_of_impact` legacy access strict-mode safe via `Get-Prop`; added v5 top-level keys (`concept_proposals`, `proposal_batches`, `trace_readings`, `admission`, `rejection_summary`, `admission_recommendations`) to coverage known-top list so v5 ledgers pass coverage gate.
- **Verified:** `test-export-edge-filtering.ps1` passes; `export-ttl.ps1` runs on `schemas/sample-ledger.json` (status written, no gate failure on coverage).
- **Residual gap:** no mechanical gate for v5 02b batch/trace/admission-recommendation outputs; optional combined runner for proposal/admission gates not added.

### Edit 13 - §9 step 7 combined proposal/admission runner + full harness sanity pass
- **Added:** `scripts/run-proposal-admission-gates.ps1` (runs G-P1/G-P2 + G-A1/G-A2/G-A3; same pattern as run-03b-gates).
- **Verified (all v5 harnesses green):** test-02b-gates 11/11, test-03a-gates 26/26, test-03b-gates 8/8, test-proposal-gates 13/13, test-admission-gates 10/10, test-export-edge-filtering pass.
- **Residual gap:** no mechanical gate for v5 02b batch/trace/admission-recommendation outputs (module requires them; script currently checks only turn-engagement G-D9/10/11/12).

### Edit 14 - v5 02b output mechanical checks (residual gap)
- **Added:** `scripts/check-deliberation-outputs.ps1` - mechanical checks for v5 02b outputs: turn batch_id/target_proposal_ids/grounded_in_proposal_ids presence and resolution, admission_recommendation required fields/type/refs, trace_reading required fields/verdict/refs. Smoke-checked against sample + base-02b fixture and a missing-batch_id failure case.
- **Note:** complements `check-deliberation.ps1` (G-D9/10/11/12 turn engagement). No full fixture harness added yet.

### Edit 15 - 02b output checker fixture harness
- **Added:** `scripts/tests/new-02b-output-fixtures.ps1`, `scripts/tests/test-02b-output-gates.ps1` (14/14 pass) covering `check-deliberation-outputs.ps1`.
- **Verified:** `test-02b-output-gates.ps1` 14/14 OK.

### Edit 16 - v5 SKILL.md contract polish + exporter knownTop cleanup
- **Updated:** `SKILL.md` stage sequence/gates rewritten to match implemented v5 modules: 02 now Pass A/B proposal+batches (G-P1/G-P2); 02b now batch-anchored turns + `admission_recommendations[]`/`trace_readings[]` (no `candidate_deltas`); 03 now Phase 0 admission (G-A1/G-A2/G-A3, `admitted_from_proposal_id`) + Phase C realisation (`new_concept`); 03a loop terminates on no `new_concept`/`split`/`absorb`; 03b now verifier-only (G-H3/G-H5/G-H6, no G-H2/G-H4/hints/node_type/editorial path); 04 mentions target/dimension split + verbOfInjury-by-trace; 05 notes attested-edge filtering and no undeclared target/dimension predicates. Added mechanical gate command references.
- **Fixed:** `scripts/export-ttl.ps1` `knownTop` removed stale v4-only `hint_rejections`/`candidate_deltas` (v5 ledgers don't carry them; dead delta-load code left harmless). Export smoke still passes on `schemas/sample-ledger.json`.
- **Note:** one small mojibake gate-line block in SKILL.md was repaired via a mechanical PowerShell regex replacement (shell rewrite of 3 lines) because the exact chars could not be matched by the edit tool; change is limited to that block.

### Edit 17 - intentional discovery loop, offer-count rule, top-level preference
- **Offer count (02, both passes):** one rule: 3-5 proposals per member per round for Pass A groupings and Pass B leaves; below 3 records `proposal_shortfall` (`target: 3`). Resolves prior 5-cap (groupings) vs 3-5 (leaves) inconsistency.
- **Top-level preference (02 Pass A):** propose the highest distinct grouping not already admitted in this run; else a first-level-down sibling under an existing attested top grouping. Never invent an unattested grouping.
- **Distinctness set:** this run's admitted concepts only (prior runs/vocabularies not compared).
- **Discovery loop (03 Phase B, revived):** after batch N settles, return to 02 for round N+1 scoped to uncovered territory; admit via 02b/Phase 0/Phase C; yield = new distinct admitted / total before round. End: yield < 10% for the round (v4 end condition) or all members `intra_council_saturation`; safety cap `ledger.discovery_max_rounds` recorded as `round_cap_reached`.
- **2026-12-16 (framing field, v5.1):** added `framing` (`harm_statement | remedy_goal | method | definition`) to SKILL 2b, the schema inventory row, the gate (G-P2), and the scan prompt. The capacity precondition now requires `framing=harm_statement` as well as `value_present=yes` and `clause_function=harm_occurring`. Motivation: the 11 survivors of the previous precondition included method, definition and risk-conceptualisation rows (SND-039, SCI-036, SND-002, SND-038, SCI-025, A15-005), which are not harm divisions. Open: whether `definition`-framed rows can supply a gloss for an adjacent harm category is a separate decision, not decided here.
- **2026-12-16 (polarity / setback precondition, v5.1):** defined `setback_present`, `value_present`, `remedy_marker`, `polarity` (`setback|prevention_goal|neutral`), `polarity_chain` once in SKILL 2b, with the polarity trigger (LLM judgement only when setback and remedy both present) and the capacity precondition (`organizing_capacity: yes` requires `value_present=yes` and `polarity=setback`). Added to ledger-schema inventory row; enforced in `check-proposals.ps1` G-P2 for v5.1 rows; referenced by name in 02 and `prompts/v51-scan-subagent.md`. The 2026-12-16 `yes` set (56) was over-inclusive (remedy and method sentences passed the valued-target test); this precondition is the proposed correction, not yet validated on the 36 double-negative clauses.
- **2026-12-16 (verbatim enforcement, v5.1):** inventory `excerpt_or_passage_pointer` must be a verbatim span from `source_file` or be empty with `needs_bridge`; a locator alone is no longer valid. `quote_record.words` must trace to a verified inventory excerpt. `direct` text_support is allowed only when the span is gate-verified. Commentary-sourced quotes are checked against the foundational file only. `check-proposals.ps1 -SourceDir` runs a whitespace-normalised substring check on all v5.1 excerpts and quotes (flagged 23/200 on the 2026-12-16 ros-03 scans). Added `prompts/v51-scan-subagent.md` as the reusable scan prompt.
- **2026-12-16 (terminology unification):** defined `axis` (principle of division) and `organizing_capacity` (`yes|no|unclear`, operational test) once in SKILL 2b; 02 scan classification, 02 placement/guardrails, 03b, and ledger-schema `axis` description now refer to those names. Replaced variant phrasings ("organizing capacity", "principle of division", "containment") in those places. Open: `containment_axis` (G-A3, G-P1) is retained as a separate legacy field; it is not yet reconciled with `axis`.
- **2026-12-16 (post-run design fixes):** added leaf/branch organizing-capacity + promotion rule (SKILL 2b, 02/03/03b cross-references); added inventory mining pass (post-G-P0, no re-scan) with per-batch cap and deferred `proposal_selection[]` accounting; fixed `check-proposals.ps1` Get-Array flattening bug that broke multi-`proposed_broader_ids`; renamed `inter_council_saturation` -> `intra_council_saturation` across skill/schema/scripts/tests. Schema fields for `proposal_selection`/mining-round accounting still to be added.
- **Phase E:** yield measured per discovery round; iteration_log entries are per round.
- **Phase C termination:** critique loop only; discovery end is Phase B's own rule.
- **SKILL.md:** 02 and 03 entries updated; fixed stray backtick in 02b advance line.
- **Open follow-up:** `ledger.discovery_max_rounds` and `round_cap_reached` are not yet in `ledger-schema.json`; 02 and 03 gate scripts do not yet check round yield.
### Edit 18 - fix-up after Edit 17
- **SKILL.md:** removed duplicated 02b advance line and stray backtick; repaired split token in Terminology Rule item 4 (`nodeType`); restored 02b mechanical-check line.
- **schemas/ledger-schema.json:** `iteration_log` now uses round fields (`round_number`, `new_concepts_admitted`, `total_concepts_before_round`, `marginal_yield_pct`, `saturation_reached`, `saturation_gate`, `notes`); saturation_gate enum adds `round_cap_reached`; added top-level `discovery_max_rounds` (integer, min 1).
- **Verified:** all v5 harnesses still pass (02b 11/11, 02b-outputs 14/14, 03a 26/26, 03b 8/8, proposals 13/13, admission 10/10, export edge-filtering pass); export-ttl smoke on sample ledger writes.

### Edit 19 - tradition boundary (module 01, schema, skill)
- **Module 01:** new `Tradition Boundary` section: each member carries 5-8 foundational texts from its own tradition (title, edition/translator, locator policy, `verified`); trim above 8 recorded. Rejection gate rows added (fewer than 5; unrecorded trim above 8; non-own-tradition text). Ledger output item 1 lists `tradition_boundary`.
- **Schema:** `roster[].tradition_boundary` (array, 5-8, item required title/edition_or_translator/locator_policy/verified) and `roster[].trim_note`; `tradition_boundary` added to roster required.
- **SKILL.md:** new section 2a (tradition boundary, derived in stage 01, enforced by G-P1); stage 01 output and gate updated; stage 02 G-P1 names the boundary and verified/unverified citation rule.
- **Not yet done:** the v5 run ledger `hovoc-v5-ancient-council-20261215-a3f1` does not yet carry `tradition_boundary` on its roster; it must be added before stage 02 G-P1 can run.

### Edit 20 - domain scope, harm frame, commentary boundary, text-checking (2026-12-16)
- **SKILL.md:** new section "Domain Scope and Harm Definition": scope is categories of harm, not harm; frame gives harm, perspective, target, setback forms (diminishment, destruction, obstruction, ruin, deprivation), bearer (examples "not limited to"), and the unattested-valuation note. Kinds of target and perspective are proposed by the traditions.
- **SKILL.md, section 2a and stage 01:** boundary holds 5-8 foundational texts (`kind: foundational`) plus qualifying academic commentary (`kind: commentary`); commentary counts toward neither floor nor cap. Quotes may come from commentary only where the citation resolves to a foundational text in the boundary.
- **SKILL.md, stage 02 and module 02:** text-coverage map, whole-text classification scan and axis statement added as stage 02 steps; commentary-quote rule added (`via_commentary`).
- **Module 01:** source rule and rejection row updated for commentary; entry shape adds `kind`; floor and cap apply to foundational texts.
- **scripts/check-proposals.ps1 (G-P1):** checks `via_commentary` (commentary entry and foundational entry in the member's boundary, and quote source names the foundational text); checks that a non-commentary quote source names a foundational boundary text, matching title main name or `aliases`.
- **Verified:** run on `hovoc-v5-classical-council-20261215-7c4e`: 48 entries tagged `kind: foundational`; aliases added to Daodejing and Zhuangzi entries; G-P1 fails on six `ros-06` (Lucretius) proposals whose quote source is Bailey's introduction (commentary, no `via_commentary`). G-P2 passes.
- **Not yet done:** `schemas/ledger-schema.json` does not declare `kind`, `aliases` or `harm_definition`; stage 02 not regenerated under the foundational division rule.

### Edit 21 - coverage loop, harm-category articulation, relevance-first boundary (2026-12-16)
- **`SKILL.md`:** added Category bridge rule to Domain Scope/Harm Definition (target-division texts may ground grouping proposals when `harm_reading` bridge is recorded). Rewrote stage 01 boundary output/gate to require relevance-first selection and `relevance_reason`. Rewrote stage 02 to require executable full-corpus coverage loop (G-P0), `coverage_map[]`/`scan_cursor` resume state, four scan passes (division/principle, target-side, harm-side, structure patterns), inventory-before-placement with provisional level/axis/relation, Pass A/Pass B synthesis after coverage, articulated harm-category formation (`Setbacks to...` / setback+valued target+bearer), required `harm_reading` bridge and `axis`, contiguous verbatim passage rule, and gate->next-action mapping. G-P0 is procedural/checkpoint-gated; G-P1/G-P2 remain mechanical via existing script.
- **`modules/01-council-instantiator.md`:** replaced Tradition Boundary with relevance-first method (map loci via commentary/reference, select primary texts by harm-relevant loci, verify before citing). Added `relevance_reason`/`cites_foundational_texts` to entry shape and ledger output; added rejection-gate rows for missing relevance/edition/locator fields.
- **`modules/02-domain-enumerator.md`:** full rewrite. Adds coverage loop/worklist/cursor/checkpoint/resume, G-P0 gate, hit inventory dispositions, provisional placement (`top_organizing`/child/grandchild/unknown, root_sibling/cross_axis/etc.), Pass A top-organizing synthesis across full corpus, harm-category articulation rule, `harm_reading`/`axis`/`category_form` proposal fields, passage rule, and gate->next-action table.
- **`schemas/ledger-schema.json`:** minimally extended (backward-compatible, optional) with top-level `coverage_map` and `scan_cursor`; roster boundary entry `relevance_reason` and `cites_foundational_texts`; proposal `axis`, `category_form`, `harm_reading`; raw inventory scan/placement fields (`disposition`, `proposed_level`, `proposed_parent_id`, `axis`, `relation_to_existing`, `signal_type`, `excerpt_or_passage_pointer`, etc.).
- **Compatibility note:** `scripts/check-proposals.ps1` was not changed (still enforces G-P1/G-P2 field/boundary/quote-shape checks). New G-P0 and harm_reading/articulation requirements are enforced by module/skill procedure until script is extended. Existing ledgers remain schema-compatible because new fields are optional.
