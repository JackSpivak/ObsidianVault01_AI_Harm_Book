---
type: design-note
status: draft-in-design
version: v0.03.01
created: 2026-12-12
tags: [harm-ontology, design-note, pipeline-v5, enumeration, deliberation, hierarchy, gates, opening-share-rule, test-results]
related:
  - "[[Design Note - Dialog and Enumeration Mechanics (decided)]]"
  - "[[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]]"
  - "[[Design Idea - Opening Share Rule for Generative Deliberation]]"
  - "[[Decisions_Log]]"
  - "[[Issue - Persona Drift and Trace Quality in Stage 02 (Opening Share Test)]]"
  - "copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md"
  - "copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md"
---

# Design Note: Pipeline v5 — Design Process and Test Results

## Status and scope

This note records the design process for **v5** of the harm-vocabulary pipeline, and the results of the 2026-12-12 test that prompted it. v5 is a **revision of v4**, not a rebuild: the skill was copied from v4 (28 files, v4 unchanged) and is being revised in named, recorded steps. The copy's history is in `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md`.

The note is **draft-in-design**. Sections marked *Settled* are author-decided. Sections marked *Open* are not. Nothing here is implemented in v5 until the changelog records it.

The settled v4 design lives in [[Design Note - Dialog and Enumeration Mechanics (decided)]]. This note does not restate it. It records what the 2026-12-12 test showed about that design, and what v5 must change.

## 1. The test that prompted v5 (Settled; result failed)

**Question.** Does an initial *Opening Share Rule* make the council more generative? The rule asks each member to open with 3 to 5 near-neighbour harm categories, each with a term, an observable feature and a source trace, plus one higher category.

**Design.** The rule-on run (`ancient-council__2026-12-12-opening-share-fresh`) used the same roster and seed (a3f1) as the baseline (`ancient-council__2026-12-12-engagement-test-s1`). Each member's stage-02 output was produced by an isolated subagent. The pipeline was then run through 02b, 03, 03a and 03b.

**Result.** The comparison failed on the question it was built to answer. The rule-on tree is almost entirely editorial:

- Two suggested parents, CP-19 (distributive-relational, two children) and CP-20 (Stoic assent, three children, two of them weak).
- No grouping attested by any roster member.
- Eight concepts top-level, two of them held or untraced (CP-10 provenance-failed, CP-11 untraced).
- The Kakia line, the Stoic relational line and the misnaming line were withdrawn, so much of the material the rule was meant to surface did not reach the tree.

**Confounds the result cannot separate.** Recorded in [[Decisions_Log]] (2026-12-12):
1. *Model mismatch.* The rule-on arm used Haiku 5.5; the baseline used opencode/big-pickle. The arms were not matched.
2. *Inventory shape mismatch.* Opening shares of 3 to 5 categories with a higher category, against a single flat inventory item per tradition. The counts are not like-for-like.
3. *The hint channel never ran.* G-H2 passed on zero hints, so the council-attested route into the tree was untested end to end.
4. *Persona drift and untraced output.* R-10's inventory drew on Pali/Sanskrit Buddhism rather than its terma persona; R-11's inventory had no checkable traces. See [[Issue - Persona Drift and Trace Quality in Stage 02 (Opening Share Test)]].

**Conclusion (Settled).** The Opening Share Rule is **not shown to be more generative**. No conclusion about generativity is drawn from this test. The rule is not adopted; its design note is marked tested, failed, not adopted.

## 2. What the gates caught (Settled; the reason to keep the gates)

The test was a failure of the rule, but the pipeline's gates did work. They caught real faults, most of them in the assistant's own wording, and the process caught them rather than the rule:

- **A misattributed citation (CP-07).** The Analects 13.3 passage supports misnaming harm, but the concept stated a rigid-name mechanism it did not support. Caught by a critique and a source fetch.
- **A paraphrase the source contradicted (CP-05).** "A role has lost its proper end" is contradicted by Enchiridion 30, which says the relational duty holds whatever the other person does. Caught by a critique and checked against the fetched text.
- **A provenance-failed concept (CP-10).** The concept carried no steelmanable content, and the critic declined to critique it on mechanism.
- **A split that was a restatement (CP-16).** A distinctness check showed CP-16 repeated CP-01. The pass-3 split had been a mistake.
- **An unsourced node (CP-17).** A realisation pass created a role-based kakia extension with no source in the record. Withdrawn.

These are the reasons v5 keeps the gates. They are not evidence that the design works end to end.

