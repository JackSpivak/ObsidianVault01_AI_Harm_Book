---
type: design-note
status: draft
version: v0.03.01
created: 2026-12-10
tags: [harm-ontology, design-note, review, pipeline-v4, enumeration, deliberation, hierarchy, gating]
related:
  - "[[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]]"
  - "[[Handoff - Deliberation Stage]]"
  - "[[Handoff - Mapping Edges and Catalog Conformance]]"
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md]]"
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02-domain-enumerator.md]]"
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02b-deliberator.md]]"
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/03-perspective-iterator.md]]"
---

# Design Note: Enumeration and Dialog Rules — Sequence, Rationale, Effects and Side Effects (review)

Status: **Draft review. Nothing here is decided, and no rule, module or ledger has been changed.** Items marked *Finding* are read directly from the modules or the run ledger. Items marked *Hypothesis* are inferences that a test could confirm or refute. This note records what the rules are, why they exist, what they do in combination, and what they cost.

## 0. Why this review, and what it is not

Two observations prompted it.

1. **Too few `HarmCategory` concepts are found.**
2. **No hierarchical relations are found, or they did not survive.**

The author's worry is that the pipeline has the wrong balance between **generative randomness** (along several dimensions) and **convergence/debate**. A second worry is that the enumerator never finds higher or broader classes (harm to individuals, to family and community, to morality, to society), although such groupings obviously exist in the traditions.

This is a review of the rules as written, read in the order they are executed. It is **not** a proposal to change them. Section 8 lists open questions and a test plan only.

**Scope read:** `SKILL.md`; modules 01, 02, 02b, 03, 04; the design note on the generative council (P1–P9, D1–D19); [[Handoff - Deliberation Stage]]; [[Handoff - Mapping Edges and Catalog Conformance]]; and the 2026-12-10 run ledger `ancient-council__2026-12-10T0940Z__sa3f1` (counts taken directly).
**Not read for this note:** [[Council of Experts Setup]] Stage 4 (the original merge rule, cited here only through the design note), `ledger-schema.json`, `05-exporter.md` and `export-ttl.ps1` (cited only through the handoffs), and the 2026-12-08 ledger. Claims that depend on them are marked.

## 1. Run evidence (the observed outcome)

From `ancient-council__2026-12-10T0940Z__sa3f1.ledger.json`:

| Measure | Value |
|---|---|
| Roster | 11 members |
| `raw_inventory` | 23 items (about 2.1 per member) |
| 02b `turns` | 6, in 2 rounds (3 per round) |
| 02b `candidate_deltas` | 6: 4 `new_leaf`, 2 `split`, and **0 of any other type** |
| 02b turn consequences | 4 `new_leaf`, 2 `split` |
| 02b moves used | `epistemic_flaw` 2, `historical_textual_case` 1, `domain_analogy` 1, `edge_case_stress_test` 1, `taxonomic_split` 1 |
| `concepts` after 03 | 21 |
| Concepts with `broader_ids` | **0** |
| Concepts with `narrower_ids` | **0** |
| `iteration_log` | Pass 1: 21 added (100%). Pass 2: 0 added, saturation reached at `marginal_yield_below_10pct` |

Four things are visible in these numbers:

- **The numeric floors are being used as targets.** 2 mechanisms per tradition is the extraction floor, and 23 items for 11 members is about 2 each. 3 turns per round is the quorum floor, and each round has exactly 3 turns. 2 rounds is the minimum valid pass, and the run has 2 rounds. *Finding.* (Module 02b labels the 3-turn and 2-dissent floors as invented. The run shows what that choice costs.)
- **At most 6 of 11 members can have spoken in deliberation** (6 turns, one turn per member per round cap). At least 5 council members contributed only through their stage-01 persona and stage-02 inventory. *Finding (arithmetic from the cap). Which members were silent was not checked.*
- **Debate can only add or split, never lift.** Every delta is `new_leaf` or `split`. *Finding.*
- **Zero hierarchy was produced, and none was lost downstream.** The ledger itself holds no `broader_ids`, so nothing could survive the exporter. *Finding.* (The 12-08 run did have 4 intra-tradition `broader` pairs and dropped one `related` pair under S27. That is a separate, real exporter issue, covered by [[Handoff - Mapping Edges and Catalog Conformance]].)

**Consequence for the two symptoms.** Symptom 2 is not a survival problem. Hierarchy is never generated in the latest run. Symptom 1 (too few categories) is partly produced by the same cause: nothing rewards producing more nodes than the floors.

