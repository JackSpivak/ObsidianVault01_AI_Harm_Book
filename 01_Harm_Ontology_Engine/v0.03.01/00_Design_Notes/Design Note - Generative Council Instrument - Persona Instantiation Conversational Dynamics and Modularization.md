---
type: design-note
status: draft
version: v0.03.01
created: 2026-12-09
tags: [harm-ontology, design-note, council, generative-instrument, persona, deliberation, modularization, pipeline-v4]
related:
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md]]"
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/01-council-instantiator.md]]"
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02-domain-enumerator.md]]"
  - "[[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/03-perspective-iterator.md]]"
  - "[[Council of Experts Setup.md]]"
  - "[[council_of_experts_revised_design_chat.md]]"
  - "[[council-of-experts first comprehensive run.md]]"
  - "[[copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261208-01.ledger.json]]"
---

# Design Note: Generative Council Instrument â€” Persona, Instantiation, Conversational Dynamics, and Modularization (v0.03.01)

Status: **Draft.** This note records design discoveries and proposed fixes. Nothing here is a settled decision unless logged in [[00_Admin_and_Decisions/Decisions_Log.md]]. Items marked *Proposal* are candidates; items marked *Open* are unresolved.

Scope: persona creation, council instantiation, conversational dynamics, hierarchy development in the generated vocabulary, and the frame that holds them together â€” **designing and creating a demonstrably generative instrument** â€” including what changed when that instrument was modularized into the V4 pipeline.

## 1. High-level critique of the original design

### 1.1 What the original design got right

The original council design (captured in [[Council of Experts Setup.md]] and developed in [[council_of_experts_revised_design_chat.md]]) treated a council as a **generative fiction / analytical instrument** whose value comes from structured friction and path-dependent exploration, not from consensus or from treating the output as objective truth. It had an explicit theory of novelty: small differences in opening framing and uptake compound across turns, so identical inputs can produce materially different, traceable outputs. It also got the persona problem partly right: personas were anchored to historical figures, granular traditions, textual lineages, and functional archetypes, and the debate protocol was designed to break the model's highest-probability "centroid" responses.

The V4 modularization (commit `36a33e4`, 2026-12-08, 9 files, 686 insertions; no earlier version of those V4 files exists in git history) also got real things right: it moved state into a resumable ledger, turned soft aspirations into stage gates, separated discovery from formatting, made saturation falsifiable, isolated metadata population, and made persona an object carrying `hovoc:tradition` and `hovoc:archetype`.

### 1.2 Core shortcoming

The design split into two lineages and only one was promoted into the skill.

- The **structural-rules lineage** (anti-symmetry mandate, saturation gates, anti-reduction / scope integrity, raw-inventory-before-tree) was promoted into [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md]] and its modules.
- The **persona-quality and generative-dynamics lineage** (rich persona budgets, anti-caricature constraints, granular tradition rules, anti-centroid rule, stochastic entry vectors, analytical move menu, peripheral-thread latching, steelman-before-strike, no-premature-synthesis, conditional convergence, minority dissents, traceable move tags) remained in [[Council of Experts Setup.md]], [[council_of_experts_revised_design_chat.md]], and [[council-of-experts first comprehensive run.md]]. It was not wired into module 01 or into any stage.

The result is a **coverage instrument**: it can enumerate, gate, and record. But it is no longer a demonstrably **generative instrument**: it cannot reliably produce or explain divergent, uptake-driven novelty across runs with the same members and question. The modularization converted a trajectory-producing dialogue into a parallel roster scan with a ledger-shaped output.

A third loss sits outside both lineages. The pipeline's own five-stage architecture included `04-taxonomy-merger`, the only stage whose gate required every concept to have a hierarchical placement or an explicit top-concept status. It was removed before the skill was generated, and no stage inherited its function (see P7).

### 1.3 Evidence of the drift

- [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/01-council-instantiator.md]] is a near-verbatim transcription of the "Module 01" text pasted into the 2026-12-08 build chat (`agent__generate_a_skill.md_file_from_the_markdown_entered_below._name@20261208_132239`). The only substantive additions in V4 are "without role duplication, persona drift, or high-altitude reductionism" and the "Scope Integrity Check (Anti-Reductionist)" calibration bullet. The restrictive/qualifying persona language from Setup.md is absent.
- A consolidated `council-of-experts` skill (created 2026-12-08 in `36a33e4`, deleted 2026-12-09 under D13) carried the same thin persona contract as the v3 pipeline module â€” its persona block was character-identical to module 01's header plus five dimensions. The Setup.md prompt is materially richer but lives outside the skill chain.
- The actual V4 run [[copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261208-01.ledger.json]] shows the compression: 11 members with one-line dimensions; Socrates (R-04) has a single-sentence `rules_of_engagement` and blind spots that name no rival; traditions read as umbrellas (`Stoic Discipline`, `Daoist Cosmology`, `Kagyu Lineage`) of the kind Setup.md explicitly forbade.
- The ledger schema contains a top-level `dissents` array, but **no module assigns it**. `schemas/sample-ledger.json` keeps it empty, and the 2026-12-08 run filled five dissents (D-01 to D-05) ad hoc while executing, which shows the field is usable but the contract is unenforced.
- The hierarchy is almost entirely flat: the run has 31 concepts, **27 of them top concepts**, with only 4 `skos:broader` links, all intra-tradition. The SKOS export header states this is deliberate ("27 of 31 concepts sit at the top level"). No stage in V4 requires a concept to be placed under a parent or to justify top-concept status.

### 1.4 High-level proposals (co-created)

| # | Proposal | Shortcoming addressed |
|---|---|---|
| P1 | **Persona Specification Fidelity Contract** â€” *implemented 2026-12-09* | Persona instantiator lost restrictive/qualifying language; thin dimensions pass the gate. |
| P2 | **Anti-Centroid / Distinctive-Entry Discipline** | Personas and turns collapse to canonical tropes; "distinct mechanism" is enforced but "distinct entry" is not. |
| P3 | **Stochastic Turn Mechanics with Legible Trajectory** | Randomized entry, floor passing, move menu, and peripheral latching were removed; runs cannot diverge traceably. |
| P4 | **Uptake as a Structural Requirement** | Cross-examination became parallel reporting; no steelman, no named target, no forced response to a prior claim. |
| P5 | **Stage Separation: Discovery, Deliberation, Synthesis** | "No premature synthesis" was reduced to inventory-before-tree; deliberation was compressed into the same pass as hierarchy construction. |
| P6 | **Generativity Evaluation and Ledger Provenance** | Saturation measures count, not uptake; dissents are unowned; reproducibility and non-determinism were resolved by deleting divergence. |
| P7 | **Hierarchy Development and `skos:broader` Discipline** | The taxonomy-merger stage was deleted and no stage inherited its placement gate; `skos:broader` has no containment test, so the vocabulary flattens to many top concepts and few leaves. |
| P8 | **Namespace Assignment and a Defined Export Stage** | All 29 predicates sat in `hovoc:` while `https://w3id.org/hovoc/def#` resolved to nothing, and no stage owned serialization, so the TTL was written by hand and ledger fields without a mapping disappeared. |
| P9 | **Metadata Fidelity** (draft) | Five narrative properties from the original 15 were replaced in the 12-08 proseâ†’JSON conversion; scope awaits the answer on whether categories classify harms, respond to them, or both. |

