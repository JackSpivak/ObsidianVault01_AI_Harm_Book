# Handoff to stage 03 — opening-share-rule fresh run

**Run:** ancient-council__2026-12-12-opening-share-fresh
**Seed:** a3f1 · **Mode:** deep · **Model:** anthropic/claude-haiku-5-5#none (baseline: opencode/big-pickle)
**Rule:** Opening Share Rule v1 (on) — `00_Admin_and_Decisions/Design Idea - Opening Share Rule for Generative Deliberation.md`

## Completed
- **01 council-instantiator:** roster R-01 to R-11 carried over byte-identical from `ancient-council__2026-12-12-engagement-test-s1`.
- **02 domain-enumerator:** 11 opening inventories, 53 categories, one isolated subagent per member, inline persona. Stored in `ancient-council__2026-12-12-opening-share-fresh.stage02.json`.
- **02b deliberation (round 1 + round 2):**
  - Round 1, sequenced: `ancient-council__2026-12-12-opening-share-fresh.02b-sequenced.json` (11 turns, seeded order, each responder seeing earlier turns).
  - Round 2, re-offers: `ancient-council__2026-12-12-opening-share-fresh.02b-round2.json` (5 re-offers, seeded responders).
  - Parallel batch, NOT a 02b source: `ancient-council__2026-12-12-opening-share-fresh.02b-parallel-batch.json`.

## Outputs for stage 03
- `ancient-council__2026-12-12-opening-share-fresh.02b-deltas.json` — 15 candidate deltas (round 1: 11; round 2: 4), 8 dissents. **All `disposition` fields are null.** Stage 03 sets them.

## Counts
- Deltas by type: new_leaf 2, split 7, dissent 6 (these are the round-1 and round-2 deltas as recorded; the 8 dissents are in the separate list).
- Dissents: 8.
- Dispositions set: 0.

## Stage 03 must decide
1. **D-01 `kakia-institutional-habituation`** (new leaf, R-01): adopt, reject with reason, or merge.
2. **D-12 `institutional dyskrasia`** (new leaf, R-03, round 2): adopt, reject with reason, or merge. Note: the bridge term is the member's own proposal with no source text.
3. **The splits** (D-02, D-03, D-07, D-08, D-13, D-14, D-15): each needs a disposition. Several split labels are paraphrases; the source turn is authoritative.
4. **The dissents** (D-04 to D-06, D-09 to D-11, and the eight dissent records): record each as surviving or rejected, per the 03 rule that dissents are preserved, not dropped.
5. **Target ids:** several `target_concept_ids` are labels (e.g. "harm-to-recognition"), not concept ids. Resolve them when concepts exist.

## Open questions for the author (not for stage 03 to decide alone)
- Should the round-2 untraced premises (D-14, R-11's split) be adopted, or held pending a source check?
- R-10 persona drift (see `00_Admin_and_Decisions/Issue - Persona Drift and Trace Quality in Stage 02 (Opening Share Test).md`): keep R-10's deltas as drifted, or exclude?
- R-11 all-untraced: does an untraced delta count toward the synthesis at all under the rule?

## Flags to carry forward
- **Persona drift:** R-10 (inventory and turns drawn from Pali/Sanskrit Buddhism).
- **Untraced:** R-11 (all categories), and the R-11 and R-02 round-2 premises.
- **Section numbers unverified:** R-09's Analects 3.4, 3.26; several Daodejing, Meditations and Lucretius section references across members.
- **Parallel batch is not a source.** The counterfeit-recognition leaf appears only there; it is not a sequenced delta.

## Do not
- Do not set dispositions by hand; stage 03 must produce them through its own pass.
- Do not merge the parallel batch into the deltas.
- Do not treat R-10 or R-11 output as clean persona output.