## 2. The sequence of application

The rules are not applied as a flat list. They are applied by a **forward-only pipeline with gates and two iteration loops**. Order matters, because each stage constrains what the next can receive.

```
01 Instantiate ──gate──▶ 02 Enumerate ──gate──▶ 02b Deliberate ──gate──▶ 03 Synthesize ──gate──▶ 04 Metadata ──gate──▶ 05 Export
 (rejection gate)       (flat inventory)       (turn log, deltas,      (P14 consumption,        (15 properties,      (declared predicates,
                         no tree)                 dissents; no tree)     tree written here)        controlled batches)   refuse illegal edges)
                                                       ▲   loop A: deep mode, "until no new delta"
                                                                          ▲   loop B: sweeps, "until yield < 10%"
```

### 2.1 Loops and where they sit

| Loop | Where | Repeats until | What cannot come back through it |
|---|---|---|---|
| **A** (deliberation rounds) | 02b, `deep` mode | no new delta, with a minimum of 2 valid rounds | New *kinds* of delta. The delta vocabulary is closed. |
| **B** (uptake sweeps) | 03 Phase C and E | marginal yield `new_leaves / leaves_before` is below 10% | New structure that is not a leaf. The yield metric counts leaves only. |
| **Resume** | any stage, from a saved ledger | by the operator | — |

**The two loops do not feed each other.** Loop A runs wholly before 03. Loop B runs inside 03, by the same single model acting as critic, and writes no turn records (turns are appended only by 02b). A critique found in a sweep cannot return to deliberation. *Finding from the module texts; I did not check whether sweep critiques are stored elsewhere in the ledger.*

### 2.2 What each gate checks

| Gate | Checks | Does **not** check |
|---|---|---|
| 01 rejection gate | Persona budgets, umbrella traditions, rivals named, centroid note | The council's *range of abstraction levels* |
| 02 | Two mechanisms per tradition minimum, raw inventory exists, no tree | The *level* of each item (leaf vs genus) |
| 02b (G-D1 to G-D8) | Uptake, no-repeat, latching, anti-centroid, quorum, dissent, replay | Whether any turn addressed *classes*, or whether any delta moved *upward* |
| 03 (P14, P4) | Every delta disposed, every critique steelmanned | Whether any concept has a parent, or a justified top-concept status |
| 04 | 15 properties populated | Tree shape |
| 05 | Declared predicates; legal edges; one home | Whether edges exist |

The only gate that ever tested hierarchical placement (`04-taxonomy-merger`: "every active concept has a clear hierarchical placement or explicit top-concept status") was removed before the skill was generated, and no stage inherited it (design note D9, P7). *Finding, via the design note.*

## 3. Rule by rule: intent, intended effect, restrictive side effect

### 3.1 Core rules (apply to all stages; in `SKILL.md`)

| Rule | Rationale | Intended effect | Restrictive side effect (*Finding unless marked*) |
|---|---|---|---|
| **Anti-Reductionist Scope Rule** | A tradition's harms were being collapsed into its root metaphysical thesis (the 12-08 failure) | Concrete physical, relational, political and institutional harms are recovered | Defines the failure as "reducing to *abstract*". The pipeline treats ascent in level as the risk. A genuine upper class (harm to the polis, harm to the moral order) resembles the thing the rule polices. *Hypothesis:* the rule is read as discouraging classes. |
| **Anti-Symmetry Mandate** ("zero pre-prescribed categories"; branches grow "solely on the density, granularity, and historical weight of the traditions' primary texts"; jagged shape is "mandatory proof of authentic textual grounding") | Previous runs produced tidy, symmetrical, prescribed trees | Shape comes from evidence | "Solely" on primary texts excludes structure that arises from *comparison across* traditions. It also provides no way to say a class is missing. Jaggedness is treated as proof, so a flat shape cannot count as a defect. |
| **Saturation & Convergence Gate**, three stop-conditions: (1) Ontological Distinction, (2) Textual Provenance, (3) Inter-Council Saturation | Stop inflation: synonyms, scale variants, speculation | Anti-bloat; falsifiable stopping | Applies *at both* 02 and 03, and loop B. All three stops favour **not adding**. Gate 2 stops anything with no named text, which by construction stops every editorial or inferred class. Gate 3 reads "already accounted for under an existing node" as a stop, so a cross-tradition common genus would be absorbed rather than made a parent. |
| **Textual Provenance** ("no new node without a textual anchor or an explicit, recorded inference from a cited text" — 03 Guardrails) | Prevent ungrounded invention | Every node is traceable | Admits rung 1 (attested) and rung 2 (entailed) claims. **No rung covers "consistent with and suggested by, but not entailed".** See section 6. |