## 2. Starting point â€” verbatim initial procedure we needed to improve

The verbatim starting point below is [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/01-council-instantiator.md]] as created in commit `36a33e4` (2026-12-08). This is the module the user identified as dramatically oversimplified. It is also effectively the same as the v3 module (`copilot/skills/hierarchical-harm-vocabulary-pipeline/modules/01-council-instantiator.md`) except for the V4 additions marked by `*` in the notes after the block.

```markdown
# Module 01: Council Instantiator (V4)

## Objective
Build and calibrate a domain-specific council of experts whose perspectives generate genuine analytical tension without role duplication, persona drift, or high-altitude reductionism.

## Required Persona Structure
Every council member must include a three-part header and five dimensions:

### Header
- **Historical Figure:** Specific thinker, jurist, or domain theorist.
- **Tradition (`hovoc:tradition`):** Formal school, disciplinary lineage, and canonical corpus.
- **Archetype (`hovoc:archetype`):** Functional cognitive role on the council (do not collapse Tradition and Archetype into one label).

### Five Dimensions
1. **Core Perspective & Worldview:** Foundational ontological, epistemological, and normative commitments of the tradition.
2. **Mental Models & Frameworks:** Diagnostic distinctions, tests, and analytical lenses driven by the archetype.
3. **Communication Style & Voice:** Tone, cadence, and primary-source vocabulary tied to the figure's writings.
4. **Rules of Engagement:** Non-negotiable analytical checks, evidentiary standards, and anti-drift guardrails.
5. **Blind Spots & Council Friction:** Structural blind spots of the persona and specific rival traditions/archetypes on the roster that create theoretical friction.

## V4 Calibration Checklist
Before locking the roster:
- **Source Grounding:** Anchor each member in real texts, doctrines, or legal/disciplinary frameworks.
- **Schema Completeness:** Ensure all 5 dimensions are present for every member.
- **Distinctness Audit:** Verify that no two members share the same `(Tradition, Archetype)` pair or overlapping blind spots.
- **Edge-Case Stress Test:** Check how opposing archetypes read a hard boundary case in the target domain.
- **Scope Integrity Check (Anti-Reductionist):** Confirm each member's Rules of Engagement explicitly forbid collapsing concrete physical, relational, political, or institutional harms into a root metaphysical thesis alone. The member must be capable of reporting harms at the full scope documented by their primary texts.

## Ledger Output
Write all calibrated personas into `ledger.roster`, record `01-council-instantiator` in `ledger.completed_stages`, and set `ledger.active_stage` to `"02-domain-enumerator"`.
```

V4 delta from the v3 module 01: added "or high-altitude reductionism" to Objective; added the Scope Integrity Check bullet; retitled "Calibration Checklist" to "V4 Calibration Checklist". Everything else is unchanged. Neither version contains the Setup.md persona budgets, anti-caricature ban, granular-tradition naming constraints, forbidden-recommendation rule, name-the-rival requirement, debate mechanics, or output dissent contract.

For contrast, the richer persona contract that existed in the same project but was not promoted into the module is in [[Council of Experts Setup.md]] Stage 1 (lines ~238â€“256): it requires "Do NOT summarize them in short blurbs or pop-philosophy caricatures"; 75â€“140 words for Core Perspective; 3â€“4 substantive bullets for Mental Models and Rules of Engagement; a dense paragraph plus a 1-sentence pushback example for Communication Style; a dense paragraph for Blind Spots; Tradition constrained to 1â€“3 words naming a specific school/sect/lineage with broad umbrellas "strictly forbidden" (examples given); Rules that specify what solutions are "strictly forbidden from recommending based on their Tradition"; and Blind Spots that name which other archetype on this council they clash with and why.

## 3. Detailed design considerations and decisions

### P1. Persona Specification Fidelity Contract

#### a. Summary problem statement

The instantiator specifies five persona dimensions but supplies almost no qualifying, restrictive, or measurable language for what counts as an acceptable persona. "Core Perspective & Worldview" can be satisfied by a sentence; "Rules of Engagement" can be satisfied by generic evidentiary advice; "Tradition" can be satisfied by a civilization-scale umbrella; "Blind Spots & Council Friction" can be satisfied without naming a rival. The only hard additions in V4 were anti-reductionism and scope integrity.

This is a problem because the persona is the instrument's control surface. If the control surface is underspecified, the model defaults to centroid summaries: famous-name caricatures, broad tradition labels, and rules that do not constrain behavior. Downstream modules then inherit weak personas as if they were calibrated. The harm is visible in the V4 run (`hovoc-v4-ancient-council-20261208-01.ledger.json`): one-line dimensions, unnamed rivals, and umbrella traditions (`Stoic Discipline`, `Daoist Cosmology`, `Kagyu Lineage`) that erase the very distinctions the council was supposed to stage. A schema-completeness gate that checks presence but not quality makes the failure invisible.

#### b. Summary proposed fix or fixes statement

Replace the thin dimension list with a **Persona Specification Fidelity Contract** that restores and makes enforceable the Setup.md qualifiers. Each persona must meet measurable budgets (e.g., Core Perspective 75â€“140 words; Mental Models 3â€“4 substantive bullets; Communication Style one dense paragraph plus one in-character pushback sentence; Rules of Engagement 3â€“4 substantive bullets; Blind Spots one dense paragraph). The contract bans caricature/summary personas; constrains `hovoc:tradition` to a 1â€“3 word school/sect/lineage label and forbids broad umbrellas, with explicit examples; requires Rules to include at least one "strictly forbidden from recommending based on their Tradition" constraint; and requires Blind Spots to name at least one specific roster rival and the reason for clash.

The stage gate becomes a rejection gate, not a checklist: fail if any dimension is under budget, any tradition is an umbrella, any Rules block lacks a tradition-grounded prohibition, or any Blind Spots block fails to name a roster rival.

**Implemented 2026-12-09** in [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/01-council-instantiator.md]]: budgets table, umbrella denylist, centroid note, `rival_ids`, rejection gate, and `ledger.persona_budget`. Two limits are recorded there rather than hidden: the per-bullet 15-word floor and the 90â€“160 / 80â€“150 word ranges for Communication Style and Blind Spots are **added by the implementation**, because Setup.md says "substantive" and "dense" and neither word is testable; only 75â€“140 words and the 3â€“4 bullet counts are verbatim from the source.

#### c. Rationale for the fix

This is the right fix because the observed failure was not missing structure but missing constraint. The five-dimension schema already existed; the model satisfied it literally. The fix therefore adds constraint at the same locus (module 01) rather than adding a new stage. Alternatives considered: (1) keep the thin schema and rely on a better model â€” rejected because the failure is prompt-contractual and already reproduced; (2) add a post-hoc "persona enrichment" pass â€” rejected because downstream stages would run on weak personas before enrichment; (3) enforce only by word count â€” rejected because length without semantic constraints rewards padded centroid text. The combined budget + semantic-prohibition contract is expected to work because it converts "present" into "testable," and the Setup.md lineage shows the richer contract was already authored and intelligible. 

*Open:* exact budget numbers may need tuning per model/context window; the umbrella ban should be maintained as an explicit denylist/examples list in the module.

### P2. Anti-Centroid / Distinctive-Entry Discipline

