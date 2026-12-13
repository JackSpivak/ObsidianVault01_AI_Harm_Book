---
type: session
status: developing
tags: [handoff, ontology/pipeline, pipeline/deliberation, pipeline/hierarchy, pipeline/ledger]
aliases: [Deliberation Stage Handoff, 02b Deliberation Handoff, 03b Hierarchy Handoff, Dialogue Rounds Handoff]
created: 2026-12-09 7:05 PM
updated: 2026-12-12
workstream: Harm Ontology / v0.03.01 / pipeline deliberation (02b), critique (03a) and hierarchy (03b)
parent_handoff: "[[Handoff - Harm Ontology]]"
parallel_handoff: "[[Handoff - Catalog Partitioning and Run Outputs]]"
latest_session: "[[2026-12-11 Dialog Mechanics Decisions and Engagement Gate Session]]"
---

# Handoff — Deliberation, Critique and Hierarchy Stages

> **Token superseded (v5, 2026-12-12).** `editorialUpperClass` is the v3/v4 name; the v5 schema permits only `editorialBroaderHarmCategory`, and no ledger carries the old value. Where this note says `editorialUpperClass`, read the v5 token. See `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md`, Edit 2.

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

**The question this workstream has to answer:** can the pipeline build a hierarchy that is *evidenced* rather than invented, and can the ledger distinguish what a council asserted from what an editor wrote? The stages now exist and have run once. The open question is no longer whether placement is possible; it is whether the record can prove who did the placing.

## Status

- **02b deliberation — implemented and run.** Phase 1 turn rules (every seated member speaks once in round 1, ≥50-word opening, ≥100-word responsive, cap 3 engagement turns per member with seeded reassignment), turn-record fields, gates G-D9 to G-D12, `scripts/check-deliberation.ps1`, 11 regression cases. `grounded_in` and `reassigned_from` are now in the schema, the exporter allowlist and the module's field list.
- **03a critique — implemented and run.** `modules/03a-critic.md`, gates G-C1 to G-C10, `scripts/check-critiques.ps1`, 26 cases. A pass with no null prints REVIEW, not a gate.
- **03 Phase C realisation — implemented and run.** Phase C is the sole writer of `realised_by` and `last_changed_pass`; the 03 ↔ 03a loop terminates when a pass yields no `new_leaf`, `split` or `absorb`.
- **03b hierarchy — implemented and run once.** `modules/03b-hierarchy.md`; G-H2, G-H3, G-H5 and G-H6 mechanical through `scripts/run-03b-gates.ps1`; 14 cases. G-H1 (order) and G-H4 (editorial guards) remain manual, and G-H4 is vacuous while no node is flagged `editorialUpperClass`. G-H5 is new: an attested parent must cite a roster `source_member_id` and a non-empty `source_text`. `source_member_id` is a ledger-only field in the schema and the exporter allowlist.
- **Run evidence:** `copilot/runs/harm_pipeline_runs/ancient-council__2026-12-12-engagement-test-s1.ledger.json` — 26 concepts (24 leaves + 2 genera), 5 critique passes, 29 critiques, 6 dissents, all critic gates green. Hierarchy: AC-25 particular injustice → AC-02, AC-24 (NE V, R-01); AC-26 disease of the soul → AC-08, AC-09 (Gorgias 477e-478b, R-04). 4 placed, 22 top-level with written containment tests. `completed_stages` through `03b-hierarchy`; `active_stage: 04-metadata-populator`.
- **Export:** the live ledger fails coverage on 27 pre-existing unmapped keys and writes no TTL. On a copy stripped of `_note`, `reoffer_schedule`, `engagement_note` and `origin_inventory_id`: coverage passes, 763 triples, 4 `skos:broader`, 2 `skos:narrower`, 22 `ho:topConceptJustification`.
- **Docs:** design note §1/§3 (first-run record, hint gap, drift lesson, issue register), `Decisions_Log` rows for 2026-12-12 (attested-only hierarchy, G-H5 mechanical, field-landing rule), spec `populated_by` corrected so placement belongs to 03b.