### 3.2 Stage 01 — Instantiate

| Rule | Rationale | Intended effect | Side effect |
|---|---|---|---|
| Persona budgets, umbrella-tradition ban, rival named, centroid note (D17/D18) | A one-line persona is a broken instrument; the 12-08 roster was compressed | Distinct, high-fidelity, non-centroid personas | **Granular traditions are mandatory and umbrellas are forbidden.** Good for fidelity. But a tradition's *own* higher classes (adikia, iniuria, kleśa, wǔ lún) are rarely a persona's strongest differentiator, so the personas are optimised for what separates them from rivals, not for what lets a class form. *Hypothesis.* |
| `run_seed`, `deliberation_mode` set once | Reproducibility with divergence | Path variation is logged | The seed exists but no *content* dimension depends on it (see 3.4). |
| Edge-case stress test on the most opposed archetypes | Distinctness is demonstrated, not claimed | The roster really disagrees | Tests disagreement on *a hard case*, not agreement on a *shared superordinate*. The council is selected to differ. |

### 3.3 Stage 02 — Enumerate (inventory only)

| Rule | Rationale | Intended effect | Side effect |
|---|---|---|---|
| Extract "every distinct **verb of injury, pathological mechanism, or mode of suffering**" | Source-grounded mechanisms rather than abstractions | A granular, non-reduced inventory | **The extraction frame is mechanism-shaped.** A class is not a verb of injury. A tradition's explicit genus term is neither requested nor given a field. *Finding:* the inventory schema (`inventory_id`, `prefLabel`, `tradition`, `archetype`, `author_figure`, `source_text`, `verb_of_injury`/`harm_mechanism`, `domain_of_impact`, `extraction_notes`) has **no `level`, no `superordinate_in_source`, no `victim_scope` field**. |
| "At least two mechanisms" per major corpus | Prevent one-node compression of a tradition | A minimum yield | Operates as a typical yield. The run's 23 items for 11 members is the floor. There is no rule asking for *more* when a corpus supports more. |
| `domain_of_impact` ("physical, relational, political…") | Preserve scope integrity | Impact type recorded | This is the nearest thing to "who is harmed" (individual, family, polity, moral order), but it is a **free-text attribute of a leaf**, not a grouping. It is the natural seed of the classes the author expects, and nothing consumes it. *Hypothesis.* |
| "No tree, no concept IDs, no parent/child links" | Split discovery from formatting | Flat inventory before structure | Correct as ordering. Its cost is that the **only place a tradition's own genus could be recorded is deliberately left without a slot**. |
| "Do not force a top-level branch per tradition" | Avoid symmetry | Branches from evidence | Reasonable. Combined with the above, no one is asked to *find* branches either. |

### 3.4 Stage 02b — Deliberate

| Rule | Rationale | Intended effect | Side effect |
|---|---|---|---|
| Seeded opening speaker; floor passing by rival graph (P15); one turn per member per round | Restore path dependence; make `clashesWith` do work | Divergent, legible trajectories | **Randomness is applied to trajectory form** (who speaks, which move, tie-breaks), not to content dimensions such as abstraction level, which inventory items are put in play, which tradition's frame is used, or the question's granularity. Rival-driven floor passing is *adversarial by construction*: it pairs each speaker with the member least likely to share a superordinate. |
| Move menu: `epistemic_flaw`, `historical_textual_case`, `domain_analogy`, `edge_case_stress_test`, `taxonomic_split`; no immediate repeat | Prevent a single rhetorical habit | Varied reasoning | The only structural move is `taxonomic_split` — **downward**. There is no `taxonomic_merge`, `genus_search`, or `group_under` move. A menu has a direction. |
| Uptake: target turn, steelman, latched peripheral premise, anti-centroid entry | Conditioned response; steelmanning before disagreeing | Disagreement is costly and informed | Strong against shallow agreement. Latching on a *peripheral* premise points the dialogue at **edges and details**. The rules reward finding what a claim leaves out, not what it shares with others. |
| Consequence closed set: `new_leaf`, `split`, `absorb`, `no_change`, `dissent`; "no fifth outcome" | Prevent "interesting discussion" with no effect | Every turn changes something | **No outcome can express "these two are species of one genus."** The closed set decides what deliberation can produce. A debate that sees a common genus has to record it as `absorb` (collapse), `no_change` (lost) or `dissent` (conflict). *Finding.* |
| Delta types mirror the consequences (`new_leaf`, `split`, `absorb`, `reject`, `no_change`) | Traceability | Deltas are joinable to turns | Same closed set carried forward. 4 of 6 deltas in the run are `new_leaf`, 2 are `split`. |
| Quorum: ≥3 turns per round, ≥2 valid rounds, ≥2 dissents (all invented thresholds) | Make debate non-ceremonial | A minimum of real exchange | Minimums behave as targets (section 1). With 11 members and a one-turn-per-round cap, 3 turns give a quarter of the roster per round. **Participation is not part of any gate.** |
| `deep` mode "may iterate until no new delta" | Let debate run on | Convergence when exhausted | The stop test is *no new delta of the existing types*. When the vocabulary has no upward move, "no new delta" is reached early. This is saturation **relative to the rules**, not to the domain. |
| No writes to `concepts` | Prevent premature synthesis | Dialogue stays separate from structure | Correct for discipline. It removes the only stage where a class *could* be proposed from being the stage that proposes classes, and 03 only consumes what 02b produces. |

