# Module 02b: Deliberator (V5)

## Objective
Run a trajectory-logged deliberation over the proposal batch so that persona disagreements become path-dependent, inspectable, and replayable. The output is not a transcript and not a tree edit: it is a turn log, admission recommendations, trace readings, and dissents that 03 Phase 0 must dispose of.

The `b` in `02b` marks insertion order, not subordination. The stage is a peer gate in the sequence.

## Core rules (must hold)

- **No tree writes.** This stage does not write `concepts`. Its outputs are `turns[]`, `admission_recommendations[]`, `dissents[]`, `trace_readings[]`, `saturation_notes`, and `trajectory_hash`. Admission and the tree belong to 03.
- **The turn record is the utterance.** Write the record; do not debate in chat and then summarise it into `turns[]`. Anything said only in chat is not in the artifact and therefore did not happen.
- **Uptake is structural.** Every non-opening turn names a target turn, steelmans it, latches onto a peripheral premise, and ends in a consequence. Parallel reporting is a gate failure.
- **Randomness is constrained.** The seed chooses among constrained options; the move menu and the no-repeat rule are the mechanism. Do not use temperature as a move selector.
- **No silent deferral.** A `deliberation_mode: none` run records its reason in `ledger.saturation_notes`. "Deferred" is not a disposition (P14 is enforced in 03).
- **Batch anchoring.** The unit of deliberation is a grouping and the candidates tagged under it, not an individual proposal. One turn may disposition several leaves in `batch_outcome`, and must list their ids.
- **Thresholds are invented here.** The ≥3-turns-per-round floor and the ≥2-dissents floor are set by this module, not inherited from [[Council of Experts Setup]]. They are labelled as invented. Tune them after a real run; do not drop the label.

## Input
- `ledger.roster` (calibrated, D17-passing)
- `ledger.concept_proposals[]` and `ledger.proposal_batches[]`
- `ledger.raw_inventory[]` (read-only context)
- `ledger.concepts[]` (read-only context; usually empty before first admission)
- `ledger.run_seed`
- `ledger.deliberation_mode`

## Output
- `ledger.turns[]` (append-only trajectory log)
- `ledger.admission_recommendations[]`
- `ledger.dissents[]`
- `ledger.trace_readings[]`
- `ledger.saturation_notes`
- `ledger.trajectory_hash`
- No writes to `ledger.concepts`

## Procedure

### Phase 0 — Mode and seed check
1. Read `ledger.run_seed` and `ledger.deliberation_mode`.
2. `run_seed` is 4 lowercase hex chars, assigned once at stage 01. If missing, stop.
3. If `deliberation_mode` is `none`, record a concrete reason in `ledger.saturation_notes`, record `02b-deliberator` in `ledger.completed_stages`, set `ledger.active_stage` to `"03-perspective-iterator"`, and stop.
4. For `single-round` or `deep`, proceed.

### Phase 1 — Round setup (per round)

**Initial round (round 1): every seated member speaks once.** Non-negotiable.
1. Order seated members by seeded choice derived from `(run_seed, round, roster_index)`. Every member appears exactly once.
2. Round 1 opens on a presented `proposal_batches[]` batch (`batch_id`). The opening turn names the batch and targets a grouping proposal plus the candidate leaves under it (`target_proposal_ids[]`).
3. First speaker is `turn_kind: opening`; others are `spontaneous` unless responding to a live target.
4. A `spontaneous` turn has no live target but is still anchored to the batch/grouping and bound by P2 anti-centroid rule.

**Later turns (response).** For each turn after an earlier turn exists, select next speaker by rule, not invitation:
- A member with a live target attacks it. Live targets are, in order: (a) the `ho:clashesWith` rival of the previous speaker who has already spoken (from `roster[].rival_ids`); (b) the holder of an unresolved objection named by `turn_id`.
- A member with no live target speaks `spontaneous`, under P2.
- Not the previous speaker. Ties broken by seeded choice from `(run_seed, round, roster_index)`.
- A rival is a live target only once that rival has spoken.

