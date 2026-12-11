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

**Scope read (all first-hand):** `SKILL.md`; modules 01, 02, 02b, 03, 04, 05; `schemas/ledger-schema.json`; `scripts/export-ttl.ps1`; `schemas/15-property-spec.json` and `ho-def.ttl` (searched for `nodeType`, `broader`, `narrower`); the design note on the generative council (P1–P9, D1–D19); [[Handoff - Deliberation Stage]]; [[Handoff - Mapping Edges and Catalog Conformance]]; [[Council of Experts Setup]] (the original Merge Alignment Rule, Skill 2 enumerator, Skill 3 iterator and Skill 4 merger specifications); and three ledgers: `ancient-council__2026-12-10T0940Z__sa3f1` (seed a3f1), `ancient-council__2026-12-10T0959Z__s7c2e` (seed 7c2e, the test 9(a) fork) and `hovoc-v4-ancient-council-20261208-01` (the 12-08 run). Counts were taken directly from the JSON.

**Revision 2026-12-10 (later the same day):** the first version of this note marked several claims as depending on sources I had not yet read. Those sources have now been read. Section 10 lists each claim that was confirmed, corrected or added. Two earlier statements were wrong or incomplete and are corrected below (the handoff's "silent" S27 drop, and the claim that test 9(a) had not been started).

**Revision 2026-12-11:** the spec this note read as `schemas/15-property-spec.json` was retired and replaced by `schemas/concept-property-spec.json` (count-agnostic, 33 properties); the ledger block `metadata_15` is now `concept.properties` with the old name accepted on read. Reading the section-8 findings against that change: **(e)** is resolved — `node_type` and `top_concept_justification` are now in the spec, `ledger-schema.json` and the exporter. **(b)** stands: the S27 drop is still a logged repair, not a refusal. **(d)** stands: the exporter's top-level and dissent known-key lists still predate 02b, so both 12-10 ledgers still fail coverage. Findings are left as written; only this paragraph is new.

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

- **The numeric floors are being used as targets.** 2 mechanisms per tradition is the extraction floor, and 23 items for 11 members is about 2 each. 3 turns per round is the quorum floor, and each round has exactly 3 turns. 2 rounds is the minimum valid pass, and the run has 2 rounds. *Finding.* (Module 02b labels the 3-turn and 2-dissent floors as invented. The run shows what that choice costs. The original [[Council of Experts Setup]] Skill 2 specified a **3-round** debate; V4's minimum is 2.)
- **Participation is partial, and the exact figures are now known.** In seed a3f1 the speakers were R-04, R-06, R-07, R-08, R-09, R-10 (6 of 11). In seed 7c2e they were R-01, R-02, R-03, R-08, R-09 (5 of 11). Across both seeds, 9 of 11 members spoke. **R-05 (Antonine Stoicism) and R-11 (Kagyu Mahamudra) spoke in neither.** *Finding.*
- **Debate can only add or split, never lift.** Seed a3f1: 4 `new_leaf`, 2 `split`. Seed 7c2e: 3 `new_leaf`, 2 `split`, 1 `absorb`. **Across the 12 deltas from both seeds, none points upward.** *Finding.*
- **Zero hierarchy was produced, and none was lost downstream.** Both 12-10 ledgers hold no `broader_ids` (the 7c2e ledger has no concepts yet, as it stops before 03). The 12-08 ledger holds 31 concepts, **4 with `broader_ids`** and 6 with `close_match_ids`. *Finding.* The exporter does not drop `broader` edges as such: it keeps them, derives `narrower`, and only drops dangling, self-loop or cyclic edges, each logged as a repair (verified in `export-ttl.ps1`). The S27 drop of a `related` pair is **logged in `repairs`, not silent**; what it lacks is the refusal the handoff wants. That is a real exporter issue covered by [[Handoff - Mapping Edges and Catalog Conformance]], and a separate one from this review.

**Consequence for the two symptoms.** Symptom 2 is not a survival problem. Hierarchy is never generated in the latest run. Symptom 1 (too few categories) is partly produced by the same cause: nothing rewards producing more nodes than the floors.

### 1.1 Test 9(a) is partly done: what the seed fork shows

The 7c2e ledger is the fork the Deliberation handoff calls for (same roster, same 23-item inventory, different seed; its `saturation_notes` say "fork of 20261210-01 for test 9(a)"). It has run 02b but not 03. Comparing the two 02b passes:

| Measure | a3f1 | 7c2e |
|---|---|---|
| `trajectory_hash` | `fba0569c…` | `88c31312…` |
| Opening speakers (round 1 / round 2) | R-04 / R-08 | R-01 / R-03 |
| Moves used | `epistemic_flaw`×2, `historical_textual_case`, `domain_analogy`, `edge_case_stress_test`, `taxonomic_split` | `domain_analogy`×2, `edge_case_stress_test`, `historical_textual_case`, `epistemic_flaw`, `taxonomic_split` |
| Delta types | 4 new_leaf, 2 split | 3 new_leaf, 2 split, 1 absorb |
| Delta content | confident-ignorance injury; skillful-intervention split; fear-amplification; usefulness-category injury; relational-form split; overnaming backlash | self-concealing perceptual deformation; diagnostic fixing; name-office mismatch; misclassification of cause; verdict-as-impression; habituated assent |
| Dissents | 2 (ritual shock; names and roles as protective or primary harm) | 2 (fixed measures as harm source; corrupted assent independent or downstream) |

**Reading (the mechanics partly work).** The hashes, speakers, moves and delta labels differ. Randomness therefore **does** produce content variety at the leaf level, not only variation in path. This weakens my first draft's suggestion that randomness acts on form only, and it is corrected in section 3.4. What the two passes share is the **direction**: all 12 deltas are new or split leaves, and both pairs of dissents are about *classification of a single mechanism*, not about its place under a class. The test, as the handoff framed it ("did the two runs differ at move level?"), passes. It does not test whether either run **could** have produced a structure, because neither had a way to express one.

Two caveats. First, the 7c2e run has not passed through 03, so its tree shape is unknown. Second, the fork reuses an identical inventory, so it cannot show whether the *extraction* stage varies with seed.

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

**The two loops do not feed each other.** Loop A runs wholly before 03. Loop B runs inside 03, by the same single model acting as critic, and writes no turn records (turns are appended only by 02b). A critique found in a sweep cannot return to deliberation. *Finding from the module texts and the ledger schema.* The a3f1 ledger's top-level keys (`run_id`, `domain`, `run_seed`, `deliberation_mode`, `active_stage`, `completed_stages`, `scheme`, `persona_budget`, `roster`, `raw_inventory`, `iteration_log`, `concepts`, `dissents`, `turns`, `candidate_deltas`, `projections`, `saturation_notes`, `trajectory_hash`) include no store for sweep critiques. Pass 2's `iteration_log` entry is a one-line summary only, so the P4 critique records that module 03 describes are **not persisted** in the ledger. The "uptake sweep" cannot be audited the way 02b's turns can.

### 2.2 What each gate checks

| Gate | Checks | Does **not** check |
|---|---|---|
| 01 rejection gate | Persona budgets, umbrella traditions, rivals named, centroid note | The council's *range of abstraction levels* |
| 02 | Two mechanisms per tradition minimum, raw inventory exists, no tree | The *level* of each item (leaf vs genus) |
| 02b (G-D1 to G-D8) | Uptake, no-repeat, latching, anti-centroid, quorum, dissent, replay | Whether any turn addressed *classes*, or whether any delta moved *upward* |
| 03 (P14, P4) | Every delta disposed, every critique steelmanned | Whether any concept has a parent, or a justified top-concept status |
| 04 | 15 properties populated | Tree shape |
| 05 | Declared predicates; known ledger keys; references; identity; fidelity. Shape is *reported* (warn-only) | Whether edges exist, and whether the shape is acceptable |

The only gate that ever tested hierarchical placement (`04-taxonomy-merger`: "every active concept has a clear hierarchical placement or explicit top-concept status") was removed before the skill was generated, and no stage inherited it (design note D9, P7). *Finding, via the design note.*

## 3. Rule by rule: intent, intended effect, restrictive side effect

### 3.0 What the V4 rules inherited from the Setup lineage, and what was lost

Reading [[Council of Experts Setup]] against V4 shows that three structural capabilities existed in the original specification and were not carried over. *Finding, all three verified against both texts.*

| Original (Setup, Skills 2–4) | V4 | Effect |
|---|---|---|
| **Skill 2 extracted "higher-level harm domains" as well as leaves.** Its output began with "**Upper Domains Discovered:** numbered list (`D1`–`Dn`) with 1-sentence domain boundaries", and every leaf carried a `domain_id` ("provisional home domain within this perspective"). | Module 02 produces a flat `raw_inventory` of mechanisms. No domains, no `domain_id`. `domain_of_impact` is a free-text tag on each item. | **The enumerator was originally asked for the groupings the author expects.** V4 stopped asking. |
| **The anti-bloat gate had three dimensions:** *Causal Mechanism*, ***Protected Interest / Locus of Injury*** ("what capacity, relation, status, or good is damaged") and *Normative / Remedial Logic*. A leaf had to differ on **at least one**. | The Ontological Distinction Test has two: "a distinct **causal mechanism or normative failure mode**". **Locus of injury is gone.** | Locus of injury is exactly the axis the author named (harm to individual, family or community, morality, society). It was the original licence to distinguish and to group by *who or what is harmed*. With it removed, two harms with the same mechanism but different victims fail the distinction test and are absorbed. |
| **Skill 4 (merger) minted upper classes.** "Mint a new upper class when a perspective introduces a genuinely distinct high-level classifying axis", with a `[Staging / Unclassified]` bucket for unsettled placement. Its deliverable counted Upper Classes, Placed Leaves and Staged Leaves. | Stage deleted. No stage mints, places or stages. | See D9 and P7. The deleted stage was the only one that touched placement. |

The original also gave **explicit permission for zero new leaves** ("0–2 new leaves ... is a successful saturation check") and set the saturation threshold at "<10% (or A ≤ 2)". V4 kept the 10% test and dropped nothing there; the point is that the *upward* counterpart was never specified in either lineage. Even in the original, the merge rule's hierarchy test ("true subtype within a compatible mechanism, unit of analysis, and governance/remedial posture") is strict. Section 7 returns to why this matters for the author's examples.

### 3.1 Core rules (apply to all stages; in `SKILL.md`)

| Rule | Rationale | Intended effect | Restrictive side effect (*Finding unless marked*) |
|---|---|---|---|
| **Anti-Reductionist Scope Rule** | A tradition's harms were being collapsed into its root metaphysical thesis (the 12-08 failure) | Concrete physical, relational, political and institutional harms are recovered | Defines the failure as "reducing to *abstract*". The pipeline treats ascent in level as the risk. A genuine upper class (harm to the polis, harm to the moral order) resembles the thing the rule polices. *Hypothesis:* the rule is read as discouraging classes. |
| **Anti-Symmetry Mandate** ("zero pre-prescribed categories"; branches grow "solely on the density, granularity, and historical weight of the traditions' primary texts"; jagged shape is "mandatory proof of authentic textual grounding") | Previous runs produced tidy, symmetrical, prescribed trees | Shape comes from evidence | "Solely" on primary texts excludes structure that arises from *comparison across* traditions. It also provides no way to say a class is missing. Jaggedness is treated as proof, so a flat shape cannot count as a defect. |
| **Saturation & Convergence Gate**, three stop-conditions: (1) Ontological Distinction, (2) Textual Provenance, (3) Inter-Council Saturation | Stop inflation: synonyms, scale variants, speculation | Anti-bloat; falsifiable stopping | Applies *at both* 02 and 03, and loop B. All three stops favour **not adding**. Test (1) is narrower than its Setup ancestor: it omits **locus of injury** (section 3.0). Gate 2 stops anything with no named text, which by construction stops every editorial or inferred class. Gate 3 reads "already accounted for under an existing node" as a stop, so a cross-tradition common genus would be absorbed rather than made a parent. |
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
| `domain_of_impact` ("physical, relational, political…") | Preserve scope integrity | Impact type recorded | This is the nearest thing to "who is harmed", but it is a **free-text attribute of a leaf**, not a grouping, and nothing consumes it. **The data already contain a cross-tradition grouping axis.** In the a3f1 inventory the 23 items carry 15 distinct tags: ethical 11, relational 9, psychological 7, institutional 6, political 5, spiritual 4, epistemic 4, civic 4, existential 3, social 3, subsistence 3, somatic 3, biological 2, religious 1, material 1. **14 of 23 items, spanning all 11 traditions, carry at least one of civic / political / institutional / social.** *Finding (counts).* Whether those tags amount to a "harm to the polity or society" class is an interpretation for the author; the point is that the evidence for such a class is present in the ledger and no stage reads it. |
| "No tree, no concept IDs, no parent/child links" | Split discovery from formatting | Flat inventory before structure | Correct as ordering. Its cost is that the **only place a tradition's own genus could be recorded is deliberately left without a slot**. |
| "Do not force a top-level branch per tradition" | Avoid symmetry | Branches from evidence | Reasonable. Combined with the above, no one is asked to *find* branches either. |

### 3.4 Stage 02b — Deliberate

| Rule | Rationale | Intended effect | Side effect |
|---|---|---|---|
| Seeded opening speaker; floor passing by rival graph (P15); one turn per member per round | Restore path dependence; make `clashesWith` do work | Divergent, legible trajectories | **Corrected after the seed fork (section 1.1).** The seed varies speakers, moves and, through them, the *content* of leaves: the two seeds produced different hashes and no shared delta labels. What the seed does **not** vary is the *kind* of output (always new or split leaves) or the *level* at which the council works. Randomness is therefore doing its job along the dimensions it was given, and the missing dimension is **direction** (upward), not variety. Rival-driven floor passing is adversarial by construction: it pairs each speaker with the member least likely to share a superordinate. Also, **R-05 and R-11 spoke in neither seed**, so the rival graph and seeded selection do not guarantee participation. |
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
| 05: no asserted `skos:broader` crosses catalogs; `closeMatch` within or across; `broader` + `related` refused; one home per concept (handoff rules) | Legal, auditable SKOS | A graph that is consistent | These rules are correct but **say what may be written, not what must be proposed**. They cannot cause symptom 2. |
| 05 as implemented (`export-ttl.ps1`, verified) | Deterministic, gated serialization | A conforming TTL, or no file | Five findings: **(a)** the **shape check is warn-only** (module 05, gate 7): top-concept count, depth histogram and single-child parents are *reported*, never failed, so a 21-of-21-top-concept catalog exports cleanly. **(b)** The S27 `related` drop is a **logged repair**, not a refusal; the handoff's "refuse and report" is not yet implemented. **(c)** `broader`, `narrower`, `related` and `closeMatch` are all mapped; `broader_ids` is authoritative; dangling, self-loop and cyclic edges are dropped and logged. So an existing hierarchy would survive. **(d)** The coverage gate's known-key lists predate the 02b schema: `knownTop` lacks `run_seed`, `deliberation_mode`, `trajectory_hash`, `turns`, `candidate_deltas`, `projections` and `saturation_notes`, and `knownDissent` lacks `turn_ids`, `target_claim_or_recommendation`, `non_negotiable_principle`, `failure_mode` and `conditions_under_which_it_holds`. Under the script's own rule ("an unmapped populated field fails the run"), **both 12-10 ledgers would fail the coverage gate today**. This agrees with the handoff's "Stage 05 not run", and it means the deliberation record (turns, deltas, seed, hash) is not yet exportable at all. **(e)** `ho:nodeType` (with the `editorialUpperClass` value and its P7 override note) **is declared in `ho-def.ttl`**, but the concept key list, `ledger-schema.json` and `15-property-spec.json` have no `node_type` field. A node marked as an editorial upper class could not pass the coverage gate. |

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
| 3 | **The extraction frame is mechanism-shaped** (verbs of injury), with no field for a tradition's own genus terms, and the **locus-of-injury test was dropped** from the distinction gate | *Finding* (`ledger-schema.json` inventory fields; Setup Skill 2 versus V4 module 02). |
| 4 | **Textual Provenance filters classes with no named text** | *Finding.* It filters rung 3 (section 6) but not rung 1 (attested classes), which are anchorable but are never requested. |
| 5 | **The saturation metric cannot register structural gain** | *Finding.* |
| 6 | **Floors act as targets, partial participation, minimal rounds** (6 and 5 of 11 members spoke; R-05 and R-11 never; 2 rounds against the original 3) | *Finding* (counts from both ledgers). Whether more participation would produce structure is a *hypothesis*. |
| 7 | ~~Randomness is on form, not content~~ **Revised:** randomness varies content at leaf level; the seed fork produced different hashes and different delta labels. What is not varied is the *direction* of output | *Finding* (section 1.1). Replaces the earlier hypothesis. |
| 8 | **The exporter reports shape but never gates on it**, and its coverage gate would currently reject a node typed `editorialUpperClass` | *Finding.* Downstream; it removes any pressure to fix flatness upstream. |

Explanations 1 to 5 and 8 are independent of the randomness-versus-debate balance. Retuning randomness or debate would not by itself introduce classes, because no rule can accept one.

## 6. The epistemic question: which kinds of class may exist at all

The author separated two cases and later refined the second.

- **Discover and classify.** A higher class is already described in a represented tradition. The council retrieves it.
- **Invent or infer.** No tradition states it. The council constructs it. The author's refinement: "invented" can mean *not directly inferable, but consistent with what a tradition contributes to a larger perspective, suggested but not strongly enough to count as a logical inference.*

This yields four rungs ordered by strength of warrant:

| Rung | Name | Warrant | Does the pipeline allow it? |
|---|---|---|---|
| 1 | **Attested** | A tradition names the class | *Permitted in principle by Textual Provenance*, but **no stage asks for it** and the inventory has no slot for it. Path available, not operationalized. |
| 2 | **Entailed** | The class follows from what the traditions state | *Permitted* by "an explicit, recorded inference from a cited text" (03 guardrail), but nothing prompts the inference, and `over_abstraction` is the available critique. |
| 3 | **Suggested** (abductive, constrained) | Consistent with the traditions' combined contribution and hinted at, not entailed | **Excluded by Textual Provenance** (Stop-condition 2) and by the single-child rule. The editorial-upper-class override that would admit it (P7, `ho:nodeType editorialUpperClass`) is **declared in `ho-def.ttl`** (its scope note states the single-child exemption) but is **not wired into** module 03, the ledger schema, the property spec or the exporter's known keys. |
| 4 | **Arbitrary** | No connection to the traditions | Excluded, and should remain excluded. |

**Reading.** Path 1 is a *discovery* gap (no one is asked). Path 3 is a *policy* gap (no rule says rung 3 may qualify, and one rule says it may not). Path 3 is also the path that carries the most risk: an LLM council produces plausible abstractions easily, and an unconstrained rung 3 would fill a catalog with fluent but unwarranted classes. A defensible rung 3 needs two conditions the pipeline can already represent: **consistency** (no represented tradition contradicts it) and **stated motivation** (which contributions suggest it, and why that is short of entailment). The dissent record (`dissents[]`) already exists to carry the consistency test.

**Open ledger question.** Whether a class's *rung* is recorded on the node and on the `broader` edge. The catalog could then include rung 1 and 2 as perspective claims, and rung 3 as flagged hypotheses, instead of a single yes or no.

### 6.1 A caution on the proposed fix (P7's containment test)

The design note proposes, and the original Merge Alignment Rule states, that `skos:broader` is legal only if parent and child share **a mechanism family, a unit of analysis and a remedial/governance posture**. Read against the author's examples this test is **self-defeating**:

- "Harm against individuals", "harm against family or community" and "harm against society" are distinguished **by unit of analysis** (and usually by remedial posture). A class defined by locus of injury has children that, by construction, differ in the very property the test requires them to share.
- Such classes typically group *different mechanisms* under one locus (a tyrant's terror, a corrupt ritual order and a famine all injure the polity).

So a containment test that requires a shared mechanism family and a shared unit would admit a *mechanism* genus (species of "false judgment") and **reject a locus genus** (kinds of harm to the polity). The author's observation was about the second kind. This is an *interpretation of the rule's wording*, not a measured outcome, and it matters before P7 is implemented: the containment test would need to name which axis a given class is classified by (mechanism, locus, remedy), and apply the sharing requirement only on that axis. The original rule words the condition as joint compatibility ("a compatible mechanism, unit of analysis, and governance/remedial posture"), so the two readings are both available; the rule should say which one it means.

## 7. Relation to the downstream edge rules

[[Handoff - Mapping Edges and Catalog Conformance]] settles which edges may be asserted:

- No *asserted* `skos:broader` crosses catalogs. A council spanning several traditions is one perspective and one catalog, so a class above categories from several traditions **can** live in that catalog.
- `broader` + `related` on one pair is inconsistent and must be refused and reported. `broader` + `closeMatch` is barred.
- HD30 bars every mapping grade until definitions are vetted.

Two consequences for this review:

1. The edge rules **do not obstruct** upper classes inside one perspective catalog. They are not a cause of symptom 2.
2. HD30 and the exporter's open contract mean that even if classes were generated, a `closeMatch`-style link between traditions' *editorial* classes could not yet be graded. Intra-catalog `broader` is the only route that does not depend on HD30. The exporter code confirms `broader` is mapped and kept (section 3.6), so this route is open on the output side. Note also that the current `export-ttl.ps1` has no `closeMatch` guard and no refusal logic, consistent with the handoff's statement that the rule is settled but not implemented.

## 8. Open questions and test plan (no action taken)

> **Update 2026-12-11.** The four author-owned questions below were decided on 2026-12-11 and are recorded, with their rationale, in [[Design Note - Dialog and Enumeration Mechanics (decided)]]: rung 3 admission (§1), abstraction as a second duty (§2), hierarchy ownership (§3), and participation (§4). This review still decides nothing; it describes the rules as they stood when it was written.

**Decisions the author owns:**

1. Does the catalog **admit rung 3** (suggested) classes, and under what flag? (Section 6)
2. Is "abstraction" a **defect** (Anti-Reductionist) or a **second duty** next to concreteness? The current text treats it only as a defect. The two readings lead to different rule changes.
3. Is hierarchy a duty of **02b**, a rebuilt **merger** stage (P7, option A), or **03** (P7, option B)? The design note leaves this open.
4. Should participation (not only turn count) be part of the quorum?

**Diagnostics that need no rule change** (they run on existing ledgers):

| # | Test | Answers |
|---|---|---|
| T1 | **Level audit.** Tag each of the 23 inventory items and 21 concepts as *genus-like* or *species-like*, and note any tradition term in `source_text` that is a class name. | How many attested classes (rung 1) the inventory already holds but never promoted. If many: symptom is a promotion gap. If none: it is an extraction gap. |
| T2 | **`domain_of_impact` grouping.** Group the 21 concepts by victim scope (individual, household, community, polity, moral order, cosmos). | Whether the grouping the author expects appears naturally in existing data. **Partly done:** the tag counts are in section 3.3 (14 of 23 inventory items across all 11 traditions carry civic / political / institutional / social). Grouping the *concepts*, and reading the tags as victim scope, is not done. |
| T3 | **Test 9(a)**: same roster, two seeds, compare `trajectory_hash`, move distribution, delta types, tree shape. | **02b half done** (section 1.1): hashes, speakers, moves and delta labels differ. The **tree-shape half is open**: the 7c2e ledger still needs stage 03. Running 03 on it would show whether two seeds give different shapes, and whether either gives any `broader`. |
| T4 | **Participation count.** Which members spoke, which did not, how many deltas each produced. | **Done** for both seeds (section 1.1): 6 and 5 of 11 spoke; R-05 and R-11 never. Per-member delta counts not tabulated. |
| T5 | **Single-run counterfactual.** Re-read the 21 concepts and the 6 deltas, and list what a `group_under` consequence would have been available for. | Whether the closed consequence set, not the content, is what produced zero edges. Open. |
| T6 | **Exporter dry run.** Run `export-ttl.ps1` against a copy of a 12-10 ledger into a temp directory. | Confirms the predicted coverage-gate failure (section 3.6 (d)), and shows the `shape` block for a 21-top-concept catalog. Not run; this review did not execute the script. |

**Likely outcome to expect (hypothesis, not a result):** T1 and T2 will show both rung 1 material and groupable material present in the data, which would put the fault in the rules' vocabulary rather than in the council's knowledge. The tag counts already lean this way for T2.

## 9. Summary

- The rules were built to solve **real** earlier failures: compressed personas, unaccountable randomness, same-pass synthesis, and metaphysical reductionism. Each does what it was designed to do.
- Their **combination** is a forward-only funnel whose every gate and loop answers "may we add another leaf?". Nothing asks "what do these share?", and no vocabulary item (field, move, consequence, delta, critique, metric) can carry the answer.
- Zero `broader` edges in the 2026-12-10 run is therefore a **predictable output** of the rules, not an exporter loss and not mainly a randomness-balance problem.
- The randomness/debate balance is a *secondary* issue. The seed fork shows randomness does vary leaf content; what is unvaried is direction. Debate is tuned to produce precise local disagreement, and nothing is tuned to produce shared structure. Participation (R-05 and R-11 silent in both seeds) and the 2-round minimum (the original specified 3) are worth tuning, but would not by themselves create classes.
- The V4 rules **dropped three things the Setup lineage had**: the upper-domains output of the enumerator, the locus-of-injury test in the distinction gate, and the merger's upper-class and staging mechanism. Restoring the *capability* does not require inventing new rules; it requires deciding which of these to bring back, in what form.
- P7's containment test, as written, may reject exactly the kind of class the author described (a locus genus). It needs to name the axis of classification before it is implemented.
- The question of whether the pipeline may produce **inferred or suggested** classes is a policy choice the rules currently answer "no" by default, without the choice ever being made explicit.

## 10. Verification log (claims that depended on sources read after the first version)

| First-version claim | Source read afterwards | Result |
|---|---|---|
| Inventory has no `level`, `superordinate` or `victim_scope` field | `ledger-schema.json` | **Confirmed.** Fields: `inventory_id`, `prefLabel`, `tradition`, `archetype`, `author_figure`, `source_text`, `verb_of_injury`, `harm_mechanism`, `domain_of_impact`, `extraction_notes`. |
| Original merge rule cited only through the design note | `Council of Experts Setup.md` Stage 4 and Skill 4 | **Confirmed, and extended.** The rule says what the design note says. Added: Skill 2 extracted upper domains; the original distinction gate included locus of injury; Skill 4 minted upper classes and had a staging bucket (section 3.0). |
| Hierarchy edges might be lost at export | `export-ttl.ps1`, `05-exporter.md` | **Corrected.** `broader` is mapped and kept; only dangling, self-loop and cyclic edges are dropped, each logged. The 12-10 ledgers simply have none. |
| "S27 drop is silent" (from the handoff) | `export-ttl.ps1` | **Corrected.** It is a logged repair (`kind: dropped`, reason "duplicates a broader path (SKOS S27)"), not silent; what is missing is the refusal. |
| Exporter and schema stay in step | `export-ttl.ps1` vs `ledger-schema.json` | **New finding.** The script's known-key lists predate the 02b fields; both 12-10 ledgers would fail the coverage gate (section 3.6 (d)). Predicted from reading, not executed. |
| `ho:nodeType editorialUpperClass` exists only as a proposal | `ho-def.ttl`, `15-property-spec.json`, `ledger-schema.json` | **Corrected.** Declared in `ho-def.ttl`; absent from the spec, ledger schema and exporter. |
| "Test 9(a) has not been started" (implied) | `ancient-council__…s7c2e.ledger.json` | **Corrected.** The 02b half exists (section 1.1); the 03 half does not. |
| Participation "at most 6 of 11" (arithmetic) | Both 12-10 ledgers | **Replaced by counts:** 6 and 5 of 11; R-05, R-11 silent in both. |
| "Randomness acts on form, not content" | Both ledgers | **Revised.** Content varies; direction does not. |
| 12-08 run: flat shape | `hovoc-v4-ancient-council-20261208-01.ledger.json` | **Confirmed in part.** 31 concepts, 4 with `broader_ids`, 6 with `close_match_ids`. Top-concept count was not recomputed here (the design note reports 27 of 31). |

**Still not verified:** the 12-08 TTL itself; `Decisions_Log` (the handoffs' decision references are taken from the handoffs); whether 03's sweep critiques are stored anywhere in the 12-10 ledger (the `iteration_log` holds only pass summaries); the 12-10 session notes; and the actual behaviour of `export-ttl.ps1` (predicted from its source, not run).
