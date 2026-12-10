---
type: session
status: developing
tags:
  - session/harm-ontology
  - session/pipeline
  - session/persona
aliases: [Persona Fidelity Session, Roster Completeness Session]
created: 2026-12-09 5:45 PM
session_date: "2026-12-09 17:45"
participants: [Author, "Copilot: opencode/big-pickle"]
workstream: Harm Ontology → [[Handoff - Catalog Partitioning and Run Outputs]]
harvested_through: 2026-12-09 17:45
continued_in:
topics: [persona budget, persona fidelity, roster render, word budget, no compression, ledger schema, ho-def.ttl, rejection gate, centroid note, rival naming, dissents, export fidelity gate]
---

# 2026-12-09 Persona Fidelity and Roster Completeness

## Summary

One question, opened as a follow-up to the output-and-naming session: *if the roster is rendered from the ledger at output, is all of the per-persona detail still there?*

The first answer was **yes, verbatim** — the ledger holds the five dimensions as full strings, and the 12-08 TTL already emits every word of them. But the honest answer had a second half: the render is faithful to a source that is itself compressed. The 12-08 roster carries **854 words of persona prose across 11 members**, against a **4,015-word floor** at the budgets written by the author in [[Council of Experts Setup]] — a factor of 4.7. Core Perspective runs 14–25 words against a required 75–140; Communication Style runs 8–14 against 90–160; no member names a rival; Socrates' Rules block is a single sentence.

That closed the gap between P1 (the persona fidelity contract, written as a proposal on 2026-12-09 and never applied) and the pipeline: the exporter cannot repair a compressed roster, and summarising one would compound the loss. The author's instruction was to make the roster complete "without compression or loss to the full extent of the word budget", so P1 was implemented at its own locus — stage 01 — and the export side was given a transcription contract rather than a rendering licence.

Two structural defects surfaced while answering the question, and both were joins, not prose. Dissents were attributed by **tradition string**, which silently collapses when two members share a tradition label. The rival named in Blind Spots had no field at all, so "who clashes with whom" was unrepresentable. Both are now identity-based: `ho:clashesWith` and `ho:dissentingMember`.

## Decisions made

- **D17 — a persona is an instrument, not a caption.** Stage 01 becomes a rejection gate on measurable budgets; a member that fails does not enter the roster "to be fixed later". Logged in [[Decisions_Log]]; design note D17.
- **D18 — the roster is never compressed on output.** The render is a transcription: all five dimensions, complete, bullet and paragraph breaks intact, headed blocks and never table cells. The exporter recomputes word counts and stops on a mismatch, because a mismatch means the persona was edited after the gate. `centroid_note` and `dimension_word_counts` are gate data and are never exported. Logged in [[Decisions_Log]]; design note D18.

## What changed

- **`modules/01-council-instantiator.md` — rewritten.** No-compression rule; five-dimension budget table; umbrella denylist with four worked examples; centroid note; rejection gate table; word-counting rule; ledger output including `persona_budget`.
- **`modules/05-exporter.md` — extended.** *Roster fidelity* section (verbatim, structure survives, counts as a check), roster render contract, Gate 6 (fidelity), `rival_ids` → `ho:clashesWith`, `member_ids` → `ho:dissentingMember`, explicit non-export of gate data.
- **`schemas/ledger-schema.json`** — run-level `persona_budget`; roster `dimension_word_counts`, `rival_ids`, `centroid_note`; dissent `member_ids`. Validated: 11 top-level keys, 8 roster keys, 5 dissent keys.
- **`ho-def.ttl`** — two properties added: `ho:clashesWith` (`owl:ObjectProperty, owl:SymmetricProperty`) and `ho:dissentingMember`. 34 property declarations.
- **`SKILL.md`** — new core *No-Compression Rule*; stage 01 gate rewritten as a rejection gate; stage 05 output and gate amended.
- **Design note** — P1 marked implemented with its two invented limits named; D17 and D18 rows; §5 steps 1–2 struck through; step 7 amended.
- **`Decisions_Log`** — one 2026-12-09 row covering D17 and D18.
- **Handoff** — status, roster bullet, P10 content contract, two new cautions, next-step order.

## Facts of record

- Roster prose, 12-08 run: 854 words / 11 members. Minimum at budget: 11 × 365 = 4,015. Ratio 4.7.
- Per-member counts (core / mental / comms / rules / blind): R-01 25/16/11/31/12; R-02 18/11/14/30/13; R-03 14/12/8/24/12; R-04 14/14/9/25/12; R-05 18/10/12/27/10; R-06 18/13/11/27/14; R-07 17/10/9/25/8; R-08 14/13/9/24/9; R-09 16/11/11/26/11; R-10 18/12/11/26/13; R-11 19/9/10/26/12.
- Budget provenance: **75–140 words** and **3–4 bullets** are verbatim from [[Council of Experts Setup]] Stage 1 (lines 250–256). The **15-word bullet floor** and the **90–160 / 80–150** paragraph ranges are added by the implementation, because "substantive" and "dense" cannot be tested. Named as invented in module 01, in P1, and in the log.
- The 12-08 roster cannot be edited up to budget: the missing content is lineage, tradition-grounded prohibitions and rival naming, not padding.

## Verbatim

- "i want the roster complete with all the detail without compression or loss to the full extent of the word budget"
- Earlier in the chat: "#1 if roster is run from the ledger on output will all of the property detail about the individual personas still be available?"

## Follow-ups

- [ ] Regenerate the ancient-council roster at full budget through the new stage-01 gate; it is the prerequisite for `ho:clashesWith` having any data.
- [ ] Answer the partition axis question (P12) — perspective only, or perspective plus a prototype catalog.
- [ ] Decide P10–P13 (artifact count, run identity, partition, local names).
- [ ] Decide the 12-08 export's fate under adopt A.
- [ ] Check whether the 2026-12-07 adopt-A row exists in [[Decisions_Log]]; restore it if missing.
- [ ] Register `ho:` (D16) only after a live redirect target exists.

## Closing checklist

- [x] Harvest new ideas
- [x] Update `harvested_through`
- [x] Rewrite the workstream's Handoff note
- [ ] Set `status: archived`; set `continued_in` when the next chat starts
- [ ] Rename the chat in Copilot history with a `[CLOSED]` prefix and a pointer to this note

## Related

- [[Handoff - Catalog Partitioning and Run Outputs]] — forward-facing state; next step is now roster regeneration.
- [[2026-12-09 Output, Naming and Catalog Partitioning Session]] — the preceding chat: D14, D15, P10–P13.
- [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] — P1, D17, D18.
- [[ho-def.ttl]] — `ho:clashesWith`, `ho:dissentingMember`.
- [[Council of Experts Setup]] — the source of the budgets, quoted verbatim in module 01.
- [[copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261208-01.ledger.json]] — the compressed roster, now evidence for D17.