## 3. Gaps v5 must close (Open; these define the revision)

Each gap below was found by the test. v5 is not complete until each is closed or explicitly carried.

**3.1 Hint capture at stage 02 (Open).** The hint channel never ran. Stage 02 must record `candidate_parent_hints` with `basis` and `quote_record` (Decision 3B), so that G-H2 checks something. A v5 stage 02 that records no hints still passes G-H2 vacuously, and the record must say so.

**3.2 Persona constraint at stage 02 (Open).** Stage 02 allowed members to draw on knowledge beyond their persona. R-10 returned Pali/Sanskrit Buddhism for a Nyingma terma persona, and R-11 returned all-untraced output. v5 must state the constraint and gate it, not leave it as prose.

**3.3 Traceability as a gate (Open).** Traces carry a status (`verified`, `section-level`, `untraced`, `commentary-only`). The checker must read the status and count `untraced` material, rather than rely on the prose rule that untraced output "does not count".

**3.4 Distinctness before a split (Open).** Realisation created a split (CP-01 into CP-16) that a distinctness check later reversed, and a split with no source (CP-17). v5's 03 realisation must run a distinctness check and require a source for each new concept before realising it.

**3.5 Permitted stop values (Open).** 03a critiques used non-standard stop conditions (CP-04, CP-14). The checker must reject any stop condition outside the three permitted values (`ontological_distinction_fail`, `textual_provenance_fail`, `inter_council_saturation`).

**3.6 Matched comparison (Open).** A comparison harness must hold the model fixed across arms and record the inventory shape, so a future rule test is like-for-like. The v4 test could not do this.

**3.7 Source-grounded vocabulary (Open).** Three critics, across two passes, found "role" and "function" imported into concepts whose sources do not use them. v5 must either define such terms from the source text before use, or require each concept to state the term's source.

## 4. What v5 keeps from v4 (Settled)

- **The seeded derivation** `sha256(seed|round|roster_index|claim)` with the author excluded. It reproduced the baseline's recorded reoffer schedule exactly (verified 2026-12-12). Its use for critic assignment uses the same form with the critique pass number.
- **The gates G-C7, G-C8, G-C9, G-C10 and the REVIEW flag,** and G-H5 (attested citation resolves).
- **The record-not-transcript principle** for deliberation: each turn is a record, not a summary.
- **The Opening Share Rule,** kept as an **optional, flagged stage-02 variant, off by default.** The test did not show it helps, but the rule is retained as an option that a matched test can re-open.
- **The Decision 1B editorial-parent guards** (flag, justification, falsifier, exemption, coined label). Kept in the schema, pending the decision in §5.

## 5. Open decisions for the author

1. **Editorial parents (Decision 1B).** The test produced two thin suggested groupings and no attested ones. Should v5 keep the editorial-parent machinery, restrict it, or drop it? *2026-12-13: recommended dropped, with the fallback stated. Not decided by the author. See [[Design Note - Pipeline v5 - Top-Down Stage Table]] §4.*
2. **The test corpus.** Should the Adikia, Stoic, Daoist and Buddhist material from the 2026-12-12 run be carried into v5 as a test corpus, with its flags attached?
3. **Matched rerun.** Should v5's first test be a matched rerun of the Opening Share comparison (both arms on one model), to re-ask the generativity question properly?
4. **Source-grounded terms.** Should "role" and "function" be defined from the source texts before v5 stage 03 uses them, or should each concept carry its term's source?

## 6. Sequence of v5 revisions (Open)

Proposed order, each step recorded in the changelog:

1. **Done.** References to v4 replaced with v5 across modules, schemas and scripts (CHANGELOG, Edit 1). Provenance and data identifiers kept on purpose.
2. Stage 02: hint capture with quote records (§3.1), and the persona constraint with its gate (§3.2).
3. Checker: traceability status read as a gate, and the permitted stop values enforced (§3.3, §3.5).
4. Stage 03 realisation: distinctness check and source requirement before a split (§3.4).
5. Source-grounded terms (§3.7), after the author's decision in §5.4.
6. Matched comparison harness (§3.6), then a matched rerun if the author decides in §5.3.

## 7. Development notes

### 2026-12-12 — Draft
- v5 created as a revision of v4 (copy, then reference update). The test results in §1 and the gap list in §3 are drawn from the 2026-12-12 run, its gate records, and the Decisions_Log entry of the same date.
- Nothing in §3 is implemented yet. The v5 changelog is the record of what changes.
