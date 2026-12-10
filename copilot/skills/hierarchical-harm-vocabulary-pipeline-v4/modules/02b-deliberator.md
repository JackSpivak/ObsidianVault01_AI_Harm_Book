# Module 02b: Deliberator (V4)

## Objective
Run a trajectory-logged deliberation over the enumerated inventory so that persona disagreements become path-dependent, inspectable, and replayable. The output is not a transcript and not a tree edit: it is a turn log, candidate deltas, and dissents that downstream synthesis must dispose of.

The `b` in `02b` marks insertion order, not subordination. The stage is a peer gate in the sequence.

## Core rules (must hold)

- **No tree writes.** This stage does not write `concepts`. Its outputs are `turns[]`, `candidate_deltas[]`, `dissents[]`, `saturation_notes`, and `trajectory_hash`. The tree belongs to synthesis (03).
- **The turn record is the utterance.** Write the record; do not debate in chat and then summarise it into `turns[]`. Anything said only in chat is not in the artifact and therefore did not happen. No transcript is held in context; context carries the open objections and the latest turn records, not the whole history.
- **Uptake is structural.** Every non-opening turn names a target turn, steelmans it, latches onto a peripheral premise, and ends in a consequence. Parallel reporting is a gate failure.
- **Randomness is constrained.** The seed chooses among constrained options; the move menu and the no-repeat rule are the mechanism. Do not use temperature as a move selector.
- **No silent deferral.** A `deliberation_mode: none` run records its reason in the ledger. "Deferred" is not a delta disposition (P14 is enforced in 03).
- **Thresholds are invented here.** The ≥3-turns-per-round floor and the ≥2-dissents floor are set by this module, not inherited from [[Council of Experts Setup]]. They are labelled as invented, exactly as module 01 labels its 15-word bullet floor. Tune them after a real run; do not drop the label.

## Input
- `ledger.roster` (calibrated, D17-passing; do not run on a roster that fails the 01 gate)
- `ledger.raw_inventory`
- `ledger.concepts` (read-only context; no writes)
- `ledger.run_seed`
- `ledger.deliberation_mode`

## Output
- `ledger.turns[]` (append-only trajectory log)
- `ledger.candidate_deltas[]`
- `ledger.dissents[]`
- `ledger.saturation_notes` (deliberation saturation / stop reason)
- `ledger.trajectory_hash`
- No writes to `ledger.concepts`

## Procedure

### Phase 0 — Mode and seed check
1. Read `ledger.run_seed` and `ledger.deliberation_mode`.
2. `run_seed` is 4 lowercase hex chars, assigned once at stage 01, stored in the ledger, and reused as P11's `<seed4>` (filename and ledger must agree). If missing, stop: the path cannot be replayed from a name.
3. If `deliberation_mode` is `none`, record a concrete reason in `ledger.saturation_notes`, record `02b-deliberator` in `ledger.completed_stages`, set `ledger.active_stage` to `"03-perspective-iterator"`, and stop. Do not run a silent cheap pass.
4. For `single-round` or `deep`, proceed.

### Phase 1 — Round setup (per round)
1. Select the opening speaker by seeded choice derived from `(run_seed, round, roster_index)`. Log the choice on the opening turn (`seeded_choice` fields / derivation context) rather than only the seed.
2. The opening turn has no `target_turn_id`. It states a claim grounded in `raw_inventory`/`concepts` context and ends in a consequence.
3. For every subsequent turn, select the next speaker by rule (P15), not invitation:
   - not the previous speaker;
   - prefer the `ho:clashesWith` target of the previous speaker (from `roster[].rival_ids`), or the holder of an unresolved objection named by `turn_id`;
   - break ties by seeded choice derived from `(run_seed, round, roster_index)`.
   - if the rival has already spoken in this round, take the unresolved-objection arm rather than allowing a repeat speaker.
4. The model may override a seeded/rule-selected choice only on the record, with `override_reason`. The override does not erase the rule-derived choice; both are logged.

### Phase 2 — Turn production (one turn at a time)
Produce each turn as a record. For every non-opening turn, read the prior turn record (and the open objections it carries), then write the next turn record.

Each turn record contains:
- `turn_id` (deterministic within run, e.g. `T-R1-01`)
- `round` (integer, 1-based)
- `speaker_member_id` (roster member id; never a tradition string)
- `move` (one value from the move menu)
- `target_turn_id` (null for the opening turn; required otherwise)
- `target_speaker_member_id` (null for opening turn; required otherwise)
- `target_claim` (quoted or paraphrased claim being answered)
- `steelman` (1–2 sentences naming the strongest premise the target would accept; required for non-opening turns)
- `latched_premise` (one peripheral premise/metaphor/unstated causal assumption/scope limit from the target turn; required for non-opening turns)
- `anti_centroid_entry` (object/string record): the most obvious opening for the speaker's tradition on this claim, the secondary principle/diagnostic/textual case actually used instead, and why it is a different entry (not different phrasing). Claim-specific; stored on the turn, not the persona.
- `response` (short argument, 2–4 sentences, ending in the consequence)
- `consequence` (`type` + `ref`): one of `new_leaf`, `split`, `absorb`, `no_change` (with stop-condition ref/reason), or `dissent`. No fifth outcome.
- `override_reason` (nullable; required when a seeded/rule choice is overridden)