#### a. Summary problem statement

The original design identified a specific generative failure: LLM personas default to the highest-probability rhetorical opening for a tradition (the "centroid"). Aristotle asks about telos; Han Feizi opens with punishment; Socrates opens with ignorance and care of soul. When every run starts from centroids, runs converge even when the roster is diverse. V4 removed the anti-centroid rule from persona construction and from turn-taking. It kept "distinct causal mechanism / not synonym," but that rule governs node identity, not reasoning entry.

This matters because a generative instrument needs variation in *how* a perspective enters a problem, not only variation in labels. Without an anti-centroid rule, the council can produce a taxonomy whose nodes look different but whose reasoning path is stereotyped, making outputs stable in the bad way (predictable) rather than stable in the good way (auditable). The Socrates R-04 row is the concrete symptom: it is accurate, but it is the first-thought Socrates.

#### b. Summary proposed fix or fixes statement

Add an **Anti-Centroid / Distinctive-Entry Discipline** at two loci. At persona instantiation (P1), require `Core Perspective` and `Mental Models` to include at least one secondary, under-explored principle, paradox, or textual case from the canon, and require the pushback example to not restate the tradition's most canonical slogan. At turn-taking (P3/P5), require each speaker to identify the most obvious opening for their tradition on the current point and forbid using it as the opening move; the speaker must enter through a secondary principle, diagnostic, or textual case.

The rule is recorded in the ledger as `anti_centroid_entry` (short note) per turn/contribution, so reviewers can see whether divergence came from a real alternative entry or from random phrasing.

#### c. Rationale for the fix

This is the right fix because it targets the mechanism the original design named: first-thought bias / centroid gravity. It is small but structural: it changes the entry point before the rest of the argument is generated. Alternatives considered: (1) increase temperature/randomness only â€” rejected because randomness without constraint produces noise, not disciplined divergence; (2) require "creative" answers â€” rejected as vague and untestable; (3) ban specific phrases â€” rejected as brittle. The anti-centroid rule is preferable because it is tradition-aware, auditable ("what was the obvious opening you banned?"), and already present in the Setup.md lineage. It should reduce run-to-run convergence while preserving persona fidelity.

*Open:* whether the banned centroid must be logged explicitly (higher audit value, more tokens) or merely attested.

### P3. Stochastic Turn Mechanics with Legible Trajectory

#### a. Summary problem statement

The original protocol used randomized entry, friction-driven floor passing, a one-turn-per-round cap, an analytical-move menu with no-repeat, and peripheral-thread latching. These were not decorative. They controlled path dependency: who frames first, which claim gets answered, and what kind of move is made. V4 replaced them with a fixed roster-order inventory pass and a "Turn 1 / Turn 2" label inside module 02. There is no random opening, no dynamic floor passing, no move selection, no no-repeat rule, and no peripheral-thread target.

This breaks generativity because the run's trajectory becomes predetermined by roster order and module shape. The same roster in the same order will produce the same kind of pass. It also breaks legibility: the original `[Round X | Speaker Name | Analytical Move Used]` tag made divergence inspectable; V4 keeps only `debate_origin` on concepts, which records where a concept came from but not what move produced it or what claim it displaced. Without a trajectory log, we cannot tell whether two runs differed meaningfully or merely paraphrased.

#### b. Summary proposed fix or fixes statement

Reintroduce stochastic turn mechanics as a **trajectory contract**, not as free-form roleplay. For each deliberation round, record: `run_seed`, `opening_speaker` (selected by seed), `floor_passing_rule` (sharpest-friction / unresolved-objection), `turn_cap` (one turn per member per round), and a `move_log` entry per turn containing speaker, round, analytical move (from a fixed menu: epistemic flaw, historical/textual case, domain analogy, edge-case stress test, taxonomic split), target claim, and anti-centroid note. Forbid repeating the previous move type. Require the responder to latch onto one named peripheral premise/metaphor/unstated assumption from the prior turn, not the whole thesis.

Store the trajectory in the ledger (new `trajectory_log` / `move_log` field) so the artifact is deterministic/auditable even when the path is stochastic. The menu can be extended, but the no-repeat and named-target constraints remain mandatory.

#### c. Rationale for the fix

This is the right fix because it restores the exact mechanisms that created path dependence while making them inspectable. Alternatives considered: (1) keep fixed turns and just "encourage diversity" â€” rejected, this is the centroid failure; (2) randomize everything with no schema â€” rejected because results would be unauditable and irreproducible; (3) rely on model temperature alone â€” rejected because temperature is not a reasoning-move selector. The trajectory contract resolves the apparent tension between reproducibility and non-determinism: the *seed and log* are deterministic records; the *path* is allowed to vary by seed. This makes runs comparable ("same seed" vs "different seed") and preserves the original test: same members, same question, different seed â†’ materially different but legible trajectories.

*Open:* whether floor passing is model-selected (cheap, but can be rationalized) or rule-selected by a scored friction heuristic.

### P4. Uptake as a Structural Requirement

#### a. Summary problem statement

The single-skill design required every speaker after Turn 1 to isolate one specific prior premise/metaphor/unstated assumption, steelman it in 1â€“2 sentences, then deconstruct/expand/invert/stress-test that exact point. V4 replaced this with "Experts challenge omissions and conflations" (module 02) and "Ask rival traditions/archetypes what harm mechanisms each existing leaf misses..." (module 03). No speaker is required to name a claim, restate it charitably, or answer it.

This is a problem because without uptake, "cross-examination" becomes parallel reporting. Each persona can emit its own inventory and label disagreements without ever inhabiting another's strongest claim. That loses the generative mechanism (responses conditioned on specific prior utterances) and the epistemic mechanism (steelman prevents straw-man divergence). It also explains why V4 can produce broad coverage but thin friction: leaves are compared as objects, not claims tested in dialogue. Neighbor comparison in module 03 compares outputs after the fact; it does not create the pressure that produces new distinctions.

#### b. Summary proposed fix or fixes statement

Make **uptake** a required turn schema. Every non-opening turn must include: `target_speaker`, `target_claim` (quoted/paraphrased), `steelman` (1â€“2 sentences, strongest version), `move` (from P3 menu), `response` (deconstruct/expand/invert/stress-test the steelmanned claim), and `consequence` (new leaf, split, absorption, dissent, or no-change with stop-condition). A turn is invalid if it lacks a steelman or if it responds to a generic thesis rather than a named claim.

For module 03 sweeps, replace "ask rival traditions..." with the same schema applied to existing nodes: the critic must steelman the node's mechanism and provenance, then show the omission/misclassification/over-abstraction. This preserves the iterator's value while making it argumentative rather than additive.

#### c. Rationale for the fix

This is the right fix because novelty in the original instrument came from conditioned response. Steelman-before-strike is the minimum structure that forces conditioning. Alternatives considered: (1) keep free-form challenges â€” rejected, already collapsed into parallel scans; (2) require debate but no steelman â€” rejected because it encourages straw-man replies and rhetorical divergence; (3) require only citations â€” rejected because citation does not force engagement with a rival claim. The steelman requirement is expected to improve both generativity and quality: it makes disagreement costly (you must understand the claim first) and makes agreement meaningful (convergence after steelman is stronger evidence than convergence by omission).

*Open:* steelman length budget; whether to require steelman in metadata-population disputes or only in 02b/03.