**Re-offer.** A claim that no member engaged in its own round is offered in the next round: `turn_kind: reoffer`, to a seeded responder drawn from every member except the claim's author, using `(run_seed, round, roster_index)`. A claim is offered in at most two rounds after its own. If still unengaged after the second, it is not offered again.

**Follow-up.** A substantive engagement may prompt a later response from another member. That response is `turn_kind: follow_up`, carries `prompted_by_turn_id`, and may propose a new concept recommendation. A follow-up is a new claim-chain and not counted against the two-round re-offer bound.

**Engagement cap and reassignment.** No member may carry more than three engagement turns (`response`, `reoffer`, `follow_up`) in one round. If selected for a 4th+, reassign to next member in seeded derivation who has capacity and is not the claim's author. Record `reassigned_from`.

**Substantive engagement.** A turn counts as engagement only if it names a specific premise, scope, mechanism, trace/attestation, or containment step of the claim it responds to. The response may confirm, qualify, acknowledge, challenge, expand, extend or reframe. A bare "agreed" does not count.

### Phase 2 — Turn production (one turn at a time)
Produce each turn as a record. For every non-opening turn, read the prior turn record (and open objections it carries), then write the next turn record.

Each turn record contains:
- `turn_id` (deterministic, e.g. `T-R1-01`)
- `round` (integer, 1-based)
- `turn_kind` (`opening` | `spontaneous` | `response` | `reoffer` | `follow_up`)
- `prompted_by_turn_id` (required for `follow_up`)
- `engages_claim_turn_id` (for response/reoffer/follow_up)
- `substantive` (boolean)
- `seeded_choice` (derivation and result)
- `reassigned_from` (nullable)
- `speaker_member_id`
- `batch_id` (the presented batch the turn opened against)
- `target_proposal_ids[]` (grouping/candidate proposal ids actually argued about)
- `grounded_in_proposal_ids[]` (proposal ids anchored to)
- `grounded_in` (inventory ids / concept ids as context anchors where relevant)
- `move` (move menu value)
- `target_turn_id` (null for opening; required otherwise)
- `target_speaker_member_id` (null for opening; required otherwise)
- `target_claim` (quoted or paraphrased claim being answered)
- `steelman` (1–2 sentences; required for non-opening turns)
- `latched_premise` (one peripheral premise/metaphor/unstated assumption/scope limit; required for non-opening turns)
- `anti_centroid_entry` (banned obvious opening + actual different entry + why)
- `response` (2–4 sentences, ending in consequence)
- `batch_outcome` (`contained_proposal_ids[]`, `excluded_proposal_ids[]`, `retagged_proposal_ids[]`, `merged_proposal_ids[]`) — required when the turn dispositions proposals
- `consequence` (`type` + `ref`): one of `new_concept`, `split_grouping`, `merge_groupings`, `retag`, `contest_trace`, `no_change` (with reason), or `dissent`
- `override_reason` (nullable)

**Move menu (fixed, extendable by module edit):** `epistemic_flaw` · `historical_textual_case` · `domain_analogy` · `edge_case_stress_test` · `taxonomic_split`. No turn may reuse the immediately preceding move.

**Latching rule.** The responder names one *peripheral* premise from the target turn — a metaphor, causal assumption, unstated scope limit, trace assumption — and pivots on that, not on the thesis. A `latched_premise` that restates `target_claim` is invalid.

**Anti-centroid rule (P2).** Before responding, identify the most obvious opening for the speaker's tradition on this claim and forbid using it as the opening move. Enter through a secondary principle, diagnostic, or textual case. The `anti_centroid_entry` must name the banned opening *and* the entry actually used.

