# Session Note - v5 Pipeline Aristotle/Peripatetic Coverage & Articulation Rules (2026-12-16)

**Run:** `hovoc-v5-classical-council-20261216` (v5 classical council)
**Stage at session start:** stage 02 close-out (gate pass, 37 proposals; 36 proposed, 1 rejected in place); stage 02 not complete for council; 02b/03/03a/03b/04/05 not started.
**Session focus:** resume from stage 02 close-out; test Aristotle/Peripatetic extraction for top-level organizing harm categories; refine v5 skill rules; distill design notes.

## What happened

- Resumed from `hovoc-v5-classical-council-20261216-stage02-closeout.md` and stage 01 ledger.
- Confirmed no gate dropped Aristotle (M01) proposals: 4 proposed (1 grouping, 3 leaves). Identified weaknesses: only NE V scanned; other Aristotle boundary texts unscanned/unverified; Rhetoric missing from M01 boundary despite relevance.
- Explained G-P1 (`check-proposals.ps1`): checks proposal required fields, quote-record shape, trace_attests, and boundary-name membership; does not check whether quote words appear in source text. "Resolvable" is not explicitly defined in skill.
- Dry-run Aristotelian scans (temp files outside vault) found strong top target-axis candidates in NE I.8 / Rhetoric I.5 and additional bearer-scope / transaction / culpability divisions in Rhetoric I.13 / NE V.2 / NE V.8.
- User correction/refinement: axis/facet is a principle of division (Sense A), not the category itself (Sense B). Top-level categories must be articulated as harm categories (setback + valued target + bearer/scope), not bare target/distinction labels.
- User requested skill changes after draft rules were shown and approved.

## Skill changes applied (v5 only)

- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/SKILL.md`: added harm-category bridge rule; relevance-first stage 01 boundary selection (`relevance_reason`); rewrote stage 02 with G-P0 executable coverage loop (`coverage_map[]`, `scan_cursor`, checkpoint/resume), four scan passes, inventory-before-placement, articulated harm-category rule, required `harm_reading`/`axis`, contiguous passage rule, gate->next-action mapping.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/01-council-instantiator.md`: relevance-first boundary method; commentary-as-map / primary-text-anchor rule; `relevance_reason` / `cites_foundational_texts`.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/02-domain-enumerator.md`: full rewrite for coverage loop, hit inventory dispositions, provisional placement, Pass A/B synthesis after coverage, harm-reading bridge, category articulation.
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/ledger-schema.json`: minimal optional additions (`coverage_map`, `scan_cursor`, boundary `relevance_reason`, proposal `axis`/`category_form`/`harm_reading`, raw-inventory scan/placement fields).
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md`: Edit 21.

Compatibility check: `scripts/check-proposals.ps1` on `hovoc-v5-classical-council-20261216-stage01.ledger.json` still passes (`G-P1=pass G-P2=pass`).

## Design distillation

- Created [[Harm Category Pipeline Skill v5 Design Notes - Part 3 - Full-Corpus Coverage, Harm-Category Articulation, and Organizing Axes]].

## Open decisions / blockers (carry forward)

- Padmasambhava (M08) source/rights: public-domain primary locator for Gter ma gSang sngags lung gi bang mdzod / `sbas don gter gyi bang mdzod`? If not confirmable, mark `verified: false` and exclude from stage 02 citation/proposal.
- Marpa (M07): transmitted-Tilopa-only vs Tilopa included in Marpa's boundary (and Socrates direct-vs-via-Plato scope, non-blocking).
- Stage 02 close-out: close as-is (proposal gate passed) or run a verification pass for unverified boundary entries before 02b.
- Script gap (intentional): `check-proposals.ps1` does not enforce G-P0 or new `harm_reading`/axis/articulation requirements; no quote-in-source-text check.

## Suggested next move

1. Resolve the three stage-02 close-out decisions above.
2. Repair/extend stage 02 for the active run under new rules (start with Aristotle M01 boundary relevance pass + full-corpus coverage map), then re-run G-P1/G-P2 (and procedural G-P0).
3. Consider extending scripts for G-P0 + harm_reading/articulation/contiguous-passage checks after rule stabilizes.