### P5. Stage Separation: Discovery, Deliberation, Synthesis

#### a. Summary problem statement

V4 correctly split discovery from formatting by requiring `raw_inventory` before tree synthesis. But it did not split **deliberation** from **synthesis**. Module 02 runs Phase 1 (inventory), Phase 2 (deliberation: Turn 1 projections, Turn 2 cross-examination), and Phase 3 (asymmetrical synthesis) in one module/pass. That means the tree is built in the same run as the argument, with no durable deliberation artifact and no gate preventing premature closure. The old "No Premature Synthesis" rule survived only as an ordering rule about formatting.

This matters because the generative moves (anti-centroid, stochastic entry, steelman, dissent) need a place to happen before structure hardens. When synthesis follows immediately in the same pass, the model can satisfy Phase 2 formally and still build the tree from first-pass inventory. Module 03 can only sweep an already-built tree for omissions. The result is predictable: the pipeline can be comprehensive in count while being non-generative in path. Modularization also created a second pressure â€” context efficiency â€” which silently favored compression over uptake.

#### b. Summary proposed fix or fixes statement

Split the work into four functional phases with explicit gates:

1. **Instantiate** (01): persona fidelity contract + anti-centroid persona fields.
2. **Discover** (02): raw inventory only, roster-order allowed, no tree. Output = `raw_inventory`.
3. **Deliberate** (02b, new, or re-scoped 03): trajectory-logged turns using P2â€“P4. No tree edits except provisional candidate notes. Output = `trajectory_log`, `candidate_deltas`, `dissents`, `saturation_notes`.
4. **Synthesize** (03/04 in current numbering, renamed): build/revise asymmetrical tree from inventory + deliberation deltas. Output = `concepts`, `neighbor_notes`, absorption/stop-condition records.

The key gate: synthesis may not run until the deliberation stage has produced at least one complete round with valid uptake turns, or a recorded exception. "No premature synthesis" becomes a stage precondition, not a sentence.

#### c. Rationale for the fix

This is the right fix because it gives uptake a home. The current structure has no module where dialogue is the primary artifact; therefore dialogue was compressed. Alternatives considered: (1) keep deliberation inside 02 but add more rules â€” rejected because same-pass synthesis still wins under token pressure; (2) make deliberation optional â€” rejected because optional generative mechanics disappear first; (3) put everything back into one monolithic skill â€” rejected because the ledger/gate benefits of modularization are real. A new 02b stage preserves modularity while restoring the missing function. It also localizes cost: projects that want fast coverage can run 01â†’02â†’04 with a recorded "no deliberation" flag; projects that want generative exploration run 01â†’02â†’02bâ†’03â†’04.

*Open:* numbering/naming (02b vs renumbering all downstream modules); minimum deliberation quorum; whether 02b can be iterated.

### P6. Generativity Evaluation and Ledger Provenance

#### a. Summary problem statement

V4 evaluates saturation by marginal new-leaf yield (`new_distinct_leaves_in_pass / total_leaves_before_pass < 10%`) and by stop-conditions. This is a good coverage metric, but it measures the wrong thing for a generative instrument. A run can satisfy 10% saturation by adding safe leaves, by padding, or by stopping early, without any claim being steelmanned, any centroid broken, or any dissent preserved. Meanwhile the ledger has `dissents` but no module owns it; it has no `run_seed`, no `move_log`, no `opening_speaker`, and no way to distinguish "same result because same evidence" from "same result because same centroid path."

This matters because the project's stated test was non-deterministic but traceable divergence: same members, same question, different runs â†’ materially different outputs, with visible reasons. Without trajectory/provenance fields, divergence cannot be demonstrated, reproduced, or debugged. Without a dissent contract, convergence is cheap.

#### b. Summary proposed fix or fixes statement

Extend the ledger and evaluation contract with generativity fields alongside coverage fields:

- **Trajectory/provenance:** `run_seed`, `opening_speaker`, `move_log[]` (speaker, round, move, target_claim, steelman, anti_centroid_entry, consequence), `trajectory_hash` or stable ID.
- **Dissent/conditional convergence:** populate `dissents[]` with `dissent_id`, `dissenting_figure`, `tradition`, `target_claim_or_recommendation`, `non_negotiable_principle`, `failure_mode`, `conditions_under_which_it_holds`. Require at least N dissents or an explicit "no unresolved dissent" record with rationale.
- **Generativity checks:** record centroid-avoidance attestations; count uptake-valid turns; count claims displaced/split/absorbed by steelman turns; record whether two same-input runs diverged at move level.
- **Coverage checks (kept):** marginal yield, textual provenance gate, ontological distinction test, inter-council saturation.

A run is "demonstrably generative" only when it passes both: coverage gates (grounded, non-redundant, asymmetrical) and trajectory gates (valid uptake turns, logged moves, dissent handling).

#### c. Rationale for the fix

This is the right fix because an instrument is only demonstrable if its claimed property is observable. The original design claimed path-dependent divergence but logged almost none of it; V4 logged state but not trajectory. The ledger extension makes both claims testable. Alternatives considered: (1) keep only coverage metrics â€” rejected because it optimizes the wrong property; (2) store full transcripts only â€” rejected because transcripts are hard to diff and not schema-checkable; (3) drop reproducibility entirely â€” rejected because the ledger's value is real. The seed+move-log pattern preserves reproducibility of artifacts while allowing controlled divergence of paths. Populating `dissents` also fixes a current integrity gap: the field exists in schema but has no producer, which invites silent omission.

*Open:* minimum thresholds (how many uptake turns / dissents count as sufficient); where full transcript excerpts live when move_log is too compact.

### P7. Hierarchy Development and `skos:broader` Discipline

#### a. Summary problem statement

V4 has no stage that develops hierarchy. The five-stage design included `04-taxonomy-merger`, whose gate was "Every active concept has a clear hierarchical placement or explicit top-concept status." That module was removed before the skill was written ("done. i eliminated one module you will see"), and no stage inherited the gate. What remains is a `skos:broader` field with cardinality `0..n` and the rule "Concept IDs or URIs of immediate parent concepts": no containment test, no top-concept justification, no depth or branching audit. The status enum still lists `merged_metadata_pending`, but no producer sets it, so the pipeline keeps the vocabulary of a merge step it no longer performs.

The result is not an accident of the ancient council. The 2026-12-08 run holds 31 concepts, **27 at top level**, with 4 `skos:broader` links, all intra-tradition, and its SKOS export rationalizes the flatness as deliberate. A vocabulary built this way enumerates harms but cannot express that two harms are species of one genus, which is the difference between a list and a hierarchy.

#### b. Summary proposed fix or fixes statement

Restore hierarchy development as a distinct, gated stage (a rebuilt `04-taxonomy-merger`, or the synthesis stage in P5) with four enforceable rules. (1) **Placement gate:** every concept is either under a parent that passes containment, or carries a written `top_concept_justification`. (2) **Containment test:** an edge is legal only if parent and child share a mechanism family, a unit of analysis, and a remedial/governance posture; otherwise the link is `skos:closeMatch`, not `skos:broader`. (3) **Genus search before top status:** for each tradition, name the superordinate its own texts use (e.g. *adikia*, *iniuria*, *nosos*, *kleÅ›a*, *wÇ” lÃºn*), or record that the tradition treats the concept as unitary. Editorial upper classes are explicitly permitted without a textual anchor, marked `ho:nodeType editorialUpperClass`, so cross-tradition structure does not require inventing a citation. (4) **Shape audit:** report top-concept count, depth histogram, single-child chains with justification, and sibling-distinctness at each level. Repair the enum so `merged_metadata_pending` has a producer.

