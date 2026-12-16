---
type: session
status: settled
created: 2026-12-15
session_date: "2026-12-15"
participants: [Author, "Copilot: opencode/big-pickle"]
workstream: Harm Ontology / pipeline v5 (top-down, framing and capture rules)
tags: [session, pipeline-v5, top-down, capture-rules, harm-category, judgment-signature, HISL]
related:
  - "[[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]]"
  - "[[Handoff - Pipeline v5 Top-Down Proposal]]"
  - "[[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]]"
  - "[[Design Note - Pipeline v5 - Top-Down Stage Table]]"
  - "[[Design Note - Pipeline v5 - Module Function Brief]]"
  - "[[Session - 2026-12-13 Pipeline v5 Top-Down Settlement]]"
  - "[[v0.03.01 — Feature Roadmap and Change Ledger]]"
---

# Session: Pipeline v5 top-down framing and capture rules

## Instruction

> Pipeline v5 top-down design continued. Read handoff. Start design discussion. Don't execute anything until I say so.

Follow-on in the same conversation: discuss the attached Harm Identity and Category Subsumption Tests note and the user's 0-6 top-down framing sketch; resolve the metadata-capture question; then apply agreed schema/naming fixes and log the HISL cluster.

## Summary

The conversation opened a new framing discussion (not a stage-table amendment): iterative top-down HarmCategory hierarchy development using the 9-dimension type-identity/subsumption test machinery from [[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]]. It clarified the capture model for proposal/admission/04 metadata, made one core-schema rename, corrected a drifted v5 draft description, and logged the Harm Impact-Scope-Locus Cluster (HISL) as a top-priority open issue. Full distillation: [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]].

## Decisions applied

1. **`ho:harmMechanism` renamed to `ho:harmCategoryMechanism`.** Kept in `ho:` (schema/definition namespace; `hovoc:` is the concept-instance namespace). Rejected "assessed..." rename because the property is category-level. Core schema (`ho-def.ttl`), v5 spec/modules/scripts/fixtures, and v5 design notes updated; v4/history not rewritten. Recorded as v5 `CHANGELOG.md` Edit 3.
2. **v5 draft description corrected.** `harm_category_mechanism` in the v5 stage table/module brief had drifted to "the injury this leaf names"; corrected to core schema meaning (causal pathway by which the harm is produced, as the source states it).

## Design clarifications (agreed direction; pending stage-table integration)

- **Three capture layers:** (1) citation/trace anchor (shared), (2) placement-judgment evidence (belongs/where/distinct/subsumption), (3) narrative-grounding material (what 04 may faithfully compose from). A citation is necessary for both but sufficient for neither.
- **Rule:** capture evidence at proposal/admission time; compose metadata at 04. 04 should be a constrained renderer/validator (render only from frozen source-visible material + admitted placement/edge decisions; no outside reconstruction; gap/fail rather than invent).
- **Placement-independence test:** safe to finalize early only if true under retag/promote-to-top/move/merge. Source-grounded + placement-independent → finalize early; placement-dependent/spec-shaped → derive after placement.
- **Proposed HarmCategory record = 4 buckets:** A trace/identity anchor; B 9-dimension judgment signature (structured JSON, human-readable + machine-checkable, stable keys); C early-finalized source-grounded narrative/provenance material; D placeholders for placement/process-derived fields.
- **9-dimension judgment signature** (from note §2) is the type-identity/subsumption surface; distinct from rich narrative annotation fields.

## Logged

- **S47 Harm Impact-Scope-Locus Cluster (HISL), TOP PRIORITY** in [[v0.03.01 — Feature Roadmap and Change Ledger]] — collisions/meaning drift across `ho:domainOfImpact`, `socialScope`, `developmentalAltitude`/Integral altitude, `moralCircle`, scope-validity axes, "harmful effect locus", note dims #1 Object Class / #9 Emergent Scope. Resolution needed at subject-level (HarmCategory type vs lens/perspective vs assessed-harm instance), enum/meaning, and mapping.

## Not settled

- 9-dimension-to-schema mapping (especially Mechanism Type vs `ho:harmCategoryMechanism`; Object Class / Emergent Scope vs `ho:domainOfImpact`).
- `domain_of_impact` enum/meaning reconciliation (HISL/S47).
- Proposal signature field timing (required at candidate admission / before promotion / 04-composed-only).
- Conversation dynamics for the 0–6 top-down sketch (deliberation+generation in one turn vs stage-separated).
- Module 04 contract rewrite to constrained-renderer/validator with field-status (`finalized_at_source` vs `derived_after_placement`).
- Stage table / module brief acceptance (still pending from 2026-12-13).

## Files changed

See [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]] §7.

## Next

1. Resolve HISL/S47 first (domain/impact/scope/locus collisions) before fixing `domain_of_impact` and mapping the 9 signature dimensions.
2. Map the 9 dimensions to existing/new/proposal-only fields; decide the `judgment_signature` JSON shape.
3. Decide proposal signature field timing (A/B/C/D buckets, admission vs promotion).
4. Return to the 0–6 framing sketch and decide conversation dynamics / stage boundaries.
5. Then integrate accepted capture/signature rules into [[Design Note - Pipeline v5 - Top-Down Stage Table]] / [[Design Note - Pipeline v5 - Module Function Brief]].