### 3.5 Stage 03 — Synthesize

| Rule | Rationale | Intended effect | Side effect |
|---|---|---|---|
| **P14**: every delta disposed (`adopted`, `rejected` + reason, `merged_into`); "deferred" forbidden | Make 02b non-theatrical | Dialogue reaches the tree | Binding, and working (6 of 6 adopted). It also means the tree can contain only what 02b produced plus inventory grouping. |
| Phase B: group inventory into nodes; `broader_ids`/`narrower_ids` "asymmetrical; **may be empty**" | Do not force structure | Shape from evidence | **No placement gate and no top-concept justification.** Empty is always compliant, so flat is the default. This is the exact absence P7 names. |
| Saturation gates before adding a child: no synonyms, scale variants, speculation, "cross-tradition duplicates" | Anti-bloat | Clean nodes | Scale variants are what a genus-species chain looks like to an anti-bloat gate (individual → family → polity differ by *scale*). *Hypothesis:* a legitimate hierarchy is filtered as a scale variant. |
| "**No single-child compression** … if a node remains single-child, justify by Textual Provenance Gate" | Do not collapse two distinct mechanisms for neatness | Keep distinct mechanisms | Applies to a *parent* with one child just as to a leaf pair. An editorial upper class has no text, so it fails the exemption by construction. The design note proposes overriding this for `editorialUpperClass` nodes (P7), but **the override is not in module 03**. *Finding.* |
| Phase C sweeps with critique types `omission` \| `misclassification` \| **`over_abstraction`** \| `scope_collapse` \| `duplicate` | P4 uptake applied to nodes | Critiques are argued, not asserted | **The taxonomy of faults has `over_abstraction` and no `under_abstraction` or `missing_genus`.** Every critique type pushes toward more concreteness, or toward fewer nodes. *Finding.* |
| Phase E saturation: `new_distinct_leaves / total_leaves_before` < 10% | Falsifiable stopping | Stop when yield is exhausted | Counts leaves only. A parent is not a leaf. A sweep that found three genus classes and no new leaves would score **0%** and finish. In the run, pass 2 scored 0% and concluded. |
| Dissents consumed as "candidate splits" | D8 ownership | Dissent is not dropped | Dissents are routed to *splits*, again the downward direction. |

### 3.6 Stages 04 and 05 — Metadata and export

| Rule | Rationale | Intended effect | Side effect |
|---|---|---|---|
| 04: 15 properties per concept; batches of 4 | Quality; avoid truncation | Complete records | Runs **after** synthesis. P7 argues placement must come before the 15-property pass, because 15 properties per node make structure the most expensive output. With no placement stage, nodes are populated before any upper class could be created. Adding a class later costs a new record. |
| 04 `status` enum still lists `merged_metadata_pending` | Legacy | — | Nothing sets it (D11). A trace of the deleted merger. |
| 05: no asserted `skos:broader` crosses catalogs; `closeMatch` within or across; `broader` + `related` refused; one home per concept | Legal, auditable SKOS | A graph that is consistent | These rules are correct but **say what may be written, not what must be proposed**. They cannot cause symptom 2. The exception is the known S27 silent drop in the exporter, which can lose an existing pair. |

## 4. The combined effect (what the sequence does that no single rule does)

