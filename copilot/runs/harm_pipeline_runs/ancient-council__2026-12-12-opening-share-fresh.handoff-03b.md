# Handoff to stage 03b (hierarchy) — opening-share-rule fresh run

**Run:** ancient-council__2026-12-12-opening-share-fresh · **Seed:** a3f1 · **Mode:** deep · **Model:** anthropic/claude-haiku-5-5#none
**Rule:** Opening Share Rule v1 (on)

## State at handoff
- Stages complete: 01 council-instantiator, 02 domain-enumerator, 02b deliberator (round 1 sequenced + round 2 re-offers), 03 perspective-iterator (Phases A, B, C).
- Stage 03 loop: **closed** for this tree (author decision, 2026-12-12 pass 7). CP-18 kept whole; no pending splits.
- 03b must place only the **carried set** below.

## Carried set (candidates for placement)
Every concept here has `broader_ids` and `narrower_ids` empty. 03b is the only writer of those fields.

| id | prefLabel | tradition | source (evidence level) | flags to carry |
|---|---|---|---|---|
| CP-01 | Adikia (distributive act) | Aristotelian | NE V.1–5 (section-level) | split from pre-pass-3; relation to CP-12 and CP-16 |
| CP-12 | Adikia (state of the injured) | Aristotelian | NE V.1–5 (section-level) | parent-passage check not done |
| CP-16 | Adikia (violation of due share) | Aristotelian | NE V.1–5 (section-level) | **distinctness check NOT run**; wording nearly identical to CP-01's original; may restate CP-01 |
| CP-03 | Harm-to-recognition | cross-tradition | Plato Laches 190c–194a (verified); Hippocratic pathos/dyskrasia (section-level) | trajectory provisional; lineage requirement removed; Buddhist lineage excluded (persona drift) |
| CP-04 | Prohairesis-corrupted assent | Stoic | Discourses 1.1, Enchiridion 1 (section-level) | **no_change with non-standard stop_condition** (re-open condition, not a permitted stop value); audited/unaudited partition untraced |
| CP-06 | Enslavement to externals | Stoic | Discourses 4.1, 2.1 (section-level) | misclassification open: harm done by vs suffered by the agent (dissent) |
| CP-08 | Betrayal of present duty | Stoic | Meditations 5, 6 (section-level) | does not name whom the betrayal wrongs (dissent) |
| CP-09 | Aegritudo and fear of death | Epicurean | Lucretius DRN III (section-level); mors nihil ad nos (verified) | metaphysics and naming not cleanly separated (dissent) |
| CP-10 | Ma rigpa (unlabelled) | Nyingma / Dzogchen | Longchen Rabjam (section-level) | **PERSONA DRIFT**; **provenance-failed** (no steelmanable content); label withheld. Place only with the label withheld. |
| CP-11 | Counterfeit recognition | Kagyu (untraced) | **ALL UNTRACED** | admitted as untraced; decision on admission is the author's |
| CP-18 | Chengxin harm | Daoist | Zhuangzi Qiwulun ch. 2 (**commentary-grounded only**, not passage-verified) | settled by author on commentary evidence; cite with evidence level stated |

## Withdrawn (do not place or export)
CP-02 (Kakia), CP-05 (role-duty), CP-07 (misnaming), CP-14 (bodily disturbance), CP-13 (absorbed into CP-02), CP-17 (unsourced role extension). Records kept for audit only.

## Unrealised inventory (not carried as concepts; no delta targets them)
From stage-02 inventory, these remain unplaced and are not candidates: R-02 misdirected aversion; R-03 iatrogenic harm, crisis, sacred disease misattributed; R-04 hidden epistemic debt; R-01 hubris, deficiency and excess of the mean, akrasia; R-11 lam-lhung, lhen-nyam-gyi-sel-thab and the other untraced terms. Withdrawn lines (Kakia, Stoic relational harm, misnaming) leave their inventory items with no candidate concept.

## Empty lines (author should see before placement)
- **Kakia / character-based habituation** (Aristotelian): no candidate. NE II.3, II.6 unverified for NE II.3.
- **Stoic relational harm** (Epictetus Ench. 30, Disc. 2.10): no candidate.
- **Misnaming / governance-level harm** (Analects 13.3): no candidate.

## Flags to carry forward (do not resolve in 03b)
1. Persona drift: R-10 (Buddhist inventory in a terma persona).
2. Untraced: R-11 (all categories); CP-11.
3. Commentary-only: CP-18 (Qiwulun ch. 2).
4. Section-level throughout the Stoic, Epicurean and Aristotelian concepts; see the sources file.
5. Unverified numbers: R-09 Analects 3.4, 3.26 (not in the carried set; flagged for the record).
6. Imported terms: "role" and "function" are flagged as undefined in the source for any concept still using them.

## What 03b must NOT do
- Do not place the withdrawn concepts.
- Do not place CP-10 with its label; place only as withdrawn-label or hold.
- Do not treat CP-11 as traced.
- Do not assign broader/narrower from the untraced or commentary-only concepts without flagging the placement's evidence level.
- Do not set `node_type: editorialUpperClass` on any concept (no tradition names these groupings in the carried set).

## Open for the author before or during 03b
1. CP-16's distinctness check (may restate CP-01).
2. Whether CP-10 is carried at all, or withdrawn like the others.
3. Whether CP-11's untraced admission stands.
4. Whether the three empty lines are re-sourced before placement.
