---
fileClass: Idea
type: note
status: developing
bookmark: draft
canonical_id: ho-v5-pipeline-design-notes-part-3
tags: [ontology/harm, design-notes, pipeline/v5, harm-category, coverage, articulation]
aliases: ["Harm Category Pipeline Skill v5 Design Notes - Part 3", "Pipeline v5 Part 3 - Coverage and Articulation"]
created: 2026-12-16
updated: 2026-12-16
---

# Harm Category Pipeline Skill v5 Design Notes - Part 3 - Full-Corpus Coverage, Harm-Category Articulation, and Organizing Axes

*This note is a record of design realizations from a working session (2026-12-16) on the v5 harm-category pipeline, focused on why the Aristotle/Peripatetic dry run surfaced a good top target-axis grouping but missed other top groupings and left category labels under-articulated. The source is this conversation context (no saved transcript file); session wording is quoted from conversation messages in context, with cuts marked `…`. Each entry gives session wording, then four framings: what it **extended**, what it **accomplished**, what it **enabled the model to represent**, and what was **distinctive**. A **Discussion** follows each entry. Nothing in this note is logged in [[Decisions_Log]] yet.*

Source: current Copilot session (2026-12-16, v5 pipeline / Aristotle dry run and skill-rules refinement). Related: [[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]], [[Harm Category Pipeline Skill v5 Design Notes - Part 2 - Scope, Harm Definition, Boundary and Text-Checking Rules]], [[hierarchical-harm-vocabulary-pipeline-v5/SKILL]].

## 1. Relevance-first tradition boundary selection

**Session wording (user):** "i'm concerned that our rule about tradition sources is arbitrary. there are many core sources by socrates and plato and i think we need a more defensible method of finding the best ones, where best means texts that contain discussion relevant to the task in hand"

**Session wording (assistant, synthesized method):** "Selection method (relevance-first). 1. Map loci: use scholarly commentary/reference works to identify where the tradition states (a) valued targets/goods/ends/functions, (b) harm/wrong/injury/loss, (c) divisions/classifications of those, and (d) concrete instances. 2. Select primary texts that contain those loci. For each text record a relevance reason: `value_theory`, `harm_definition`, `harm_division`, or `harm_instance`. 3. Verify edition/translator and locator policy before citing. Unverified entries may remain only with `verified: false` and a recorded reason."

- **Extended:** Part 2's tradition-boundary rule (foundational texts + qualifying commentary; quotes checked against foundational text) by replacing canon-prestige selection with a relevance-to-task selection method.
- **Accomplished:** Made boundary construction defensible for the harm-category task: texts are included because they contain harm-relevant loci, not because they are generically canonical.
- **Enabled the model to represent:** A boundary entry's `relevance_reason` (`value_theory` / `harm_definition` / `harm_division` / `harm_instance` / `support`), and a two-step discovery path where commentary maps loci and primary texts anchor evidence.
- **Distinctive:** The boundary is no longer "important texts by figure"; it is a relevance-scoped evidence surface for categories of harm.

**Discussion.** The Aristotle dry run made the gap concrete: Rhetoric yielded strong top-level and harm-definition material but was missing from the M01 boundary, while some boundary texts had no established relevance reason. The refinement keeps the Part 2 quote rule intact (commentary discovers; foundational text anchors) but changes how texts enter the boundary. This also makes later coverage claims auditable: a scan can be complete only relative to verified, relevance-justified foundational texts.

## 2. Full-corpus scan as an executable coverage loop

**Session wording (user):** "how do we require a full corpus scan? … getting all of these into inventory seems important"

**Session wording (user):** "wont that gate simply stop the process without an explicit iteration? how does the LLM know what process to follow to get to a gate passing result"

**Session wording (assistant):** "Yes. As written, a gate alone is just a stop condition. The module needs an explicit loop that produces the passing state."

**Session wording (assistant):** "The gate is the test. The loop is the method. The checkpoint is what makes the loop resumable. All three have to be in the skill, or the agent either stops early or fails late."