1. **A one-way funnel that cannot recover abstraction.** Structural information is lost at each handoff, in this order:
   - 02 has no field for a tradition's own genus or for the level of an item.
   - 02b has no move, consequence or delta type that points upward.
   - 03 has no placement gate and counts only leaves.
   - 04 populates 15 properties on whatever 03 produced.
   - 05 exports what exists.

   By the time a reader would expect a class, there is nowhere upstream it could have been recorded. The absence is **structural, not accidental**.

2. **Iteration reinforces rather than corrects.** Both loops re-apply the same restrictive criteria (distinction, provenance, saturation). They reach "saturation" quickly because every test asks whether *another leaf* can be justified. Reaching the stopping condition is read as evidence of completeness.

3. **Gates are all ratchets in one direction.** Provenance, anti-bloat and anti-reductionism each have a clear *stop* function. Only the Anti-Symmetry rule invites growth, and it is conditioned on "density of primary texts". Nothing is a *start* function for abstraction.

4. **Coverage was separated from generativity, and generativity was applied to form.** P6 requires *both* coverage and trajectory gates. The trajectory gates make dialogue legible but do not require *productive variety of output*. A run can pass every gate and produce a flat list of 21.

5. **Randomness and debate are in tension by design.** Randomness diversifies path. Steelman, latching and rival-driven floor passing push toward *precise local disagreement*. Convergence appears only as `absorb`. The pipeline has **no stage whose job is to converge on structure** (to say "these ten leaves share a genus"). The author's concern about "the right balance" is borne out: the generative side exists, the debate side exists, and the missing piece is a **consolidation phase that is not subtractive**.

6. **The sequence puts adversarial pressure before any shared structure exists.** 02b floor passing selects rivals. The common ground between rivals is never asked for. Classes such as "harm against society" typically arise where traditions *agree* about the type of victim or the type of wrong while differing about mechanism.

## 5. Why higher classes did not appear: ranked explanations

| # | Explanation | Basis |
|---|---|---|
| 1 | **No stage, move, delta type or gate asks for a class** (the merger was deleted and P7 is unimplemented) | *Finding.* Strongest and sufficient on its own. |
| 2 | **The vocabulary of faults penalises abstraction** (`over_abstraction`, Anti-Reductionist rule, scale-variant gate, single-child rule) | *Finding* for the vocabulary. *Hypothesis* for its effect on behaviour. |
| 3 | **The extraction frame is mechanism-shaped** (verbs of injury), with no field for a tradition's own genus terms | *Finding.* |
| 4 | **Textual Provenance filters classes with no named text** | *Finding.* It filters rung 3 (section 6) but not rung 1 (attested classes), which are anchorable but are never requested. |
| 5 | **The saturation metric cannot register structural gain** | *Finding.* |
| 6 | **Floors act as targets, low participation, minimal rounds** | *Finding* (counts). The behavioural reading is a *hypothesis* until test 9(a) runs. |
| 7 | **Randomness is on form, not content** | *Finding* for the rules. Effect untested. |

Explanations 1 to 5 are independent of the randomness-versus-debate balance. Retuning randomness or debate would not by itself introduce classes, because no rule can accept one.

## 6. The epistemic question: which kinds of class may exist at all

The author separated two cases and later refined the second.

- **Discover and classify.** A higher class is already described in a represented tradition. The council retrieves it.
- **Invent or infer.** No tradition states it. The council constructs it. The author's refinement: "invented" can mean *not directly inferable, but consistent with what a tradition contributes to a larger perspective, suggested but not strongly enough to count as a logical inference.*

This yields four rungs ordered by strength of warrant:

| Rung | Name | Warrant | Does the pipeline allow it? |
|---|---|---|---|
| 1 | **Attested** | A tradition names the class | *Permitted in principle by Textual Provenance*, but **no stage asks for it** and the inventory has no slot for it. Path available, not operationalized. |
| 2 | **Entailed** | The class follows from what the traditions state | *Permitted* by "an explicit, recorded inference from a cited text" (03 guardrail), but nothing prompts the inference, and `over_abstraction` is the available critique. |
| 3 | **Suggested** (abductive, constrained) | Consistent with the traditions' combined contribution and hinted at, not entailed | **Excluded by Textual Provenance** (Stop-condition 2) and by the single-child rule. The editorial-upper-class override that would admit it (P7, `ho:nodeType editorialUpperClass`) exists only as a proposal. |
| 4 | **Arbitrary** | No connection to the traditions | Excluded, and should remain excluded. |

