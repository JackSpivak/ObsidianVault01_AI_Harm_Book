---
type: session
status: developing
tags: [handoff, ontology/pipeline, pipeline/deliberation, pipeline/ledger]
aliases: [Deliberation Stage Handoff, 02b Deliberation Handoff, Dialogue Rounds Handoff]
created: 2026-12-09 7:05 PM
updated: 2026-12-10 12:00 AM
workstream: Harm Ontology / v0.03.01 / pipeline deliberation (P2 turn-taking – P6)
parent_handoff: "[[Handoff - Harm Ontology]]"
parallel_handoff: "[[Handoff - Catalog Partitioning and Run Outputs]]"
latest_session: none — opened from the design note; decisions accepted 2026-12-10
---

# Handoff — Deliberation Stage

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

**The question this workstream has to answer:** V4 can now instantiate a calibrated persona, but there is no stage in which personas argue. What is the minimum structure that makes council deliberation path-dependent, inspectable and replayable — such that two runs with the same members and the same question can differ, and a reader can say *where* they differed and why?

## Status

- **Implemented (D17/D18):** the persona half. Stage 01 is a rejection gate on measurable budgets, `centroid_note` is required per member, and the roster is rendered verbatim. Personas are instruments, not captions.
- **Not implemented: everything that makes them talk to each other.** `run_seed`, `move_log`, `trajectory`, `opening_speaker`, `latched_premise`, `02b` — grep across `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/` returns zero hits for every one of those terms. The ledger's top-level keys (11) contain no trajectory field; `dissents[]` still has no producer.
- **Nothing was lost, it was never scheduled.** P3–P6 are fully worked in [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] §3. What is missing is §5 steps **3, 4, 5** — a new module, the SKILL ordering, and the ledger fields. Those steps sat in a design note whose companion handoffs are scoped to catalogs, namespaces and exports, so no handoff owned them. This note exists to own them.
- **The consequence is that D17 fixes the input and leaves the path untouched.** A regenerated roster of eleven calibrated personas still runs through the current stage 02: one fixed roster-order pass, inventory and tree synthesis in the same module, no claim answered by name. The instrument gets better speakers and the same shape of result.
- **Test 9(a) of the design note is currently unimplementable.** "Same roster, same question, two seeds, compare move logs" cannot run when there is no move log and no seed. The project's headline claim — non-deterministic but traceable divergence — is asserted in the design and unobservable in the artifact.
- **Accepted 2026-12-10 (author: "accept recommendations").** D4, D5, D7, D8, P14, P15 and the record-not-transcript principle are accepted as specified below. The thresholds in D7 remain invented and must be labelled as invented in the module (same rule as module 01's 15-word bullet floor). No schema or module has been written yet; implementation is the next work.
- **Blocking:** none of the above decisions are open. The next block is implementation capacity: write `02b-deliberator`, extend the schema, strip synthesis out of 02, add P14 to 03.

## Where we are

- **V4's substitute is not deliberation.** Module 02 names a "Turn 1 / Turn 2" label inside its own pass and module 03 says "ask rival traditions what harm mechanisms each leaf misses". Both produce claims side by side; neither requires a speaker to name a claim, restate it in its strongest form, and answer *that*. The observed result is comprehensive in count and thin in friction: leaves compared as objects, not claims tested under pressure.
- **Why structure, not encouragement.** The original design's mechanisms were not decoration — randomized entry, friction-driven floor passing, a fixed analytical-move menu with no-repeat, one turn per member per round, and peripheral-thread latching. Each removed one path dependency: who frames first, which claim gets answered, what kind of move is made, and what part of a prior turn is latched onto. "Encourage diversity" removes none of them. This is the same argument D17 made about "substantive": an untestable adjective is an absent rule.
- **The turn log is the deliberation, not its transcript.** No debate is performed in chat and then summarised into the ledger. A turn is produced as a record: read the prior turn record (and the open objections it carries), write the next turn record. Anything said only in chat is not in the artifact and therefore did not happen. This is D18's no-compression rule applied to dialogue: a stage that debates first and logs after has compressed its own output.
- **Dialogue is not the artifact.** The output of deliberation is not a transcript and not prose. It is (a) a turn log with one entry per contribution, (b) **candidate deltas** — proposed new leaves, splits, absorptions, rejections — each traceable to the turn that produced it, and (c) dissents. The tree is still built by synthesis. A deliberation stage that writes concepts has re-created the premature-synthesis defect it was introduced to fix.
- **The seed resolves the reproducibility tension, and only if it is logged.** The artifact is deterministic (D15's principle); the path varies by seed. `run_seed` is assigned once at stage 01, stored in the ledger, never re-derived from the clock at export — the same rule P11 imposes on `run_id`, and the two must agree on what a seed is (P11 wants `<seed4>` in the filename; this note wants the same four characters in `ledger.run_seed`). Every stochastic choice is a pure function of `(run_seed, round, roster_index)`, and the *choice is logged*, not just the seed, so any recorded turn is replayable without re-simulating.
- **D18 already assumed this stage.** `ho:dissentingMember` joins a dissent to a member by identity rather than tradition string, which is only usable if every turn and every dissent carries a `member_id`. Deliberation must emit `member_id` on every turn, and `member_ids` on every dissent, from the first version. Retrofitting identity joins into a turn log is the same defect that D18 removed from the roster.
- **The rival graph has a consumer waiting and none using it.** D17 requires every member's Blind Spots to name a specific roster rival; D18 mints `ho:clashesWith` to record it. Nothing reads that edge today — it is decorative until a floor-passing rule selects the next speaker by friction. That is P15 below, and it is the cheapest structural gain available: the graph is already being generated.
- **The missing half of P5's gate.** The design note's gate says synthesis may not run until deliberation produced a valid round. It does not say synthesis must *use* it. Without a consumption rule, 02b is theatre: 03 can pass the precondition and still build the tree from the first inventory. This is P14, and it is the difference between a gate and a formality.
- **Cost, stated plainly.** Eleven members × two rounds × one turn each ≈ 22 turn records at roughly 100–150 words each (target claim, steelman, latched premise, anti-centroid entry, response, consequence) — roughly 2,200–3,300 words of structured records per two-round pass, plus deltas and dissents. No transcript is held in context; context carries the open objections and the latest turn records, not the whole history. This is still a real increase over the current one-pass run, which is why `deliberation_mode` localises the cost (`none` / `single-round` / `deep`) and a `none` run must record its reason.

## Decisions accepted (2026-12-10, author accepted recommendations)

**D4 — Where deliberation lives: new `02b-deliberator`. — ACCEPTED.**
A new `02b-deliberator` stage, not a re-scoped `03`. Renumbering 03/04/05 would edit the `active_stage` enum, every `completed_stages` array in existing ledgers, the exporter's stage map, SKILL ordering, and every note that cites "stage 03". The letter costs nothing operationally — `active_stage` is a string with no sort dependency, and `run_id` sorts by timestamp, not stage. The module states that `b` marks insertion order, not subordination. Enum value is `02b-deliberator` (string; exporter maps it explicitly).

**D5 — Seed and trajectory. — ACCEPTED.**
`run_seed` is 4 lowercase hex chars, assigned once at stage 01, stored in the ledger, and reused as P11's `<seed4>` (filename and ledger must agree). Every structural choice (opening speaker, move, next speaker) is logged and derived from `(run_seed, round, roster_index)`; the model may override a seeded choice only on the record, with `override_reason`. `trajectory_hash` is SHA-256 over the canonical turn log only (fixed field order, no whitespace, member ids not names) — not the tree, not dissents — so a changed tree does not read as a changed path. This is D15's determinism rule applied to a path instead of a file.

**D7 — Minimum viable deliberation quorum. — ACCEPTED, thresholds invented.**
A round is valid only if it has ≥3 turns, each with `target_turn_id`, a steelman naming the strongest premise the target would accept, a move not used by the immediately preceding turn, and a `consequence`; a pass is valid only at ≥2 consecutive valid rounds; dissents ≥2 or an explicit none-with-rationale. Rationale: a one-line "I disagree with R-03" fails the steelman test by construction, which is the failure mode D7 exists to prevent; two rounds because a single round cannot show a claim answered and then revised. **The 3-turn and 2-dissent floors are invented here, not inherited from [[Council of Experts Setup]] — the module must say so**, exactly as module 01 labels its 15-word bullet floor.

**D8 — Dissent ownership. — ACCEPTED.**
02b produces `dissents[]`; 03 consumes them as candidate splits and records a rejection reason for each it does not adopt; 04 preserves the surviving ones in the concept record; 05 exports them with `ho:dissentingMember`. One producer, one owner per stage of the field's life.

**P14 — The consumption gate. — ACCEPTED.**
Synthesis must dispose of every `candidate_delta` from 02b in the same pass: `adopted`, `rejected` with a reason, or `merged_into` another delta. A delta with no disposition is a hole and the pass fails. Deferral is not a disposition — "deferred" is how candidate notes disappear. This turns P5's precondition into a join between the two stages rather than a formality.

**P15 — Floor passing on the rival graph. — ACCEPTED.**
The next speaker is selected by rule, not invitation: not the previous speaker; either the `ho:clashesWith` target of the previous speaker, or the holder of an unresolved objection named by `turn_id`; ties by `seeded_choice`. The model may override with `override_reason` logged. This makes the rival edge D17/D18 builds do structural work, and it answers the design note's open question (*model-selected or rule-selected floor passing*) by splitting the difference: rule proposes, model may decline on the record. If the rival has already spoken, the unresolved-objection arm takes over rather than allowing a repeat speaker.

**P2, turn-taking half. — ACCEPTED.**
Each turn records `anti_centroid_entry`: the most obvious opening for the speaker's tradition on this claim, plus the secondary principle, diagnostic or textual case actually used instead, and the choice must be a different *entry*, not different phrasing. Same construction as `centroid_note` — a sentence another member would reject. Stored on the turn, not on the persona, because the centroid is claim-specific.

**Boundary of this decision set.** These settle the deliberation stage. They do not settle P10–P13 (run artifacts, `run_id`, namespace partition, local names), which remain with [[Handoff - Catalog Partitioning and Run Outputs]], and they do not settle P9 (metadata narrative properties, blocked on the classify-respond question).

## Draft contract for `02b-deliberator`

Ready to be written as the module — D4, D5 and D7 are accepted. Rigour follows module 01: every rule is either mechanically checkable or names the sentence it demands. The one addition since drafting: the turn record is the utterance, so `response` is a short argument (2–4 sentences) ending in a consequence, not a speech.

- **Input:** `roster`, `raw_inventory`, `concepts` (read-only), `run_seed`, `deliberation_mode`.
- **Output:** `trajectory_log` (append-only `turns[]`), `candidate_deltas[]`, `dissents[]`, `saturation_notes`, `trajectory_hash`. No writes to `concepts`.
- **Turn record:** `turn_id`, `round`, `speaker_member_id`, `move`, `target_turn_id`, `target_speaker_member_id`, `target_claim`, `steelman`, `latched_premise`, `anti_centroid_entry`, `response`, `consequence {type, ref}`, `override_reason` (nullable).
- **Move menu (fixed, extendable):** epistemic flaw · historical/textual case · domain analogy · edge-case stress test · taxonomic split. No turn may reuse the immediately preceding move.
- **Latching:** the responder names one *peripheral* premise from the target turn — a metaphor, a causal assumption, an unstated scope limit — and pivots on that, not on the thesis. A `latched_premise` that restates `target_claim` is invalid.
- **Consequence:** every turn ends in one of `new_leaf`, `split`, `absorb`, `no_change` with a stop-condition, or `dissent`. There is no fifth outcome; "interesting discussion" is not one.
- **Modes:** `none` (recorded with a reason, 03 runs as today) · `single-round` · `deep` (≥2 rounds, may iterate until no new delta). The mode is in the ledger so a fast coverage run is distinguishable from a generative one, not silently cheaper.

**Gate table (draft):**

| Gate | Test | Fail means |
|---|---|---|
| G-D1 uptake | every non-opening turn has `target_turn_id` + steelman naming a premise the target would accept | parallel reporting |
| G-D2 no-repeat | no turn reuses the immediately preceding move | one rhetorical habit, one pass |
| G-D3 latching | `latched_premise` is not a paraphrase of `target_claim` | thesis-on-thesis debate |
| G-D4 anti-centroid | `anti_centroid_entry` names the banned opening *and* the entry used | first-thought centroid |
| G-D5 quorum | ≥2 consecutive valid rounds; ≥3 valid turns each | ceremonial cross-examination |
| G-D6 consumption (P14) | every delta has a disposition in 03 | 02b is theatre |
| G-D7 dissent | ≥2 dissents, or an explicit none-with-rationale | cheap convergence |
| G-D8 replay | `trajectory_hash` present; same seed reproduces move types, not text | unreproducible divergence |

Two thresholds are **invented here, not inherited**, and must be labelled as such in the module the way module 01 labels its 15-word bullet floor: the ≥3-turns-per-round floor and the ≥2-dissents floor. The design note states the mechanisms and leaves both numbers open (D7).

## Next step

Nothing here waits on the author any more. Implementation order:

1. **Write `modules/02b-deliberator.md`** from the contract above; add `02b-deliberator` to `SKILL.md` stage ordering and to the `active_stage` enum.
2. **Extend the ledger schema:** run-level `run_seed`, `deliberation_mode`, `trajectory_hash`; new `turns[]`; `candidate_deltas[]`. Re-validate key counts as D17/D18 did (11 top-level keys, 8 roster keys, 5 dissent keys) and record the new numbers.
3. **Strip synthesis out of module 02** (design note step 4): inventory and projections only.
4. **Add the consumption gate to 03** (P14) and the uptake schema for node critique (P4's second half), so a critic steelmans a node's mechanism before showing the omission.
5. **Then run test 9(a):** same roster, same question, two seeds, compare `trajectory_hash`, move distribution, delta counts and tree shape. If the two runs do not differ at move level, the mechanics failed and the log will say where.
6. **Independently:** the roster regeneration in [[Handoff - Catalog Partitioning and Run Outputs]] step 1 is not blocked by this workstream and is the better first test input, because it is the one roster that can pass the D17 gate.

*Still open, not blocking:* whether the ≥3-turn floor scales with roster size, whether a valid round may contain a recorded abstention, and whether the move menu is closed at five. The first two are D7 tuning after a real run; the third is extendable by module edit.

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

1. [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] — §3 P2–P6, the full reasoning; §5 steps 3–5, the work this note owns.
2. [[2026-12-09 Persona Fidelity and Roster Completeness Session]] — D17/D18, and why an untestable adjective is an absent rule.
3. [[Handoff - Catalog Partitioning and Run Outputs]] — the parallel workstream; `run_seed` must agree with P11, and roster regeneration is this stage's test input.
4. [[Council of Experts Setup]] — the persona and engagement source; Stage 1 and Stage 4.
5. `council-of-experts first comprehensive run.md` — a run that had dialogue, for the target quality of a turn.
6. `council_of_experts_revised_design_chat.md` — the design conversation behind P3/P4.
7. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02-domain-enumerator.md` and `modules/03-perspective-iterator.md` — the two modules to change.
8. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/ledger-schema.json` — where `turns[]` goes.
9. [[ho-def.ttl]] — `ho:clashesWith`, `ho:dissentingMember`; the joins every turn and dissent must satisfy.

## Previous sessions

- None. Opened 2026-12-09 from the design note after a review found P3–P6 unowned by either handoff.