- **Extended:** Stage 02's "text-coverage map" and "classification scan" requirements into an executable procedure with state.
- **Accomplished:** Prevented the "found a good top set, stop" failure by making full coverage a resumable process rather than an intention.
- **Enabled the model to represent:** `coverage_map[]` rows (`text_id`, unit, `scan_status`, `scan_passes`, hit ids/count, note), `scan_cursor` (`current_text_id`, `next_unit`, completed/total), and an explicit G-P0 coverage gate.
- **Distinctive:** The rule does not merely require completeness; it specifies how the agent reaches completeness and where it resumes after interruption.

**Discussion.** The procedure is: build worklist from verified foundational boundary texts/units; for each unread unit run the scan passes; record every hit; update coverage; checkpoint after each unit; resume from `next_unread_unit` when interrupted. Completion is defined negatively and positively: no unread verified foundational units, and every not-relevant/deferred unit has a reason (`deferred` blocks completion). This makes "scan the whole corpus" operational for an LLM rather than aspirational.

## 3. Inventory completeness before hierarchy placement

**Session wording (user):** "how do we require a full corpus scan? i am thinking that we would have surfaced many more proposals but perhaps classifiable as root siblings or children/grandchildren? getting all of these into inventory seems important"

**Session wording (assistant):** "Inventory completeness comes from coverage; hierarchy comes after inventory."

- **Extended:** The proposal-inventory idea into a two-phase discipline: collect/dispose hits first, place them second.
- **Accomplished:** Preserved candidates that are real but not yet placeable, including cross-axis top siblings and lower-level children/grandchildren.
- **Enabled the model to represent:** Hit dispositions (`candidate_grouping` | `candidate_leaf` | `candidate_definition` | `duplicate` | `not_harm_related` | `needs_bridge` | `unclear`) and provisional placement (`proposed_level`: `top_organizing` | `child` | `grandchild` | `unknown`; `relation_to_existing`: `root_sibling` | `child` | `grandchild` | `cross_axis` | `duplicate_candidate` | `unknown`; optional `proposed_parent_id`; `axis`).
- **Distinctive:** "Unknown" is a valid inventory state; it is not grounds for silent discard.

**Discussion.** The Aristotle case showed the risk: external/body/soul is a top target-axis grouping, but bearer-scope and transaction/culpability divisions are also real and may be top siblings on other axes or lower nodes. The inventory rule prevents the first coherent hierarchy from suppressing other candidates. Placement remains provisional at stage 02; admission and hierarchy stages can later test it.

## 4. Multi-pass top-category scan across the full corpus

**Session wording (assistant, drafted rule):** "For every scanned unit, run all passes: 1. Division/category/top-level/principle-of-division signals. 2. Target-side signals (goods, ends, functions, flourishing, valued things, capacities). 3. Harm-side/setback signals (harm, injury, wrong, loss, ruin, deprivation, obstruction, destruction, diminish). 4. Structure patterns (some...others, either...or, numbered lists, divided into). Record every hit as an inventory candidate, even if weak..."

**Session wording (assistant):** "\"Found one top grouping\" is not a stop condition. Other top root siblings on other axes are expected."

- **Extended:** The earlier "classification scan" (division-language search) into a broader multi-signal scan that can find organizing categories even when the text states valued targets rather than harms.
- **Accomplished:** Made target-side goods divisions discoverable as harm-category candidates through an explicit bridge, while still capturing explicit harm-side divisions.
- **Enabled the model to represent:** Four named scan passes and a hit record with `signal_type` (`division` | `target` | `harm` | `structure` | `definition`), excerpt/passage pointer, and disposition.
- **Distinctive:** The scan looks for the materials from which harm categories are formed, not only for sentences that already say "harm category."