**Move menu (fixed, extendable by module edit):** `epistemic_flaw` · `historical_textual_case` · `domain_analogy` · `edge_case_stress_test` · `taxonomic_split`. No turn may reuse the immediately preceding move.

**Latching rule.** The responder names one *peripheral* premise from the target turn — a metaphor, a causal assumption, an unstated scope limit — and pivots on that, not on the thesis. A `latched_premise` that restates `target_claim` is invalid.

**Anti-centroid rule (P2, turn-taking).** Before responding, identify the most obvious opening for the speaker's tradition on this claim and forbid using it as the opening move. Enter through a secondary principle, diagnostic, or textual case. The `anti_centroid_entry` must name the banned opening *and* the entry actually used; "different phrasing" of the same opening fails.

### Phase 3 — Deltas and dissents
1. When a turn's consequence proposes a tree change (`new_leaf`, `split`, `absorb`, or a rejection/hold with explicit reason), append a `candidate_delta` traceable to that turn.
2. Candidate delta record (minimum): `delta_id`, `turn_id`, `round`, `speaker_member_id`, `delta_type` (`new_leaf` | `split` | `absorb` | `reject` | `no_change`), `target_concept_ids` (may be empty for new leaf), `proposed_label`, `mechanism`, `evidence_anchor` (inventory id / source text pointer where available), `rationale`, `disposition` (null at 02b; set by 03), `disposition_reason` (null at 02b), `merged_into_delta_id` (null).
3. When a turn ends in `dissent`, or when an unresolved objection remains after the round, append/maintain a `dissents[]` entry. 02b produces dissents; 03 consumes them as candidate splits and records a rejection reason for each it does not adopt; 04 preserves the surviving ones in the concept record; 05 exports them with `ho:dissentingMember`. One producer, one owner per stage of the field's life.
4. Dissent record (minimum): `dissent_id`, `turn_ids` (turns that produced/sustain it), `concept_ids` (may be empty before synthesis), `member_ids` (roster ids of dissenting members; never infer from tradition string alone), `opposing_traditions` (labels, secondary), `target_claim_or_recommendation`, `non_negotiable_principle`, `failure_mode`, `conditions_under_which_it_holds`, `summary`.

### Phase 4 — Quorum, hash, and stop
1. A round is valid only if it has ≥3 turns, each with `target_turn_id` (except opening), a steelman naming a premise the target would accept, a move not used by the immediately preceding turn, and a `consequence`. (The ≥3-turn floor is invented here; label it as such.)
2. A pass is valid only at ≥2 consecutive valid rounds. `single-round` mode produces one valid round and is marked as a limited pass (not a deep pass); `deep` requires ≥2 consecutive valid rounds and may iterate until no new delta is produced.
3. Dissents: ≥2 dissents, or an explicit none-with-rationale record in `saturation_notes` / dissent handling. (The ≥2 floor is invented here; label it as such.)
4. Compute `trajectory_hash` as SHA-256 over the canonical turn log only: fixed field order, no insignificant whitespace, member ids not names. Exclude the tree and exclude dissents so a changed tree does not read as a changed path. Store the hash in the ledger.
5. Record stop/saturation in `ledger.saturation_notes` (and `iteration_log` note if used) with the reason.

## Gate table

| Gate | Test | Fail means |
|---|---|---|
| G-D1 uptake | Every non-opening turn has `target_turn_id` + steelman naming a premise the target would accept | Parallel reporting |
| G-D2 no-repeat | No turn reuses the immediately preceding move | One rhetorical habit, one pass |
| G-D3 latching | `latched_premise` is not a paraphrase of `target_claim` | Thesis-on-thesis debate |
| G-D4 anti-centroid | `anti_centroid_entry` names the banned opening *and* the entry used (different entry, not phrasing) | First-thought centroid |
| G-D5 quorum | ≥2 consecutive valid rounds for a deep pass; ≥3 valid turns each; `single-round` is explicitly limited | Ceremonial cross-examination |
| G-D6 consumption (P14) | Every delta has a disposition in 03 (`adopted` / `rejected` with reason / `merged_into`) | 02b is theatre |
| G-D7 dissent | ≥2 dissents, or an explicit none-with-rationale | Cheap convergence |
| G-D8 replay | `trajectory_hash` present; same seed reproduces move types / structural choices, not text | Unreproducible divergence |

## Ledger output
- Write `run_seed` confirmation (must already exist from stage 01) and `deliberation_mode`.
- Append `turns[]`, `candidate_deltas[]`, `dissents[]`; write `trajectory_hash` and `saturation_notes`.
- Record `02b-deliberator` in `ledger.completed_stages`; set `ledger.active_stage` to `"03-perspective-iterator"`.
- Do not write `concepts`. Do not mark any concept metadata-complete.