## Where we are

- **"Attested" is a claim about the text, not about the council.** The two genera were created by the assistant in 03b; no turn and no delta names them. They are attested because Aristotle and Plato name the groupings, which is why neither carries `node_type: editorialUpperClass` — that flag means *no tradition names this*, not *an editor made the node*. The honest formula is **council-attested in text, editor-asserted in the graph**, and the ledger cannot currently express the difference between those two clauses.
- **The pair is asymmetric and the ledger hides it.** R-04's turn opens on disorder in the parts of the soul (D-004 → AC-09), so AC-26 completes a line the member actually opened. R-01's only turn is about habituation (D-001 → AC-01) and never mentions justice, so AC-25 rests on the corpus alone. Both export identically, both pass G-H5.
- **Every label in the catalog is model-written.** 22 of 24 leaves reuse a stage-02 label verbatim; AC-02 and AC-24 were renamed at CR-002's split; AC-25 and AC-26 were written outright. No human authored a `prefLabel`, and nothing records which route a label took.
- **No primary text was read during the run.** `source_text` holds citation strings, not excerpts, so labels and locators came from model knowledge. The grouping was not novel — [[CP-01 Civic injustice]] already said "distributive, corrective, and legal injustice", cited to NE V — but the split was grounded in memory rather than in that verifiable vault antecedent.
- **The hint channel has never run.** `raw_inventory` carries no `candidate_parent_hints`, so G-H2 passes vacuously (0 hints, 0 adopted, 0 rejected). Stage 02 predates the field. The path is exercised only by fixtures.
- **The gates measure records, not judgement.** G-H5 cannot tell a cited passage from a fabricated one; G-C7 cannot tell the right quote from a located one; G-C9 checks ids, not whether a rename was the one the critique asked for.
- **Nothing in this run is council output.** 02b turns, 03a critiques, dissents, realisation edits, the two genera and their justifications were all written by the assistant under the rules. `engagement_note` says so for 02b/03a, but it was written before 03b and stops one stage short.

## Pending (proposed, not decided)

1. **Amend `engagement_note`** to name AC-25, AC-26 and the two relabels as assistant-written in 03b, and to state that `source_member_id` records the text a grouping is attributed to, not a member who proposed the node. Cheap; closes a real misreading.
2. **Add `origin_kind`** to the concept schema (`member_delta` | `critic_split` | `editor_03b`), populated by 03, 03a and 03b, and checked against `candidate_deltas`. This is the structural fix for the same gap.
3. **Let `split_into` carry the full proposed label**, so a realised `prefLabel` can be compared against what the critique asked for. Also decide whether the 10-word `skos:prefLabel` cap should fail rather than warn.
4. **P7 locus axis.** Blocks every suggested/editorial node. Decide whether the containment test names mechanism, locus or remedy.
5. **Capture hints on the next stage-02 run**, or the hint channel stays untested end to end.
6. **The 27 coverage keys.** `_note`, `reoffer_schedule`, `engagement_note`, plus `origin_inventory_id` on 24 concepts. `ho:RawInventoryItem` exists, so mapping is possible instead of allowlisting.
7. **`origin_inventory_id` misalignment.** AC-24 duplicates `INV-R01-02`; AC-25/AC-26 carry none; both genera use `status: enumerated_unmerged` for want of a structural status value.
8. **The 15 templated `neighbor_notes`** (AC-05, AC-07, AC-10–AC-18, AC-20–AC-23) are 31 words against a 40-word floor. Stage 04's first task.
9. **Mechanise G-H1**, and decide whether G-H4 can be implemented before any editorial node exists.

## Next step

Run **stage 04** on `engagement-test-s1`: populate the properties the spec assigns to `04-metadata-populator`, starting with the 15 underflow `neighbor_notes` and whatever `missing_required_property` warnings the export report names. Decide items 1–2 first if provenance precedes prose, since both touch the concept schema and would otherwise force a second pass over every record.