**Discussion.** This was the key Aristotle lesson. NE I.8 and Rhetoric I.5 state a goods division (external/body/soul), not a harm taxonomy. The harm category is formed by applying the frame's setback/privation bridge. At the same time, Rhetoric I.13 and NE V give explicit wrong/injury divisions. The scan must catch both kinds of evidence or it will miss top organizing categories that are obvious in the tradition but indirect in form.

## 5. Axis/facet as organizing principle of division, not the category itself

**Session wording (user):** "is it fair to say that what you describe as axis ( i am also thinking of facet in the sense of our hub design) is actually another high level organizing \"principle' but possibly principle in a slightly different sense?"

**Session wording (assistant):** "Yes, that's fair. It's \"principle\" in a slightly different sense.
- **Sense A (principle as basis/criterion of division):** the axis/facet you use to organize. \"Organize harms by the valued target they set back\" is a principle of division. So are \"organize by mechanism/process\", \"by bearer/relation\", or \"by norm broken\". This is the same narrow sense as \"basis/criterion/rule of division\".
- **Sense B (the categories produced by that principle):** external/body/soul are top categories under the target axis. Clandestine/violent are categories under the mechanism axis.
So the two-level structure is: **organizing axis (principle of division) -> top categories on that axis**."

- **Extended:** The "axis statement" requirement by clarifying its conceptual role and separating it from category labels.
- **Accomplished:** Prevented flattening categories from different organizing bases into one pseudo-list.
- **Enabled the model to represent:** An explicit `axis` field (target / mechanism / bearer_scope / culpability / norm_source / process / other) alongside category proposals and inventory hits.
- **Distinctive:** Axis/facet is treated as a high-level organizing principle, but in the sense of division criterion, not as the harm category itself.

**Discussion.** The candidate axes discussed in session were:

| Candidate axis (principle of division) | Top categories (examples) | Aristotle locus | Caution |
|---|---|---|---|
| Valued target / good set back | external / body / soul goods | NE I.8, Rhetoric I.5 | Strongly grounded |
| Transaction/process context + mode | voluntary/involuntary; clandestine/violent | NE V.2 | Mixes context and mechanism; split if needed |
| Bearer / relation | wrong to one person vs wrong to community | Rhetoric I.13 | "Relation" is close but bearer/scope is the stated axis |
| Norm source | written vs unwritten wrong | Rhetoric I.13 | This classifies wrongs by norm, not harms by setback; keep axis label explicit |

The hub/facet analogy is useful: each axis can produce its own top categories. The model must keep these as separate organizing bases, not force one into another because they are all "top level."

## 6. Harm-category articulation, not bare distinction

**Session wording (user):** "i want to push back a little. i see your second column as a distinction held by a category/classification - not an actual articulation of the top level classifiction itself"

**Session wording (assistant):** "That's a fair correction.
The axis/principle is: *organize by valued target set back*.
The top-level classifications are not \"external/body/soul\" by themselves. They are:
- **Setbacks to external goods** (wealth, friends, honour, political standing)
- **Setbacks to bodily goods** (health, strength, beauty, bodily capacity)
- **Setbacks to goods of the soul** (virtue, rational activity) ... 
So the classification needs to be articulated as a harm category (a kind of setback), not left as a bare distinction or a target label. The target label is only part of it."

- **Extended:** The harm frame and proposal formation rule from "can ground a grouping proposal" to "must be articulated as a harm category."
- **Accomplished:** Closed the gap where discovery found the right distinction but the proposal named only the target/distinction.
- **Enabled the model to represent:** A required composition pattern for category labels (`Setbacks to <valued target>` / `<setback form> of <valued target>` / `Harm to <bearer> through <setback to valued target>`), with `axis` recorded separately.
- **Distinctive:** The distinction is evidence/input; the category is the articulated setback form.

**Discussion.** This correction changed the output form, not just the explanation. "External goods" names a value domain; "Setbacks to external goods" names a harm category. Likewise, "voluntary/involuntary" is a distinction in transaction mode, while "Wrongful setbacks in involuntary transactions" is an articulated harm/wrongful-setback category. The rule prevents the pipeline from promoting a taxonomy of targets or legal distinctions as if it were already a taxonomy of harms.