### Phase 3 — Trace readings, recommendations, and dissents
1. **Trace readings.** When a turn evaluates a grouping/leaf trace, append a `trace_readings[]` record: `reading_id`, `proposal_id`, `reading_member_id`, `verdict` (`attested`|`not_attested`|`ambiguous`), `note`, `turn_id`. A reading by someone other than the proposer is required before a non-editorial grouping edge can pass G-A2 (admission checks this).
2. **Admission recommendations.** When a turn proposes a disposition/change, append `admission_recommendations[]` (minimum): `recommendation_id`, `turn_id`, `round`, `speaker_member_id`, `recommendation_type` (`contain`|`exclude`|`retag`|`merge_groupings`|`split_grouping`|`new_concept`|`contest_trace`|`no_change`), `target_proposal_ids[]`, `target_concept_ids[]` (may be empty), `proposed_label`, `mechanism`, `evidence_anchor`, `rationale`, `disposition` (null at 02b; set by 03), `disposition_reason` (null at 02b).
3. **Dissents.** When a turn ends in `dissent`, or when an unresolved objection remains after the round, append/maintain `dissents[]`. Dissent record (minimum): `dissent_id`, `turn_ids`, `proposal_ids` (may be empty), `concept_ids` (may be empty before admission), `member_ids`, `opposing_traditions` (labels, secondary), `target_claim_or_recommendation`, `non_negotiable_principle`, `failure_mode`, `conditions_under_which_it_holds`, `summary`.

### Phase 4 — Quorum, hash, and stop
1. A round is valid only if it has ≥3 turns, each with `target_turn_id` (except opening), a steelman naming a premise the target would accept, a move not used by the immediately preceding turn, and a consequence. (≥3-turn floor is invented here; label it.)
2. A pass is valid only at ≥2 consecutive valid rounds. `single-round` mode produces one valid round and is marked as a limited pass; `deep` requires ≥2 consecutive valid rounds.
3. Dissents: ≥2 dissents, or an explicit none-with-rationale record in `saturation_notes`.
4. Compute `trajectory_hash` as SHA-256 over the canonical turn log only: fixed field order, no insignificant whitespace, member ids not names. Include the v5 turn fields (`batch_id`, `target_proposal_ids`, `grounded_in_proposal_ids`, `batch_outcome`, `proposal_ids` context where present) in the canonical field order. Exclude the tree and exclude dissents. Store in ledger.
5. Record stop/saturation in `ledger.saturation_notes`.

## Gate table

| Gate | Test | Fail means |
|---|---|---|
| G-D1 uptake | Every non-opening turn has `target_turn_id` + steelman naming a premise the target would accept | Parallel reporting |
| G-D2 no-repeat | No turn reuses the immediately preceding move | One rhetorical habit, one pass |
| G-D3 peripheral latching | `latched_premise` is not a paraphrase of `target_claim` | Thesis-on-thesis debate |
| G-D4 anti-centroid | `anti_centroid_entry` names banned opening and entry used (different entry) | First-thought centroid |
| G-D5 quorum | ≥2 consecutive valid rounds for deep pass; ≥3 valid turns each; `single-round` explicitly limited; every seated member has spoken at least once in round 1 | Ceremonial cross-examination |
| G-D9 initial round | Round 1 contains exactly one turn per seated member, no member twice, no member absent | Voice concentrated in rival graph |
| G-D10 re-offer bound | No claim offered (`reoffer`) more than twice after its own round; `follow_up` not counted but must carry `prompted_by_turn_id` | Endless re-offering |
| G-D11 substantive | Every engagement turn has `substantive: true` and names a specific premise/scope/mechanism/trace/containment step | Quota-driven hits |
| G-D6 consumption (P14) | Every admission recommendation has a disposition in 03 (`adopted` / `rejected` with reason / `merged_into`) | 02b is theatre |
| G-D7 dissent | ≥2 dissents, or explicit none-with-rationale | Cheap convergence |
| G-D8 replay | `trajectory_hash` present; same seed reproduces move types / structural choices, not text | Unreproducible divergence |

## Ledger output
- Confirm `run_seed` exists (from stage 01) and `deliberation_mode`.
- Append `turns[]`, `admission_recommendations[]`, `dissents[]`, `trace_readings[]`; write `trajectory_hash` and `saturation_notes`.
- Record `02b-deliberator` in `ledger.completed_stages`; set `ledger.active_stage` to `"03-perspective-iterator"`.
- Do not write `concepts`. Do not mark any concept metadata-complete.
