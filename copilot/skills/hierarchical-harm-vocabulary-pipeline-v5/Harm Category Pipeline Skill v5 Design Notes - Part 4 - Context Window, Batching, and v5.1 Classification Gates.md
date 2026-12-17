---
fileClass: Idea
type: note
status: developing
bookmark: draft
canonical_id: ho-v5-pipeline-design-notes-context-batching-v51-gates
tags: [ontology/harm, design-notes, pipeline/v5, classification, gating, context-window, batching]
aliases: [Harm Category Pipeline Skill v5 Design Notes - Part 4, v5.1 Context Window and Classification Gates]
created: 2026-12-16
updated: 2026-12-16
---

# Harm Category Pipeline Skill v5 Design Notes - Part 4 - Context Window, Batching, and v5.1 Classification Gates

*Record of realizations, design decisions, implementation decisions, and implementation executions from the 2026-12-16 v5.1 ros-03 scratch-rerun session (conversation context: checkpoint `2026-12-16` + live turns in this session). Source material is this conversation, not a saved transcript file; “Session wording” quotes below are extracted verbatim from visible conversation turns where available, with cuts marked `…`. Where an item is recoverable only from the checkpoint summary or from tool/result records, it is labeled `Checkpoint summary` or `Execution record` rather than presented as a transcript quote. Each entry gives the four framings (what it **extended**, what it **accomplished**, what it **enabled the model to represent**, and what was **distinctive**) followed by a **Discussion**. Nothing is logged in [[Decisions_Log]] yet. Source: this conversation (ros-03 v5.1 scratch comparison; main baseline ledger `copilot/runs/harm_pipeline_runs/hovoc-v5-risk-council-20261216-3a9d.ledger.json` kept untouched). Related: [[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]], [[Harm Category Pipeline Skill v5 Design Notes - Part 2 - Scope, Harm Definition, Boundary and Text-Checking Rules]], [[Harm Category Pipeline Skill v5 Design Notes - Part 3 - Full-Corpus Coverage, Harm-Category Articulation, and Organizing Axes]].*

## 1. Verbatim excerpt is a gate, not a locator

**Checkpoint summary (design rule, packaged this session):** `excerpt_or_passage_pointer` must be a contiguous verbatim span from `source_file` or empty with `disposition: needs_bridge` (locator only is not an excerpt); `direct` requires gate-verified span; commentary quotes checked against foundational source file only; `check-proposals.ps1 -SourceDir` enforces substring checks.

- **Extended:** Extends Part 2’s text-checking/boundary rules into an executable v5.1 gate condition.
- **Accomplished:** Turned “excerpt” from a descriptive field into a verifiable contract: a row either carries a contiguous source span or it is explicitly bridged.
- **Enabled the model to represent:** The difference between evidence present in the ledger and evidence merely pointed at (locator-only), so empty/non-verbatim rows become `needs_bridge` rather than silently passing as support.
- **Distinctive:** The gate checks the span against the actual `source_file` (`-SourceDir`), making verbatimness a mechanical property of the record rather than a scanner claim.

**Discussion.** The v5.1 scratch scan exposed the gap: 23 of 200 rows had non-verbatim excerpts (a2015 7, science 5, report 2, sendai 9, health 0). The fix was not to “remember to quote better” but to make the gate fail unless the excerpt is a contiguous verbatim span or the row is explicitly marked `needs_bridge`. This also clarified a boundary: commentary quotes are checked against the foundational source file only. The execution consequence in the scratch inventory was to empty the 23 non-verbatim excerpts and mark them `needs_bridge` (`inventory.v51.json`, 200 rows), keeping the evidence state explicit.

## 2. Clause function is an operator-chain judgement, not polarity vocabulary

**Checkpoint summary (design rule, packaged this session):** `polarity` naming replaced by `clause_function` (`harm_occurring|harm_prevention_aim|no_harm_claim`) with `clause_chain`; lexical flags from `scripts/classify-lexical-flags.ps1` (authority); LLM judgement only on trigger rows (`setback_present=yes AND remedy_marker=yes`) via fixed prompt + two independent subagent runs; disagreements recorded, not resolved silently.