## 7. Harm-reading bridge and composition check

**Session wording (assistant, drafted rule):** "A HarmCategory proposal is not a target label, domain label, or distinction. It is an articulated kind of harm.
- **Required form:** state the setback (or setback form) + the valued target + the bearer/scope when the source states it. …
- **Composition check (before write):** 1. Take `harm_reading.valued_target`, `harm_reading.setback_form`, `harm_reading.bearer/perspective`. 2. Draft `prefLabel` and `gloss` as a harm-category articulation. 3. Confirm the source supports the setback reading (directly, or by recorded interpretation). If the source states only a target division, keep the privation/setback bridge in `interpretation` and make the label say \"setbacks to...\" only when that bridge is justified. 4. Record `axis` separately from the category label. The axis is the principle of division; the label is the category."

- **Extended:** The Part 2 harm frame into an operational proposal-formation bridge.
- **Accomplished:** Gave the agent a mechanical way to turn source evidence (often target divisions) into harm-category proposals without inventing unsupported labels.
- **Enabled the model to represent:** `harm_reading` (`perspective`, `valued_target`, `setback_form`, `bearer_or_scope`, `text_support` = `direct` | `interpretive_bridge`, `interpretation`) and `category_form` (`harm_articulation` / `target_division_with_bridge`).
- **Distinctive:** The bridge is explicit about where the text is direct and where the setback reading is interpretive.

**Discussion.** The bridge is what makes target-side evidence usable without smuggling in categories. For Aristotle A1-A3, the texts directly state the goods division; the harm articulation is justified by the setback/privation bridge and must say so. For Rhetoric I.13/NE V, the harm/wrong/injury framing is more direct. This distinction matters for provenance: the pipeline can keep a strong category proposal while preserving the difference between "text states harm division" and "text states target division from which harm category is formed."

## Open items arising from these notes

- Extend `check-proposals.ps1` (or add a companion check) to mechanically enforce G-P0 coverage and the new proposal requirements (`harm_reading`, `axis`, harm-category articulation, contiguous passage rule) without breaking existing ledgers.
- Decide how strictly `category_form=target_division_with_bridge` is allowed: always require articulated harm-category `prefLabel`, or permit a narrowly justified bridge form with explicit interpretation.
- Add a mechanical "quote appears in cited source text" check (or evidence-hash workflow) so G-P1 goes beyond quote-record shape/boundary-name membership.
- Apply the new rules to the live run (`hovoc-v5-classical-council-20261216`): resolve the stage 02 close-out decisions (Padmasambhava source/rights, Marpa transmitted-Tilopa boundary confirmation, close stage 02 as-is vs verify unverified boundary entries before 02b), then rerun/repair stage 02 under G-P0.
- Revisit Aristotle M01 boundary under the relevance-first rule (add Rhetoric I as relevant loci source; verify/justify Politics and other boundary texts; add commentary map entry).
- Decide how cross-axis top siblings should be represented in later hierarchy/export stages (separate roots/facets vs. placed under one super-category), while preserving the axis as the principle of division.
- Clarify schema handling for scan hit rows vs. v4 raw-inventory rows (compatible shape or explicit hit record type) so coverage inventory is both resumable and schema-valid.

## Skill changes applied in this session

The v5 skill files were updated after these realizations (see session summary): [[hierarchical-harm-vocabulary-pipeline-v5/SKILL]], [[hierarchical-harm-vocabulary-pipeline-v5/modules/01-council-instantiator]], [[hierarchical-harm-vocabulary-pipeline-v5/modules/02-domain-enumerator]], [[hierarchical-harm-vocabulary-pipeline-v5/schemas/ledger-schema.json]], [[hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG]]. Compatibility sanity check: `scripts/check-proposals.ps1` on `hovoc-v5-classical-council-20261216-stage01.ledger.json` still passed (`G-P1=pass G-P2=pass`).