#### c. Rationale for the fix

This is the right fix because the failure is not that the model refused to nest concepts; nothing asked it to, and the textual-anchor rule actively discouraged abstract parents. The gate supplies the demand, the containment test the criterion, the genus search the raw material, and the audit makes the outcome visible. This separates two functions conflated when the merger was dropped: **identity merging** (declaring two traditions' concepts the same node) and **hierarchy building** (placing distinct concepts under a shared superordinate). The hub-and-spoke decision rejected the first; it never required rejecting the second. Alternatives considered: (1) a depth quota â€” rejected because it prescribes the conclusion, as the earlier "five mandatory branches" proposal did; (2) `skos:closeMatch` alone â€” rejected because associative links cannot carry subsumption; (3) leaving placement to the metadata pass â€” rejected because 15 properties per node make structure the most expensive output. The audit converts flatness from an unmarked default into a recorded decision.

**Note â€” one rule is overridden, not added.** The surviving clause "no single-child compression unless justified by the Textual Provenance Gate" cannot apply to editorial upper classes: they have no primary text to justify them, so the clause would reject by construction the only mechanism that creates cross-tradition depth. The placement gate above therefore overrides it for nodes marked `ho:nodeType editorialUpperClass`: such a node may be single-child, and its justification is the containment test plus the dissent record, not a citation. This is the one place where P7 changes an existing rule rather than adding to it.

*Open:* top-concept budget per scheme; whether editorial upper classes receive the full 15-property record or a reduced structural record (the cost asymmetry noted above); whether the genus search belongs to the synthesis stage or to the (restored) merger stage.

### P8. Namespace Assignment and a Defined Export Stage

#### a. Summary problem statement

Every one of the 29 predicates the pipeline writes is declared under `hovoc:`, and the namespace they point at, `https://w3id.org/hovoc/def#`, resolves to nothing. The consequences are concrete. No export states what its own predicates mean: the 2026-12-08 ancient-council TTL has no ontology header and no class or property declarations, so a consumer cannot tell `hovoc:neighborNote` from `hovoc:passNumber` except by guessing from the label. The vocabulary namespace is also doing two jobs at once â€” naming categories (individuals) and defining predicates (schema) â€” which is exactly the collapse the three-layer split exists to prevent. And because no stage owned serialization, the TTL was written by hand at the end of the run. Whatever shape the ledger had, the export had: `neighbor_notes` was populated in the ledger and silently disappeared from the TTL because no mapping existed. A pipeline whose output format is decided at write time cannot be audited or reproduced.

#### b. Summary proposed fix or fixes statement

Two changes. **(1) Namespace assignment.** All property definitions move to `ho:` (`https://w3id.org/ho/def#`) in a single schema file, [[ho-def.ttl]]. `hovoc:` keeps only the vocabulary layer's individuals: one `skos:ConceptScheme` per catalog and one `skos:Concept` per category. `https://w3id.org/hovoc/def#` is deleted rather than repaired. `ho:` properties that specialise SKOS notes are declared `rdfs:subPropertyOf skos:historyNote` / `skos:editorialNote`; predicates W3C already defines (`skos:broader`, `skos:related`, `skos:closeMatch`) are used directly and not re-minted. **(2) Export as a named stage.** A fifth module, `05-exporter.md`, maps ledger fields to declared predicates, applies the determinism and integrity-repair rules, and refuses to emit any predicate not declared in `ho-def.ttl`. The stage is a hard gate on the schema file; ad hoc TTL generation is prohibited.

#### c. Rationale for the fix

The fix is right because it restores the separation the architecture already claimed. A predicate is part of the ontology's signature; where it is *used* is irrelevant to where it is *defined* â€” `skos:prefLabel` is defined once by W3C and used on millions of unrelated resources. Putting `hovoc:tradition` in the catalog namespace made the vocabulary self-describing in the worst way: it looked defined while resolving to a 404, and it implied catalogs own their own property vocabularies, which would duplicate definitions per catalog. Alternatives considered: (1) register `hovoc/def#` and keep the predicates there â€” rejected because it preserves the layer violation and makes every future catalog a namespace of its own; (2) declare properties inline in each export â€” rejected because definitions then drift per run, which is how the 12-08 export came to exist; (3) move the extensions into `skos:` â€” rejected because W3C's namespace is frozen and writing into it is not ours to do. The cost is D16: `https://w3id.org/ho/def#` is provisional and unregistered, so it does not dereference yet. That is a known, visible cost carried in the decision table; the layer violation was a hidden one.

*Related, already flagged:* `hov:namesProperty` and `hov:documentsProperty` ([[Handoff - Hub and Spoke Tradition Vocabulary]], lines 38â€“41) are properties sitting in the vocabulary namespace. Under this rule they belong in `ho:` as well. Not changed here, because the hub design is out of scope for this pass; recorded so the same rule is applied later rather than only where convenient.

### P9. Metadata Fidelity (draft, scope unresolved)

The property-level diagnosis delivered before P8 is not yet a fix proposal. It concerns the five narrative properties present in [[Council of Experts Setup.md]] and lost in the 2026-12-08 proseâ†’JSON conversion: `explanation` (150â€“250 words), `usageNote`, `usageExample`, `editorialNote` (25â€“250 words), and `dcterms:bibliographicCitation`. `ho-def.ttl` deliberately does not define them yet, because they are absent rather than broken and inventing definitions would guess at their intended semantics. Writing P9 also requires knowing which of three things "handle the harm" means in this project: **classify** the harm (the category exists so an assessor can apply it), **respond** to the harm (the category carries a remedial or governance posture), or **both**. `remedialPosture` and `framedByPerspective` depend on that answer, so P9 is drafted only after it. The a/b/c triad for P9 is therefore pending, and its terms are omitted from `ho-def.ttl` rather than guessed.

### 3.1 What the council is, relative to the perspective (D19, opened 2026-12-10)

The council is not the perspective, and a run does not generate one. The design decision was to **convene** a council as a programmatic device that gives voice to a collective perspective and produces the categories visible through that lens. The perspective is presupposed by the device, not produced by it: `PerspectiveType` is a `dul:Description` that exists whether or not any council convenes, and the draft model already names seven perspective vocabularies, including `hovoc:ClassicalPerspectiveVocab` and `hovoc:SciFiPerspectiveVocab`.

**Correction (2026-12-10, author): a council is a kind of agent, not a set.** The skill assembles it, and by virtue of the modules it comes with two held things: a **lens**, because stage 01 establishes it, and a **behavioural capacity and method**, because `02`, `02b` and `03` establish what it does. Neither is a property of any member. Both belong to the assembled instrument, which is why the incident of ownership cannot be a list of people.

| Layer | Kind | What it is | Where it lives today |
|---|---|---|---|
| **Lens** (`PerspectiveType`) | `dul:Description` | the frame the instrument works inside; presupposed, never produced. Classical Philosophy; Science Fiction | class in the draft model, seven vocabulary names, **no individual, no ledger field** |
| **Council specification** | stage-01 recipe (what the draft model calls `Council`) | which lens, which members under which budgets, which seed | `ledger.roster`, `persona_budget`, `run_seed` â€” the lens is not recorded |
| **Instantiated council-agent** | agent; exact class undecided | the assembled body that acts, holds the version of the lens, holds the method, and produces categories through that version | implicit: no IRI, no subject. `run_id` names a file, not the agent |

The three are related by **instantiation**, not membership: a specification is instantiated as an agent, and the ledger is that agent's execution record. Test 9(a) still holds, restated: one specification, two seeds, two instantiations â€” so the instantiated agent is not the specification, and the seed is a parameter of the instantiation rather than a property of a set.

**Why not a `dul:Collection`.** The draft model types `Council` as a `dul:Collection` â€” "a collection of founders or key thinkers whose views define a version of a perspective". That reads well as a description of a reading list and badly as a description of the thing that deliberates. Three problems. (1) A set does not act, so `framesConcept` on a council is a category error, and a voicing edge would attach agency to a container. (2) `ho:producedConcept` runs member â†’ concept, so production is atomised to individuals while the assembled thing that owns the dialectical output has no identity to hang it on. (3) A collection with a seed is a contradiction: if behaviour were a function of membership, two seeds over one roster would give the same trajectory, and test 9(a) exists because they do not. Membership is necessary and insufficient â€” the signature of an agent plus a method, not of a set.

This also collides with the ordinary sense of "council" in the skill, where it means the convened body. One word for both is what produced the error. Proposed: **the council is the instantiated agent**; the draft model's class becomes **`CouncilSpecification`** and its parent is reconsidered â€” a plan-like `Description`, the rung `RemedialIntervention` occupies (S50) â€” not `dul:Collection`.

Three edges, two of them agentive:

- **Framing is semantic and atemporal.** `framesConcept` (PerspectiveType â†’ concept) says the lens makes the category visible. It does not say anyone made it (S44).
- **Holding is the agent's relation to its lens.** The instantiated council holds the lens and works from it. Candidate `ho:holdsPerspective` (agent â†’ `PerspectiveSpecification`; the range moves down a rung per S55), stored on the agent with the inverse read by query, the S44 pattern. This replaces the earlier run-level `voicesPerspective`: the run is an execution record, and reifying it to carry the lens repeats the same error as reifying the roster as a set.
- **Production is the members' act.** `ho:producedConcept` (member â†’ concept) and `ho:debateOrigin` record which member argued a category into existence. The agent owns the output; the members author it. Neither edge implies the other.

**The declaration stage 01 does not make.** Module 01 writes `roster`, `persona_budget`, `run_seed`, `deliberation_mode` and the stage marker â€” and nothing names the lens. No field in the ledger, the roster or the scheme says which perspective was instantiated; `domain` names the subject matter and `ho:tradition` grounds a category in a text. The fact that would carry the lens â€” *this instrument holds this version of that type* â€” therefore never exists, and no later stage can use it as needed: not the exporter (to build catalog IRIs), not an auditor (to compare two runs), not a reader (to know what a catalog is a catalog *of*). The fix is one declaration, made once and never re-derived: `ledger.perspective = {label, slug, code, iri?}`, assigned like `run_seed` and immutable thereafter (S54). Two cautions: the holder predicate's name and its permitted holder kinds are unsettled (S15, S22), so the triple cannot be minted yet even once the field exists; and no lens individual exists, so the declaration is initially a name rather than an IRI.

Note the conflation to avoid: `hovoc:ClassicalPerspectiveVocab` is a `skos:ConceptScheme` labelled "Classical Philosophy Perspective Vocabulary" â€” a catalog named after a lens. The catalog is the lens's output, so it can serve as the lens's public handle for now, but it is not the lens.

**Versions: one lens, many seatings (S55, proposed 2026-12-10).** A type can be seated more than once, and each seating is a legitimate but different Classical Philosophy. The draft model already said so, in the entry my rename quietly defunctionalised: `Council` â€” "a collection of founders or key thinkers whose views define **a version of a perspective**. Different councils for one perspective give different versions (for example classical and revisionist readings of Freud)... Overlapping councils are mapped, not merged." The version is therefore the council specification itself, and no third object is needed.

The rung is already in the model too. `PerspectiveSpecification` is defined as "the snapshot of a `PerspectiveType` used in one assessment", with holders and use attaching there "because they are facts about a particular use". A seated council is exactly that, with **generation** rather than assessment as the occasion:

| Rung | Class | Multiplicity | Example |
|---|---|---|---|
| **frame** | `PerspectiveType` | one | Classical Philosophy |
| **version** | `PerspectiveSpecification` | many per type, one per run | the 2026-12-10 seating: Peripatetic through Kagyu, 11 members, `deep` |
| **agent** | undecided | one per version | the instrument that acts, holds the version |

Three consequences.

1. **No new ledger data.** Stage 01 declares the *type* (`label`, `slug`, `code` â€” S54); the version is the run, i.e. that roster with those seated traditions and that budget. Two seatings of one lens are recognised simply by two runs declaring the same slug, which is the test worth having: the exporter can refuse to overwrite silently instead of needing a version field.
2. **The holder's range moves down a rung.** The agent holds the *specification*, not the type â€” a type with no agenda cannot be what a seated body works from, and the same agent relation (`ho:holdsPerspective`) then works for assessors holding their own specifications. The spec relates to its type by `dul:specializes` (verify against the DUL file, S41) or, if that fails, `ho:specifiesPerspective`; either is one relation with the direction in the name.
3. **Framing is spec-relative.** A category produced by the Zhuangzian member is visible through *this* seating, not through Classical Philosophy as such: seat a Stoic-only council and it would not appear. So `framesHarmCategory`'s subject is the specification, and type-level visibility becomes a query over its specifications. This refines S44 rather than contradicting it â€” "perspective" there was unanalysed.

**What that costs: the catalog fork.** If one lens can be seated repeatedly, catalogs can no longer be assumed to be one-per-lens without a rule.

- **Option 1 â€” accumulate into one type-level catalog.** P12 stands, names stay stable; but every seating must be reconciled against prior categories, so stage 05 stops being a deterministic function of one ledger â€” it would have to read the existing catalog. That forfeits the byte-identical single-ledger export just built, and should be rejected on that ground alone.
- **Option 2 â€” catalog per specification** (`â€¦/hovoc/classical-philosophy/<spec-id>/`), with the type-level catalog as a hub over versions. Keeps the exporter deterministic and disambiguates `CP-0001` across seatings; costs a version segment, restarts P13's "one home per perspective" one rung down, and needs the `hov:`-style hub rung that does not exist yet. The draft model's "mapped, not merged" points here.
- **Option 3 â€” one catalog, versioned IRI, no aggregation yet.** Cheapest and reversible; but two versions published at one IRI leave "the catalog" ambiguous and duplicate categories unmanaged.

Recommendation: **implement none of them yet.** There is exactly one seating per lens today, so the fork is unforced; record the version rung, keep the type-level IRI, and let the second seating of the same slug force the choice with real data. Option 2 is the likely destination, because Option 1 is incompatible with the deterministic exporter.

Unresolved: the agent's class (a `dul:CollectiveAgent`, a new instrument class, or an `Action` whose agent is the council); whether a roster of persona-roles may be typed as an agent at all â€” a deliberate instrument fiction that should be labelled as such rather than smuggled in; the holder predicate and its permitted holder kinds (S15, S22); whether the lens gets its own individual or the catalog remains its handle; whether a seated council reuses `PerspectiveSpecification` (sharing the assessment rung) or takes a sibling `CouncilSpecification` class; which catalog option S55's fork takes; and whether `Council` in the draft model is renamed `CouncilSpecification` or retired. The **method** is in the same position as the lens and one step further from any subject: it is carried by the skill, so it is identical across every run of the skill and homed in nothing â€” no `ho:` class, no individual, no edge. Whether a `dul:Plan`-like method is *held* by the agent or *followed* by it is a DUL distinction neither the skill nor the ledger currently expresses. DUL parentage is not checked against a local file (S41).

Consequence for the exporter: the ledger records a `domain`, a roster and a scheme, but **not the perspective the instrument instantiated**. Until it does, two runs of different lenses are distinguishable only by filename, and a catalog cannot say which lens it is a catalog *of*.

## 4. Cross-cutting decisions and unresolved items

| ID | Item | Status | Notes |
|---|---|---|---|
| D1 | Was V4 module 01 "simplified later"? | Settled (evidence) | No. Created once in `36a33e4`; no prior V4 file history; content matches 12-08 build-chat paste. |
| D2 | Where did the rich persona language go? | Settled (evidence) | Remained in [[Council of Experts Setup.md]] / [[council_of_experts_revised_design_chat.md]]; not promoted into skill modules. |
| D3 | Is the fix to restore Setup.md prose verbatim? | Proposal | Restore the constraints, but place them as enforceable module contracts/gates; avoid duplicating long prose in multiple places without a single source. |
| D4 | Where should deliberation live? | Settled (2026-12-10) | New `02b-deliberator` stage; `b` marks insertion order, not subordination. Renumbering 03â€“05 would edit the `active_stage` enum, existing ledgers' `completed_stages`, the exporter map and every citation of "stage 03" for no functional gain. |
| D5 | How to reconcile reproducibility and non-determinism? | Settled (2026-12-10) | `run_seed` 4 hex at stage 01, stored in the ledger and reused by P11; every structural choice derived from `(run_seed, round, roster_index)` and logged; model override only with `override_reason`; `trajectory_hash` over the canonical turn log only. |
| D6 | Should `provisional-council-of-experts` be updated? | Open | It is older and even thinner; after D13 removed the consolidated skill it is the only remaining duplicate of the persona contract. Make it a thin pointer to module 01, or retire it. |
| D7 | Minimum viable deliberation quorum | Settled (2026-12-10) | â‰¥2 consecutive valid rounds, â‰¥3 valid turns each, steelman naming a premise the target would accept, no immediate move repeat, a consequence on every turn, â‰¥2 dissents or an explicit none-with-rationale. The 3-turn and 2-dissent floors are invented by the pipeline and must be labelled as invented. |
| D8 | Dissent ownership | Settled (2026-12-10) | 02b produces, 03 disposes of every delta in the same pass (adopted / rejected with reason / merged â€” deferral is not a disposition), 04 preserves survivors, 05 exports via `ho:dissentingMember`. |
| D9 | Did V4 ever contain a hierarchy-building stage? | Settled (evidence) | Yes, in the pasted architecture: `04-taxonomy-merger`, with the gate "Every active concept has a clear hierarchical placement or explicit top-concept status". Removed by author before generation ("i eliminated one module you will see"); no stage inherited the gate. |
| D10 | Does preserving tradition vocabularies forbid shared superordinates? | Proposal | No. It forbids declaring two traditions' concepts identical. A marked editorial upper class plus `skos:closeMatch` preserves difference and structure at once; the old Merge Alignment Rule move 3 ("add a new upper class / staging") did exactly this. |
| D11 | Should `merged_metadata_pending` stay in the status enum? | Proposal | Only if a producer is restored. Otherwise delete it; a status nothing sets advertises a pipeline step that does not exist. |
| D12 | Top-concept budget and structural-node cost | Open | A scheme with 27 top concepts is a list, not a hierarchy. Also unresolved whether editorial upper classes pay the full 15-property price. |
| D13 | Consolidated `council-of-experts` skill | Settled (2026-12-09) | Created 12-08 on request as a single-file 01â€“03 rendition. Rule-by-rule audit found nothing in it that is not already preserved or replaced by the pipeline core rules and P1â€“P7: its persona block was character-identical to module 01, and its only unique content was form factor (01â€“03 as one sequence). Deleted to remove a third copy of the thin contract. No rule lost; P7's editorial-upper-class override recorded instead. |
| D14 | Where do property definitions live? | Settled (2026-12-09) | In `ho:`, including annotation properties. A predicate is ontology signature, not vocabulary content; the category is the instance, the property is the schema. `hovoc:` holds only individuals â€” the catalog `skos:ConceptScheme` and its category `skos:Concept`s â€” so `https://w3id.org/hovoc/def#` is deleted, not repaired. Concept IRIs such as `https://w3id.org/hovoc/ancient-council/CP-01` do not move. Approved by the user on the explicit condition that this is the rule. |
| D15 | Is there an export stage? | Settled (2026-12-09) | Yes: `05-exporter`, a named pipeline stage. The 2026-12-08 TTL was written ad hoc with no module, so no mapping existed and ledger fields (`neighbor_notes`) vanished silently. The exporter maps ledger fields to predicates declared in [[ho-def.ttl]] and refuses undeclared predicates. Ad hoc TTL generation is prohibited. |
| D16 | Final IRI for the `ho:` namespace | Open | `https://w3id.org/ho/def#` is provisional: not registered in `perma-id/w3id.org`, does not dereference. Changing it is a two-file edit (`ho-def.ttl` header, `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/concept-property-spec.json` prefix map); nothing else hard-codes it. Owner: one submission to w3id. |
| D17 | Is a persona a caption or an instrument? | Settled (2026-12-09) | An instrument. Stage 01 is a rejection gate on measurable budgets (Core 75â€“140 words; 3â€“4 bullets; dense paragraphs as ranges), an umbrella denylist for `ho:tradition`, a tradition-grounded prohibition inside Rules, a named roster rival inside Blind Spots, and a `centroid_note` that at least one other member would reject. A member that fails does not enter the roster on the promise of later enrichment. The 2026-12-08 run is the counter-example: 11 members, one-line dimensions, no named rivals. |
| D18 | Does the roster get summarised on output? | Settled (2026-12-09) | No. The roster render is a transcription: all five dimensions, complete, with bullet and paragraph breaks intact, printed as headed blocks and never as table cells. The exporter recomputes `dimension_word_counts` and stops on a mismatch with the stored counts, because a mismatch means the persona was edited after the gate. Two predicates were minted to make the render's joins identity-based rather than string-based: `ho:clashesWith` (symmetric, memberâ†”member, from `rival_ids`) and `ho:dissentingMember` (dissentâ†’member, from `member_ids`). `centroid_note` and `dimension_word_counts` are gate data and are never exported. |
| D19 | What is a council, relative to its perspective? | Open (2026-12-10) | A council is **a kind of agent, not a set.** Stage 01 assembles it and establishes the lens it holds; stages 02â€“03 establish what it does. `PerspectiveType` (the lens, a `dul:Description` that exists independently) is presupposed; the draft model's `Council` is a **specification** for instantiation (proposed rename `CouncilSpecification`, and its `dul:Collection` parent rejected â€” a set cannot act, and a set with a seed is a contradiction); the instantiated agent holds the version (a `PerspectiveSpecification`) and the method; one type can be seated repeatedly, so versions multiply while the type does not (S55). Test 9(a) restated: one specification, two seeds, two instantiations. The missing piece is the stage-01 lens declaration without which no holder fact can carry the `PerspectiveType` (S54). See Â§3.1. |
| D20 | Is the property set a count or a specification? | Settled (2026-12-11) | A specification, count-agnostic. `schemas/concept-property-spec.json` (33 entries) replaces `15-property-spec.json`, which is retired. "15" was an approximate count that had hardened into a requirement, and it had dropped Draft Model fields (`skos:note`, usage guidance, `dcterms:bibliographicCitation`) and left `ho:` properties declared but unwired. Restored fields are wired, not deleted. Citations split by role. Budgets are data in the spec, enforced by stage 04 (hard gate) and reported by stage 05 (warning). The ledger block is `concept.properties`; the legacy `metadata_15` is read and logged as migrated. |
| D21 | Do catalogs admit upper classes no tradition names? | Settled (2026-12-11) | Yes, flagged `editorialUpperClass`, with a mandatory justification and a stated falsifier. Rationale and guards in [[Design Note - Dialog and Enumeration Mechanics (decided)]] Â§1. |
| D22 | Is abstraction a defect or a second duty? | Settled (2026-12-11) | A second duty beside concreteness. A flat catalog is incomplete. Unjustified abstraction is still forbidden. See [[Design Note - Dialog and Enumeration Mechanics (decided)]] Â§2. |
| D23 | Where is hierarchy assigned? | Settled (2026-12-11) | A dedicated stage, 03b, after all leaves exist. Hint signal is captured, recorded and consumed; no hint is silently ignored. See [[Design Note - Dialog and Enumeration Mechanics (decided)]] Â§3. |
| D24 | Who speaks in deliberation? | Settled (2026-12-11) | Every seated member, once, in the initial round. Silence cannot count toward the quorum. The rival graph governs responses, not access. See [[Design Note - Dialog and Enumeration Mechanics (decided)]] Â§4. |
| D25 | What does engagement do, and when does re-offer stop? | Settled (2026-12-11) | Engagement must be substantive. It tests, qualifies and sharpens claims, and may also seed a follow-up contribution, which may introduce a new category. Re-offer runs for two rounds, then stops. Engagement is not vetting. See [[Design Note - Dialog and Enumeration Mechanics (decided)]] Â§4. |

## 5. Implementation sequence (when approved)

1. ~~Patch [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/01-council-instantiator.md]] with P1 + persona-side P2 (budgets, bans, prohibitions, rival naming, centroid note).~~ **Done 2026-12-09** (D17).
2. ~~Patch [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md]] stage-01 gate to reject nonconforming personas.~~ **Done 2026-12-09**, plus a core No-Compression Rule.
3. Add deliberation stage (P3â€“P5): new module + SKILL.md stage ordering + ledger schema fields (`run_seed`, `move_log`, `dissents` population contract). **Owned from 2026-12-09 by [[Handoff - Deliberation Stage]]**, which carries the turn contract, the gate table, D4/D5/D7/D8 and two additions this note did not contain (P14 consumption gate, P15 floor passing on `ho:clashesWith`).
4. Update [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02-domain-enumerator.md]] to remove synthesis responsibility (inventory + projections only, or inventory only).
5. Update [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/03-perspective-iterator.md]] / new synthesis module for uptake schema and dissent handling.
6. Restore hierarchy development (P7): placement gate, containment test, genus search, shape audit, editorial upper classes, status-enum repair. Either rebuild `modules/04-taxonomy-merger.md` or fold the rules into the synthesis stage; do this **before** metadata population, so the 15-property pass runs on a settled tree.
7. Implement P8: `ho-def.ttl` is written (classes, properties, `rdfs:isDefinedBy`); the 29 predicates are renamed `hovoc:` â†’ `ho:` in the spec and modules; `https://w3id.org/hovoc/def#` is deleted. Then write `modules/05-exporter.md` as a gated stage and add `05-exporter` to `SKILL.md` and the `active_stage` enum. No TTL is written by hand again. **Added 2026-12-09** (D18): the roster fidelity contract and its gate, plus `ho:clashesWith` and `ho:dissentingMember` (34 property declarations now). **Amended 2026-12-10:** the exporter is a script that reads the ledger and writes the TTL, not a generation step â€” every rule it carries (fixed order, byte-identical, verbatim, no clock) is a program's contract, and a conforming 31-concept export is ~35â€“40k output tokens. Stage 04 batches metadata and appends to the ledger.
8. Retire duplicate council definitions rather than mirroring into them. `council-of-experts` is deleted (D13); decide whether `provisional-council-of-experts` becomes a thin pointer to module 01 or is retired (D6). Keep exactly one persona contract, in module 01.
9. Run two tests: (a) same roster/question, two seeds, compare move logs and taxonomy divergence; (b) re-export the 12-08 ancient-council ledger through the restored hierarchy stage and the new exporter, and measure the change in top-concept count, depth histogram, sibling co-parenting, and predicate coverage.