**Reading.** Path 1 is a *discovery* gap (no one is asked). Path 3 is a *policy* gap (no rule says rung 3 may qualify, and one rule says it may not). Path 3 is also the path that carries the most risk: an LLM council produces plausible abstractions easily, and an unconstrained rung 3 would fill a catalog with fluent but unwarranted classes. A defensible rung 3 needs two conditions the pipeline can already represent: **consistency** (no represented tradition contradicts it) and **stated motivation** (which contributions suggest it, and why that is short of entailment). The dissent record (`dissents[]`) already exists to carry the consistency test.

**Open ledger question.** Whether a class's *rung* is recorded on the node and on the `broader` edge. The catalog could then include rung 1 and 2 as perspective claims, and rung 3 as flagged hypotheses, instead of a single yes or no.

## 7. Relation to the downstream edge rules

[[Handoff - Mapping Edges and Catalog Conformance]] settles which edges may be asserted:

- No *asserted* `skos:broader` crosses catalogs. A council spanning several traditions is one perspective and one catalog, so a class above categories from several traditions **can** live in that catalog.
- `broader` + `related` on one pair is inconsistent and must be refused and reported. `broader` + `closeMatch` is barred.
- HD30 bars every mapping grade until definitions are vetted.

Two consequences for this review:

1. The edge rules **do not obstruct** upper classes inside one perspective catalog. They are not a cause of symptom 2.
2. HD30 and the exporter's open contract mean that even if classes were generated, a `closeMatch`-style link between traditions' *editorial* classes could not yet be graded. Intra-catalog `broader` is the only route that does not depend on HD30. *This reading is from the handoff and not from the exporter code.*

## 8. Open questions and test plan (no action taken)

**Decisions the author owns:**

1. Does the catalog **admit rung 3** (suggested) classes, and under what flag? (Section 6)
2. Is "abstraction" a **defect** (Anti-Reductionist) or a **second duty** next to concreteness? The current text treats it only as a defect. The two readings lead to different rule changes.
3. Is hierarchy a duty of **02b**, a rebuilt **merger** stage (P7, option A), or **03** (P7, option B)? The design note leaves this open.
4. Should participation (not only turn count) be part of the quorum?

**Diagnostics that need no rule change** (they run on existing ledgers):

| # | Test | Answers |
|---|---|---|
| T1 | **Level audit.** Tag each of the 23 inventory items and 21 concepts as *genus-like* or *species-like*, and note any tradition term in `source_text` that is a class name. | How many attested classes (rung 1) the inventory already holds but never promoted. If many: symptom is a promotion gap. If none: it is an extraction gap. |
| T2 | **`domain_of_impact` grouping.** Group the 21 concepts by victim scope (individual, household, community, polity, moral order, cosmos). | Whether the grouping the author expects appears naturally in existing data. |
| T3 | **Test 9(a)** (already planned): same roster, two seeds, compare `trajectory_hash`, move distribution, delta types, tree shape. | Whether randomness produces *content* variety or only path variety. |
| T4 | **Participation count.** Which members spoke, which did not, how many deltas each produced. | Whether the quorum floor leaves most of the council silent. |
| T5 | **Single-run counterfactual.** Re-read the 21 concepts and the 6 deltas, and list what a `group_under` consequence would have been available for. | Whether the closed consequence set, not the content, is what produced zero edges. |

**Likely outcome to expect (hypothesis, not a result):** T1 and T2 will show both rung 1 material and groupable material present in the data, which would put the fault in the rules' vocabulary rather than in the council's knowledge.

## 9. Summary

- The rules were built to solve **real** earlier failures: compressed personas, unaccountable randomness, same-pass synthesis, and metaphysical reductionism. Each does what it was designed to do.
- Their **combination** is a forward-only funnel whose every gate and loop answers "may we add another leaf?". Nothing asks "what do these share?", and no vocabulary item (field, move, consequence, delta, critique, metric) can carry the answer.
- Zero `broader` edges in the 2026-12-10 run is therefore a **predictable output** of the rules, not an exporter loss and not mainly a randomness-balance problem.
- The randomness/debate balance is a *secondary* issue: both are tuned to produce precise local disagreement, and neither is tuned to produce shared structure. It should be judged after T3 and T4, because current numbers sit on the floors.
- The question of whether the pipeline may produce **inferred or suggested** classes is a policy choice the rules currently answer "no" by default, without the choice ever being made explicit.
