---
type: session
status: developing
tags: [handoff, ontology/pipeline, pipeline/deliberation, pipeline/ledger]
aliases: [Deliberation Stage Handoff, 02b Deliberation Handoff, Dialogue Rounds Handoff]
created: 2026-12-09 7:05 PM
updated: 2026-12-11
workstream: Harm Ontology / v0.03.01 / pipeline deliberation (P2 turn-taking - P6) and hierarchy gap
parent_handoff: "[[Handoff - Harm Ontology]]"
parallel_handoff: "[[Handoff - Catalog Partitioning and Run Outputs]]"
latest_session: "[[2026-12-10 Enumeration and Dialog Rules Review Session]]"
---

# Handoff â€” Deliberation Stage

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

**The question this workstream has to answer:** V4 can now instantiate a calibrated persona, but there is no stage in which personas argue. What is the minimum structure that makes council deliberation path-dependent, inspectable and replayable â€” such that two runs with the same members and the same question can differ, and a reader can say *where* they differed and why?

## Status

- **Implemented (D17/D18):** the persona half. Stage 01 is a rejection gate on measurable budgets, `centroid_note` is required per member, and the roster is rendered verbatim. Personas are instruments, not captions.
- **Implemented 2026-12-10 (deliberation contract D4/D5/D7/D8/P14/P15/P2):** `modules/02b-deliberator.md` added; ledger schema extended with `run_seed`, `deliberation_mode`, `trajectory_hash`, `turns[]`, `candidate_deltas[]` and D8 dissent fields (`active_stage` includes `02b-deliberator`; top-level 16 / roster 8 / dissent 10; required unchanged). `SKILL.md` and modules 01/02/03 updated (02 discovery-only, 02b deliberation, 03 synthesis + P14 consumption + P4 node-critique uptake + D8). Turn record is the utterance (no debate-then-summarize); 02b does not write `concepts`.
- **Run evidence (2026-12-10):** `copilot/runs/harm_pipeline_runs/ancient-council__2026-12-10T0940Z__sa3f1.ledger.json` (D17-passing regenerated roster, 11 members, seed `a3f1`, deep) advanced 01->02->02b->03->04 (`active_stage=05-exporter`). 02b: 6 turns, 2 rounds, 6 candidate_deltas, 2 dissents, `trajectory_hash=fba0569c3e540b93223e8297ca443dba5d102d316d3989d934f9e4d5ab2ea156`. 03: 21 concepts, all 6 deltas adopted (P14 satisfied), both dissents preserved with reasons. 04: 21/21 `metadata_complete`. Stage 05 not run.
- **Not yet done:** test 9(a) (same roster/question, two seeds, compare `trajectory_hash` / move distribution / deltas / tree shape) - needs a post-02/pre-02b fork with a different `run_seed`. Stage 05 export not run (P10/P11 open; def-base/partition amendments pending).
- **Blocking:** none of the deliberation decisions are open. Remaining work is 9(a) evidence and downstream export decisions (P10/P11, def-base alignment).
- **Review 2026-12-10 (evening), nothing changed or decided:** [[Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review)]] evaluates why the 12-10 run produced 21 concepts and **zero `broader` edges**. Finding: the deliberation and synthesis vocabularies have **no upward move** (consequences, delta types, moves, critique types and the saturation metric all add or split leaves), and V4 dropped three things the Setup had (upper-domain output, the locus-of-injury test, the merger's upper-class mechanism). See the session note [[2026-12-10 Enumeration and Dialog Rules Review Session]].
- **Test 9(a) is half done:** the fork `copilot/runs/harm_pipeline_runs/ancient-council__2026-12-10T0959Z__s7c2e.ledger.json` (seed `7c2e`) has run 02b (hash `88c31312…`, speakers R-01/02/03/08/09, 3 new_leaf + 2 split + 1 absorb) and differs from `a3f1` at move and delta level. **It has not run stage 03**, so tree shape is untested. R-05 and R-11 spoke in neither seed.

## Where we are

- **V4's substitute is not deliberation.** Module 02 names a "Turn 1 / Turn 2" label inside its own pass and module 03 says "ask rival traditions what harm mechanisms each leaf misses". Both produce claims side by side; neither requires a speaker to name a claim, restate it in its strongest form, and answer *that*. The observed result is comprehensive in count and thin in friction: leaves compared as objects, not claims tested under pressure.
- **Why structure, not encouragement.** The original design's mechanisms were not decoration â€” randomized entry, friction-driven floor passing, a fixed analytical-move menu with no-repeat, one turn per member per round, and peripheral-thread latching. Each removed one path dependency: who frames first, which claim gets answered, what kind of move is made, and what part of a prior turn is latched onto. "Encourage diversity" removes none of them. This is the same argument D17 made about "substantive": an untestable adjective is an absent rule.
- **The turn log is the deliberation, not its transcript.** No debate is performed in chat and then summarised into the ledger. A turn is produced as a record: read the prior turn record (and the open objections it carries), write the next turn record. Anything said only in chat is not in the artifact and therefore did not happen. This is D18's no-compression rule applied to dialogue: a stage that debates first and logs after has compressed its own output.
- **Dialogue is not the artifact.** The output of deliberation is not a transcript and not prose. It is (a) a turn log with one entry per contribution, (b) **candidate deltas** â€” proposed new leaves, splits, absorptions, rejections â€” each traceable to the turn that produced it, and (c) dissents. The tree is still built by synthesis. A deliberation stage that writes concepts has re-created the premature-synthesis defect it was introduced to fix.
- **The seed resolves the reproducibility tension, and only if it is logged.** The artifact is deterministic (D15's principle); the path varies by seed. `run_seed` is assigned once at stage 01, stored in the ledger, never re-derived from the clock at export â€” the same rule P11 imposes on `run_id`, and the two must agree on what a seed is (P11 wants `<seed4>` in the filename; this note wants the same four characters in `ledger.run_seed`). Every stochastic choice is a pure function of `(run_seed, round, roster_index)`, and the *choice is logged*, not just the seed, so any recorded turn is replayable without re-simulating.
- **D18 already assumed this stage.** `ho:dissentingMember` joins a dissent to a member by identity rather than tradition string, which is only usable if every turn and every dissent carries a `member_id`. Deliberation must emit `member_id` on every turn, and `member_ids` on every dissent, from the first version. Retrofitting identity joins into a turn log is the same defect that D18 removed from the roster.
- **The rival graph has a consumer waiting and none using it.** D17 requires every member's Blind Spots to name a specific roster rival; D18 mints `ho:clashesWith` to record it. Nothing reads that edge today â€” it is decorative until a floor-passing rule selects the next speaker by friction. That is P15 below, and it is the cheapest structural gain available: the graph is already being generated.
- **The missing half of P5's gate.** The design note's gate says synthesis may not run until deliberation produced a valid round. It does not say synthesis must *use* it. Without a consumption rule, 02b is theatre: 03 can pass the precondition and still build the tree from the first inventory. This is P14, and it is the difference between a gate and a formality.
- **Cost, stated plainly.** Eleven members Ã— two rounds Ã— one turn each â‰ˆ 22 turn records at roughly 100â€“150 words each (target claim, steelman, latched premise, anti-centroid entry, response, consequence) â€” roughly 2,200â€“3,300 words of structured records per two-round pass, plus deltas and dissents. No transcript is held in context; context carries the open objections and the latest turn records, not the whole history. This is still a real increase over the current one-pass run, which is why `deliberation_mode` localises the cost (`none` / `single-round` / `deep`) and a `none` run must record its reason.

## Decisions accepted (2026-12-10, author accepted recommendations)

**D4 â€” Where deliberation lives: new `02b-deliberator`. â€” ACCEPTED.**
A new `02b-deliberator` stage, not a re-scoped `03`. Renumbering 03/04/05 would edit the `active_stage` enum, every `completed_stages` array in existing ledgers, the exporter's stage map, SKILL ordering, and every note that cites "stage 03". The letter costs nothing operationally â€” `active_stage` is a string with no sort dependency, and `run_id` sorts by timestamp, not stage. The module states that `b` marks insertion order, not subordination. Enum value is `02b-deliberator` (string; exporter maps it explicitly).

**D5 â€” Seed and trajectory. â€” ACCEPTED.**
`run_seed` is 4 lowercase hex chars, assigned once at stage 01, stored in the ledger, and reused as P11's `<seed4>` (filename and ledger must agree). Every structural choice (opening speaker, move, next speaker) is logged and derived from `(run_seed, round, roster_index)`; the model may override a seeded choice only on the record, with `override_reason`. `trajectory_hash` is SHA-256 over the canonical turn log only (fixed field order, no whitespace, member ids not names) â€” not the tree, not dissents â€” so a changed tree does not read as a changed path. This is D15's determinism rule applied to a path instead of a file.

**D7 â€” Minimum viable deliberation quorum. â€” ACCEPTED, thresholds invented.**
A round is valid only if it has â‰¥3 turns, each with `target_turn_id`, a steelman naming the strongest premise the target would accept, a move not used by the immediately preceding turn, and a `consequence`; a pass is valid only at â‰¥2 consecutive valid rounds; dissents â‰¥2 or an explicit none-with-rationale. Rationale: a one-line "I disagree with R-03" fails the steelman test by construction, which is the failure mode D7 exists to prevent; two rounds because a single round cannot show a claim answered and then revised. **The 3-turn and 2-dissent floors are invented here, not inherited from [[Council of Experts Setup]] â€” the module must say so**, exactly as module 01 labels its 15-word bullet floor.

**D8 â€” Dissent ownership. â€” ACCEPTED.**
02b produces `dissents[]`; 03 consumes them as candidate splits and records a rejection reason for each it does not adopt; 04 preserves the surviving ones in the concept record; 05 exports them with `ho:dissentingMember`. One producer, one owner per stage of the field's life.

**P14 â€” The consumption gate. â€” ACCEPTED.**
Synthesis must dispose of every `candidate_delta` from 02b in the same pass: `adopted`, `rejected` with a reason, or `merged_into` another delta. A delta with no disposition is a hole and the pass fails. Deferral is not a disposition â€” "deferred" is how candidate notes disappear. This turns P5's precondition into a join between the two stages rather than a formality.

**P15 â€” Floor passing on the rival graph. â€” ACCEPTED.**
The next speaker is selected by rule, not invitation: not the previous speaker; either the `ho:clashesWith` target of the previous speaker, or the holder of an unresolved objection named by `turn_id`; ties by `seeded_choice`. The model may override with `override_reason` logged. This makes the rival edge D17/D18 builds do structural work, and it answers the design note's open question (*model-selected or rule-selected floor passing*) by splitting the difference: rule proposes, model may decline on the record. If the rival has already spoken, the unresolved-objection arm takes over rather than allowing a repeat speaker.

**P2, turn-taking half. â€” ACCEPTED.**
Each turn records `anti_centroid_entry`: the most obvious opening for the speaker's tradition on this claim, plus the secondary principle, diagnostic or textual case actually used instead, and the choice must be a different *entry*, not different phrasing. Same construction as `centroid_note` â€” a sentence another member would reject. Stored on the turn, not on the persona, because the centroid is claim-specific.

**Boundary of this decision set.** These settle the deliberation stage. They do not settle P10â€“P13 (run artifacts, `run_id`, namespace partition, local names), which remain with [[Handoff - Catalog Partitioning and Run Outputs]], and they do not settle P9 (metadata narrative properties, blocked on the classify-respond question).

## Draft contract for `02b-deliberator`

Ready to be written as the module â€” D4, D5 and D7 are accepted. Rigour follows module 01: every rule is either mechanically checkable or names the sentence it demands. The one addition since drafting: the turn record is the utterance, so `response` is a short argument (2â€“4 sentences) ending in a consequence, not a speech.

- **Input:** `roster`, `raw_inventory`, `concepts` (read-only), `run_seed`, `deliberation_mode`.
- **Output:** `trajectory_log` (append-only `turns[]`), `candidate_deltas[]`, `dissents[]`, `saturation_notes`, `trajectory_hash`. No writes to `concepts`.
- **Turn record:** `turn_id`, `round`, `speaker_member_id`, `move`, `target_turn_id`, `target_speaker_member_id`, `target_claim`, `steelman`, `latched_premise`, `anti_centroid_entry`, `response`, `consequence {type, ref}`, `override_reason` (nullable).
- **Move menu (fixed, extendable):** epistemic flaw Â· historical/textual case Â· domain analogy Â· edge-case stress test Â· taxonomic split. No turn may reuse the immediately preceding move.
- **Latching:** the responder names one *peripheral* premise from the target turn â€” a metaphor, a causal assumption, an unstated scope limit â€” and pivots on that, not on the thesis. A `latched_premise` that restates `target_claim` is invalid.
- **Consequence:** every turn ends in one of `new_leaf`, `split`, `absorb`, `no_change` with a stop-condition, or `dissent`. There is no fifth outcome; "interesting discussion" is not one.
- **Modes:** `none` (recorded with a reason, 03 runs as today) Â· `single-round` Â· `deep` (â‰¥2 rounds, may iterate until no new delta). The mode is in the ledger so a fast coverage run is distinguishable from a generative one, not silently cheaper.

**Gate table (draft):**

| Gate | Test | Fail means |
|---|---|---|
| G-D1 uptake | every non-opening turn has `target_turn_id` + steelman naming a premise the target would accept | parallel reporting |
| G-D2 no-repeat | no turn reuses the immediately preceding move | one rhetorical habit, one pass |
| G-D3 latching | `latched_premise` is not a paraphrase of `target_claim` | thesis-on-thesis debate |
| G-D4 anti-centroid | `anti_centroid_entry` names the banned opening *and* the entry used | first-thought centroid |
| G-D5 quorum | â‰¥2 consecutive valid rounds; â‰¥3 valid turns each | ceremonial cross-examination |
| G-D6 consumption (P14) | every delta has a disposition in 03 | 02b is theatre |
| G-D7 dissent | â‰¥2 dissents, or an explicit none-with-rationale | cheap convergence |
| G-D8 replay | `trajectory_hash` present; same seed reproduces move types, not text | unreproducible divergence |

Two thresholds are **invented here, not inherited**, and must be labelled as such in the module the way module 01 labels its 15-word bullet floor: the â‰¥3-turns-per-round floor and the â‰¥2-dissents floor. The design note states the mechanisms and leaves both numbers open (D7).

## Next step

Steps 1-4 implemented 2026-12-10 (see [[2026-12-10 Deliberation Stage Implementation and P12-P13 Session]]). Remaining:

0. **The author's four calls (from the 12-10 review; nothing decided).** (a) Does the catalog admit **"suggested"** classes (consistent with, not entailed by, the traditions) and under what flag, with attested and entailed as the other admissible rungs? (b) Is abstraction a **defect** (Anti-Reductionist rule) or a **second duty** beside concreteness? (c) Which stage owns hierarchy: 02b, a restored merger, or 03 (P7 options)? (d) Should **participation**, not only turn count, be part of the quorum? These precede any module edit; none is logged.
1. **Finish test 9(a):** the fork `ancient-council__2026-12-10T0959Z__s7c2e.ledger.json` has run 02b (differs from `a3f1` at move and delta level). Run **stage 03 on it** and compare tree shape with `a3f1` (21 concepts, 0 `broader`). Do not run on a D17-failing roster.
2. **Cheap diagnostics, no rule change** (design note section 8): T1 tag the 23 inventory items and 21 concepts genus-like or species-like and note any class term in `source_text`; T2 group concepts by victim scope (14 of 23 inventory items across all 11 traditions already carry civic/political/institutional/social); T6 dry-run `scripts/export-ttl.ps1` on a **copy** of a 12-10 ledger into a temp dir to confirm the predicted coverage-gate failure.
3. **Before writing any hierarchy rule:** P7's containment test must name its **axis of classification** (mechanism, locus or remedy). As written (shared mechanism family, unit of analysis and posture) it could reject a locus genus such as harm to the polity. Also decide whether the locus-of-injury test returns to the distinction gate.
4. **Exporter housekeeping (belongs with stage 05 work):** `export-ttl.ps1` known-key lists predate the 02b fields; `node_type` for `ho:nodeType editorialUpperClass` is declared in `ho-def.ttl` but absent from the ledger schema, property spec and exporter; the shape check is warn-only.
2. **Stage 05 (prototype/conforming export):** decide P10/P11 (`run_id`/artifacts), settle `ho:` def base alignment (`https://w3id.org/ho/def#` vs `/hovoc/def#`), then amend `scripts/export-ttl.ps1` for P12/P13 + run-note contract and run export. Do not mint final category IRIs outside the confirmed P12/P13 form.
3. **Verify/restore adopt-A 2026-12-07 row** in [[Decisions_Log]] (blocking note carried from catalog handoff).

*Still open, not blocking:* whether the >=3-turn floor scales with roster size, whether a valid round may contain a recorded abstention, and whether the move menu is closed at five. The first two are D7 tuning after a real run; the third is extendable by module edit.

## Cautions

- **Do not let 02b write `concepts`.** Its outputs are deltas, dissents and a turn log; the tree belongs to synthesis. Concepts written under deliberation pressure are the premature-synthesis defect wearing a dialogue costume.
- **Do not debate first and log afterwards.** The turn record *is* the utterance: write the record, don't narrate the argument and then compress it. A transcript held in chat and summarised into `turns[]` is D18's compression defect at the dialogue level, and it pays 6,000 words to produce 22 records. Anything said only in chat is not in the artifact and did not happen.
- **Do not treat temperature as a move selector.** Randomness without the menu produces noise, not disciplined divergence; the menu and the no-repeat rule are the mechanism, the seed only chooses among constrained options.
- **Do not let "deferred" mean "dropped".** P14 disposes of every delta in the pass that received it.
- **Do not make deliberation optional by default.** P5's argument stands: optional generative mechanics disappear first, and a `deliberation_mode: none` run must carry its reason in the ledger, not in a chat.
- **Do not invent thresholds silently.** The 3-turn floor and 2-dissent floor are this note's, not [[Council of Experts Setup]]'s; say so wherever they are enforced.
- **Do not let the seed live only in the filename.** P11 puts `<seed4>` in `run_id`; this stage needs it in the ledger, because the file can be renamed and the path cannot be replayed from a name.
- **Do not run the two-seed test on a roster that fails D17.** A compressed roster has one available thought per member, so both seeds will converge and the test will indict the mechanics for the personas' failure.
- **Do not fold this work into the partition handoff.** They are independent, and the last attempt to carry both in one note dropped this one.

## Read first

1. [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] â€” Â§3 P2â€“P6, the full reasoning; Â§5 steps 3â€“5, the work this note owns.
2. [[2026-12-09 Persona Fidelity and Roster Completeness Session]] â€” D17/D18, and why an untestable adjective is an absent rule.
3. [[Handoff - Catalog Partitioning and Run Outputs]] â€” the parallel workstream; `run_seed` must agree with P11, and roster regeneration is this stage's test input.
4. [[Council of Experts Setup]] â€” the persona and engagement source; Stage 1 and Stage 4.
5. `council-of-experts first comprehensive run.md` â€” a run that had dialogue, for the target quality of a turn.
6. `council_of_experts_revised_design_chat.md` â€” the design conversation behind P3/P4.
7. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02-domain-enumerator.md` and `modules/03-perspective-iterator.md` â€” the two modules to change.
8. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/ledger-schema.json` â€” where `turns[]` goes.
9. [[ho-def.ttl]] â€” `ho:clashesWith`, `ho:dissentingMember`; the joins every turn and dissent must satisfy.

## Previous sessions

- [[2026-12-10 Enumeration and Dialog Rules Review Session]] - review only; wrote the enumeration/dialog rules design note; found no upward move in the rule vocabulary and three capabilities dropped from the Setup; no changes or decisions.
- [[2026-12-10 Deliberation Stage Implementation and P12-P13 Session]] - implemented 02b/schema/module updates; regenerated D17 roster; ran 01-04 on ancient-council__2026-12-10T0940Z__sa3f1; confirmed P12/P13; 9(a)/05 pending.
- (Opened 2026-12-09 from the design note after a review found P3-P6 unowned by either handoff.)
