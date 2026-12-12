---
type: issue
status: open
run: ancient-council__2026-12-12-opening-share-fresh
module_suspect: 02-domain-enumerator (inventory instruction and trace rules); possibly the per-member prompt used in the run
created: 2026-12-12
tags: [issue, pipeline/enumeration, provenance]
---

# Issue - Persona Drift and Trace Quality in Stage 02

## What was observed
- Stage 02 was run under the Opening Share Rule (v1), one isolated subagent per member, Haiku 5.5, seed a3f1.
- **R-10 (Padmasambhava, Nyingma Vajrayana)** returned inventory drawn mainly from Pali/Sanskrit Buddhism (Four Noble Truths, Abhidharma, *Vimalakirti Nirdesha Sutra*, Dudjom Rinpoche) rather than the terma and Padmasambhava material its persona names. Terms (dukkha, kleshas, upaya) are standard Buddhist vocabulary, not the persona's.
- **R-11 (Marpa, Kagyu Mahamudra)** returned five categories, all "untraced", and an untraced higher category. No checkable source is given for any category.
- **R-02, R-05, R-06, R-09** cite chapter, section or line numbers that have not been verified. R-09's Analects 3.4, 3.26 and 12.22 are cited with confidence the batch does not justify.
- Earlier opening-share batch (ancient-council__2026-12-12, deleted) showed the same pattern for R-03, R-06, R-10 and R-11.

## Why it matters
- The rule is meant to produce tradition-specific, traceable categories. If a member's output departs from its persona, the comparison measures model knowledge, not the persona.
- Untraced output is permitted by the rule, but it means the member contributes nothing checkable.

## Candidate causes (not yet decided)
1. **02-domain-enumerator.md:** the Phase 1 instruction asks for "every distinct verb of injury" with a source anchor, which invites the model to draw on general knowledge of the tradition rather than the persona.
2. **Per-member prompt:** the run gave the persona inline but did not forbid drawing on the tradition beyond it. Stating the constraint explicitly might reduce drift.
3. **Model:** Haiku 5.5 may recall canonical Buddhist material more readily than Nyingma terma texts, which are less widely represented.

## Proposed resolution (author's call)
- Decide whether persona-constrained enumeration should be a stated rule in 02, with a gate that checks each inventory term against the member's own dimensions.
- Decide whether `untraced` output should count toward the minimum (it currently does not, under the rule as drafted).
- Decide whether drifted inventories should be excluded or kept with a flag (the current run keeps them, flagged).

## Status
Open. The run continues with returned inventories kept as returned and flagged.