## 6. Evidence / sources

- V4 module 01 (verbatim starting point): [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/01-council-instantiator.md]]
- V3 module 01 baseline: [[copilot/skills/hierarchical-harm-vocabulary-pipeline/modules/01-council-instantiator.md]]
- V4 pipeline parent: [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md]]
- V4 enumerator / iterator / populator: [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02-domain-enumerator.md]], [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/03-perspective-iterator.md]], [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/04-metadata-populator.md]]
- Consolidated V4 council skill (deleted 2026-12-09 under D13): `copilot/skills/council-of-experts/SKILL.md`, 79 lines, created in `36a33e4`. Recorded here because it was evidence for Â§1.3; the file no longer exists. It was a strict subset of the pipeline core rules plus module 01's thin persona contract, with no unique constraint, so its deletion loses no rule.
- Rich persona/engagement source: [[Council of Experts Setup.md]]
- Generativity/rule design conversation: [[council_of_experts_revised_design_chat.md]]
- First comprehensive run / revised design: [[council-of-experts first comprehensive run.md]]
- Build chat containing the thin module paste: [[copilot/copilot-conversations/agent__generate_a_skill.md_file_from_the_markdown_entered_below._name@20261208_132239.md]] â€” also contains the five-stage architecture with `04-taxonomy-merger` (line ~135), its placement gate (line ~138), and the author's "i eliminated one module you will see" (line ~545).
- Merge Alignment Rule (three moves: `skos:broader` / `skos:closeMatch` / new upper class or staging): [[Council of Experts Setup.md]] Stage 4, lines ~305â€“310.
- V4 test run showing compression: [[copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261208-01.ledger.json]]
- V4 SKOS export showing flat shape (27 of 31 concepts at top level, 4 `skos:broader`, 11 `skos:closeMatch`): `copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261208-01.ttl`
- Git provenance: `36a33e4 vault backup: 2026-12-08 18:58:10` (introduced V4 files; no prior V4 history). 