Do not run stage 05 to a vault artifact until item 6 is decided; coverage failure means no TTL is written and only the report survives.

## Cautions

- **Do not call an attested genus "council-asserted".** Attested means the tradition names the grouping; it does not mean a seated member proposed the node. Say which one the record shows.
- **Do not read `editorialUpperClass` as "an editor made this".** The flag answers "does any tradition name this grouping", nothing else. An editor-made node over an attested grouping carries no flag at all.
- **Do not add a ledger field without landing it in the schema, the exporter allowlist and the module in one edit.** `turns[].grounded_in` was written by the deliberation pass and registered nowhere; eleven turns failed coverage on a field no document named.
- **Do not treat a green G-H2 as hint evidence.** Zero hints passes. Fixtures are the only exercise the channel has had.
- **Do not let `split_into` phrases stand in for labels.** A rename currently has no stored proposal, so a misleading label passes every gate.
- **Do not edit the run ledger to fix a provenance statement.** Extend `engagement_note` by decision, and record the decision; silent patches to a test artifact destroy the thing being tested.
- **Do not present assistant-written text as council output.** Every critique, dissent, genus and justification in this run is model-generated under the rules; it verifies the gates and the loop, not council behaviour.
- **Do not let the flag do work the schema should do.** If a reader has to infer authorship from prose, the field is missing.

## Read first

1. [[Design Note - Dialog and Enumeration Mechanics (decided)]] — §1 admission of upper classes, §3 hierarchy stage and hint channel, §6 open items, issue register I-01 to I-08.
2. [[2026-12-11 Dialog Mechanics Decisions and Engagement Gate Session]] — the full record: 02b, 03a, 03 Phase C, the 03b run, the provenance challenge, and what the session did not establish.
3. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/03b-hierarchy.md` — stage contract, gates, entry point.
4. `modules/02b-deliberator.md`, `modules/03a-critic.md`, `modules/03-perspective-iterator.md` — the stages that feed and follow 03b.
5. `scripts/run-03b-gates.ps1`, `check-hierarchy.ps1`, `check-hint-accounting.ps1`, `check-critiques.ps1`, `check-deliberation.ps1` — the mechanical gates.
6. `scripts/tests/README.md` — how to run the three suites (14 + 11 + 26 cases) and what they cannot prove.
7. `schemas/ledger-schema.json` and `schemas/concept-property-spec.json` — field shapes and property ownership.
8. [[Decisions_Log]] — rows for 2026-12-11 (3B) and 2026-12-12 (attested-only hierarchy, G-H5 mechanical, field-landing rule).
9. [[CP-01 Civic injustice]] — the 2026-12-08 note that already made the distributive/corrective distinction; a verifiable antecedent the run bypassed.
10. `copilot/runs/harm_pipeline_runs/ancient-council__2026-12-12-engagement-test-s1.ledger.json` — AC-25 at line 2093, AC-26 at line 2125.

## Previous sessions

- [[2026-12-11 Dialog Mechanics Decisions and Engagement Gate Session]] — 02b Phase 1 and gates; 03a critic stage and G-C1 to G-C10; 03 Phase C realisation loop; 03b hierarchy with G-H5 mechanised; first attested hierarchy (AC-25, AC-26); provenance challenge on labels and authorship.
- [[2026-12-10 Deliberation Stage Implementation and P12-P13 Session]] — implemented 02b, schema and module updates; regenerated the D17 roster; ran 01-04 on `ancient-council__2026-12-10T0940Z__sa3f1`; confirmed P12/P13.
- [[2026-12-10 Enumeration and Dialog Rules Review Session]] — review only; wrote the enumeration/dialog rules design note; found no upward move in the rule vocabulary and three capabilities dropped from the Setup.
- Opened 2026-12-09 from the design note, after a review found P3-P6 unowned by either handoff.