**Session wording (user, ruling #1):** "yes. its basically a remedy (prevvent the harm in the first place)"

- **Extended:** Extends the v5 organizing-capacity precondition by separating lexical signals (`setback_present`, `value_present`, `remedy_marker`) from the clause’s net effect.
- **Accomplished:** Replaced ambiguous “polarity” with `clause_function` and required an operator chain (`clause_chain`) when judgement is used.
- **Enabled the model to represent:** Stacked prevention/reduction operators as harm-prevention aims rather than harm-occurring claims, without collapsing them into “neutral.”
- **Distinctive:** The LLM is invoked only on the trigger condition (`setback_present=yes AND remedy_marker=yes`); other rows take the lexical/mechanical result. Disagreement is preserved as data.

**Discussion.** The concrete pressure test was `INV-V51-SND-001` (“Reducing disaster risk is a cost-effective investment in preventing future losses.”). The two runs disagreed (`harm_prevention_aim` vs `no_harm_claim`). The chain made the resolution inspectable: `reduce(disaster_risk) AND prevent(future_losses) -> harm_prevention_aim` (user ruling: remedy/prevent harm in the first place). `INV-V51-REP-001` was similarly ruled `harm_prevention_aim` (“discuss opportunities to reduce(disaster_risk_and_loss)…”), recorded as a prevention-aim scope clause rather than a harm occurrence. The design lesson is that double prevention is not ambiguity to smooth over; it is a trigger for an explicit chain.

## 3. Framing is a separate field and part of the capacity precondition

**Checkpoint summary (design rule, packaged this session):** `framing` (`harm_statement|remedy_goal|method|definition|unclear`); `organizing_capacity: yes` requires `value_present=yes`, `clause_function=harm_occurring`, and `framing=harm_statement`.

- **Extended:** Extends organizing capacity from a lexical/value test into a statement-kind test.
- **Accomplished:** Prevented remedy goals, methods, and definitions from being promoted into harm-organizing categories merely because they mention valued targets.
- **Enabled the model to represent:** A row that is about harm (harm statement) versus a row that is about preventing harm, defining a term, or describing a method.
- **Distinctive:** `unclear` is a valid recorded value (needs context/ruling) but not eligible for `organizing_capacity`; it is not silently coerced into one of the four concrete framings.

**Discussion.** The precondition was motivated by over-inclusion: under `value_present=yes AND clause_function=harm_occurring` (before framing), 11/56 `yes` rows survived but several were definition/method/risk-concept rows. After the full precondition was applied mechanically in the scratch diagnostic, organizing capacity became **yes=12, no=176, unclear=12** out of 200. The gate/schema mismatch found during execution mattered: the prompt allowed `unclear` but the schema/gate rejected it. The fix was to allow `unclear` as a valid enum value while flagging it as review-blocking (`framing is unclear (needs context or ruling); not eligible as organizing_capacity`). This preserved the signal without treating it as an invalid type.

## 4. Context window is mandatory, not a fallback for unclear rows

**Session wording (user):** "im not sure we only want this when unclear/needs bridge. didnt you say the agent might have been guessing whenever context was insuffient but allowed?"

**Session wording (user):** "I'm not sure what the language should be. But it seems like in terms of keeping the agent from guessing, we should always have a sentence on either side. It should not be a choice. One sentence. Never is enough for context."

**Session wording (user):** "too little context"

- **Extended:** Extends the v5.1 framing/clause/axis judgement rule from “give context when needed” to a mandatory input contract.
- **Accomplished:** Made surrounding context a default requirement for every framing/clause/axis judgement, with boundary handling (`NONE` when a side is absent).
- **Enabled the model to represent:** The difference between an ungrounded but confident classification and a classification supported by the target’s local role in its paragraph.
- **Distinctive:** `unclear`/`needs_bridge` is the result when context is absent or insufficient, not the trigger for fetching context.

**Discussion.** The initial hypothesis was wrong in a useful way. A word-count proxy was tested first: only 1 of 16 framing disagreements was under 8 words, and 9 of 10 short non-empty rows agreed. That showed length was a poor proxy. The direct test was then run on the 10 non-empty disagreement rows with the same two-run framing design, changing only the input to include `CONTEXT_BEFORE`/`CONTEXT_AFTER`: agreement rose from 0/10 (by selection) to 9/10. The remaining disagreement was `INV-V51-REP-005` (`unclear` vs `remedy_goal`, a side-event list item/title). This supported the user’s correction: missing context can produce confident guesses, not only `unclear` outputs. The packaged rule became: at least one sentence (or equivalent paragraph/list item) before and one after the target when present; a target sentence is never judged alone; first/last-sentence boundaries use the available side and mark the missing side `NONE`.

## 5. Batching is a generic contract, not ad hoc caution

**Session wording (user):** "do we need batching as some kind of generic default behavior whenever inputs or outputs are judged to be too big?"

**Session wording (user):** "yes"

- **Extended:** Extends the v5 “no compression”/traceability discipline into execution mechanics for large reads, judgements, and merges.
- **Accomplished:** Defined `batch_contract` once in SKILL core rules and referenced it by name from prompts/module.
- **Enabled the model to represent:** A large job as a sequence of count-checked, key-stable batches rather than one fragile whole.
- **Distinctive:** The merge rule forbids regenerating an artefact from a base that lacks earlier outputs; every merge is keyed and count-checked.

**Discussion.** The session supplied the failure mode. A 36-row/166-row judgement was workable as a single unit, but a single timeout/bad row would have lost the whole batch. The concrete error: a rebuild dropped 34 polarity answers and inflated the gate to 72 spurious failures before it was caught. The packaged contract fixed the shape of the work:

| Contract element | Rule |
|---|---|
| Trigger | >25 judgement rows, >20,000-char source read (paragraph-aligned chunk), >2 minutes expected, or one timeout already occurred |
| Stable key | `inventory_id` for rows; file + character offset for reads |
| Check | rows/chunks in = rows/chunks out before continuing |
| Merge | apply only new fields to latest verified artefact; never regenerate from a base lacking earlier outputs; count-check after every merge |
| Progress | checkpoint batch `n of N` so a stall appears as a missing batch |

This made “batching” testable. It also explained why the earlier “framing applied=0; unresolved=16; already-set=150” result was a diagnostic signal, not success: the base already carried framing values, so the merge condition had to be checked against actual state.

## 6. Axis judgement uses the same context/agreement pattern and carries a borderline-driver check

**Session wording (user):** "can you rerun the rules and see if you can classify them now with extra context"

**Session wording (user):** "the assignment is good for now but Would we now expect these to have been fine because of additional standard context? i aM MORE CONcerned with the skill than with processing these now"

- **Extended:** Extends the framing/clause judgement pattern to `axis`, and extends the capacity precondition with an explicit driver-vs-harm check.
- **Accomplished:** Packaged `prompts/v51-axis-subagent.md` (mandatory context window, two-run agreement, SKILL 2b axis enum) and required `harm_statement_check`.
- **Enabled the model to represent:** A row whose primary axis is classifiable while still being flagged as a borderline risk-driver/mechanism rather than a harm occurrence.
- **Distinctive:** Context is expected to improve both inclusion and exclusion: better classification agreement, and clearer rejection of borderline driver rows.

**Discussion.** The 8-row axis diagnostic (with context) agreed 8/8 (`target=6, mechanism=2`). The important result was not only agreement: `INV-V51-SND-058` (“The steady growth of disaster risk, including the increase of people and assets exposure…”) and `INV-V51-SCI-002` (“Rapid demographic changes… are believed to lead to increased exposure and vulnerability…”) were both flagged `harm_statement_check=borderline_driver` by both runs. With context, SND-058 reads as preparedness rationale and SCI-002 as a causal driver statement. This confirmed the user’s skill concern: standard context should make rows “fine” when classifiable, but should also make borderline driver rows visibly non-fine. The packaged skill rule therefore requires axis judgements to record `harm_statement_check=pass|borderline_driver|unclear`; `borderline_driver` cannot be silently kept as `organizing_capacity=yes`.

## 7. Mechanical normalization exposes drift; the gate should make drift visible

**Checkpoint summary (execution finding):** Mechanical organizing-capacity derivation on the scratch inventory yielded `yes=12, no=176, unclear=12` (200 rows), exposing 53 precondition failures and downstream disposition/axis drift.

- **Extended:** Extends “gate as contract” from field presence to cross-field consistency.
- **Accomplished:** Used a deterministic normalization to reveal where scanner-assigned `organizing_capacity`/disposition/axis no longer matched the packaged precondition.
- **Enabled the model to represent:** Over-inclusion as a mechanical count (12/200 pass the full precondition) and drift as specific gate failures (missing axis, no/unclear rows still marked candidate_grouping, empty excerpt rows still candidate_leaf/grouping).
- **Distinctive:** The cleanup was mechanical and count-checked; ambiguous semantic fixes (axis assignment, borderline-driver rulings) were left for review.

**Discussion.** The normalization/cleanup sequence on `%TEMP%\v51-inventory` made the state inspectable:

| Step (scratch, temp only) | Result |
|---|---|
| Context merge into latest verified artefact | 200→200; 6 empty-excerpt framing rows set `unclear` by rule; 9 context-agreed applied; 1 unresolved (`INV-V51-REP-005`) |
| Gate after context merge (`gate7`) | 67 failures: 53 capacity precondition + 9 framing unclear + 1 framing missing + 4 unresolved clause |
| Mechanical oc normalization (`inventory.normalized.json`) | `yes=12, no=176, unclear=12`; exposed disposition/axis drift |
| Disposition/axis cleanup (correct field: `disposition`) | 200→200; demoted grouping->leaf 44 |
| Empty-excerpt => `needs_bridge` | 200→200; fixed 23; demoted 1 yes (`INV-V51-A15-004`) |
| User rulings applied | `SND-001`=`harm_prevention_aim`, `REP-001`=`harm_prevention_aim`, `REP-005`=`remedy_goal` (each 200→200) |
| Gate after rulings (`gate12`) | 17 failures: 8 yes-missing-axis + 9 framing-unclear (review) |

A concrete drift catch: `INV-V51-A15-004` had an empty excerpt but had passed the mechanical yes path; the empty-excerpt `needs_bridge` rule demoted it. Another: cleanup initially updated `candidate_grouping` but gate checked `disposition`, which was caught by the mismatch between direct JSON inspection and gate output. This is exactly the kind of error the batch/merge contract is meant to surface.

## Implementation decisions and executions (record)

**Execution record (skill files changed in this session, vault edits via edit/write tools):**

- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/SKILL.md` — added `batch_contract`; added `framing` `unclear`; added mandatory context window; added axis-judgement / `harm_statement_check` reference.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/02a-clause-classifier.md` — added context rule, axis judgement section, batching/merge rule.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/02-domain-enumerator.md` — v5.1 excerpt/source_file/verbatim requirements (packaged earlier in session; see checkpoint).
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/prompts/v51-scan-subagent.md` — v5.1 scan prompt (verbatim + organizing_capacity + clause/framing fields).
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/prompts/v51-polarity-subagent.md` — fixed clause_function judgement prompt (two-run agreement).
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/prompts/v51-framing-subagent.md` — mandatory CONTEXT_BEFORE/AFTER; `NONE` at boundaries; target-only judgement.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/prompts/v51-axis-subagent.md` — new; fixed axis prompt, SKILL 2b axis enum, `harm_statement_check`.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/check-proposals.ps1` — `-SourceDir` verbatim check; v5.1 organizing_capacity/clause_function/framing enforcement; `unclear` framing accepted as review-blocking.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/classify-lexical-flags.ps1` — lexicon authority / mechanical flags (referenced; lexicon authority rule packaged in SKILL).
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/ledger-schema.json` — v5.1 fields; framing enum includes `unclear`.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md` — recorded batch contract, context-window rule, axis judgement packaging.

**Execution record (scratch/temp artifacts, not main ledger):**

- `%TEMP%\risk02\ros-03-v51\` — v5.1 scan outputs (`sendai.v51.json`, `a2015.v51.json`, `health.v51.json`, `science.v51.json`, `report.v51.json`).
- `%TEMP%\v51-inventory\inventory.v51.json` — 200 rows; 23 non-verbatim excerpts emptied + `needs_bridge`.
- `%TEMP%\v51-inventory\inventory.flags5.json` / `inventory.merged.json` / `inventory.framed*.json` — intermediate merge states (dropped-polarity rebuild caught and corrected).
- `%TEMP%\v51-polarity\runA.json`, `runB.json` — clause_function two-run outputs (34/36 agreement; 2 disagreements).
- `%TEMP%\v51-framing\framingA.json`, `framingB.json` — framing two-run outputs (150/166 agreement; 16 disagreements before context test).
- `%TEMP%\v51-context\disagreement-context.json`, `contextA.json`, `contextB.json` — 10-row context test; 9/10 agreement after mandatory context.
- `%TEMP%\v51-axis\axis-input.json`, `axisA.json`, `axisB.json` — 8-row axis diagnostic (8/8 agreement; 2 borderline_driver; ad-hoc enum drift noted).
- `%TEMP%\v51-inventory\inventory.context-merged.json` / `cleaned4.json` / `cleaned7.json` / `gate12.ledger.json` — latest scratch working state (gate 17 failures: 8 missing axis + 9 framing unclear review).

**Execution record (main ledger / pipeline state):**

- Main baseline kept untouched: `copilot/runs/harm_pipeline_runs/hovoc-v5-risk-council-20261216-3a9d.ledger.json` (no v5.1 rows merged).
- Run state: stage 02, G-P0 blocked (ros-01 Maskrey 2011 unobtainable; ros-02 UNDRR/ISC Hazard Definition and Classification Review 2020, Hazard Information Profiles 2021, Stanke Appendix 1 deferred). No partial-coverage waiver recorded.
- User rulings applied in scratch: `INV-V51-SND-001` clause_function=`harm_prevention_aim`; `INV-V51-REP-001` clause_function=`harm_prevention_aim`; `INV-V51-REP-005` framing=`remedy_goal`.

## Open items arising from these notes

- **Full-context rerun needed for trustworthiness.** The 10-row framing context test (0/10 -> 9/10) and 8-row axis context test (8/8, with 2 borderline_driver flags) show context changes outcomes; the existing 166-row framing pass and earlier axis assignments remain under-specified until rerun with the mandatory context window in `batch_contract` batches (25 rows, two runs, count-checked merge).
- **Unresolved review rows (scratch gate):** 9 framing-unclear rows (6 empty-excerpt `needs_bridge`; 3 text rows `INV-V51-A15-009`, `INV-V51-HLT-001`, `INV-V51-A15-055`) and 8 yes-missing-axis rows (`SND-003/006/013/019/058`, `A15-024/026`, `SCI-002`) need ruling/axis assignment; `SND-058` and `SCI-002` require explicit borderline-driver decision.
- **`containment_axis` vs `axis` enum drift.** Legacy gate enum (`target|bearer|consequence|mechanism|other`) differs from SKILL 2b axis enum (`target|mechanism|bearer_scope|culpability|norm_source|process|other`); reconcile before relying on axis across old/new rows.
- **G-P0 blocked on main run.** ros-01 Maskrey 2011 and ros-02 UNDRR/ISC 2020 + HIPS 2021 + Stanke Appendix 1 remain deferred; record explicit partial-coverage waiver or obtain sources before stage 03.
- **Promote scratch rules into full v5.1 rerun decision.** Decide whether to rerun ros-03 end-to-end under v5.1 (new scans with context-window judgements) and only then compare/port against baseline; do not merge scratch rows into main ledger.
- **Package axis-enum consistency check.** The ad-hoc axis diagnostic used a non-SKILL enum; add a small gate/check or prompt lint so subagent outputs cannot silently use a drifted axis enum.
- **Decisions not yet logged.** The clause/framing/axis/context/batching/gate decisions in this note are design-note realizations only; log in [[00_Admin_and_Decisions/Decisions_Log.md]] when promoted.