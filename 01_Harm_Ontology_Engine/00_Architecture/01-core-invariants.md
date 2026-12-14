---
fileClass: Reference
type: architecture
status: draft
tags: [ontology/harm, architecture, invariants]
aliases: [Harm Ontology Core Invariants, Ontology Core Invariants]
created: 2026-12-14
updated: 2026-12-14
---

# Core Invariants

*Cross-version constraints the Harm Ontology should preserve. When an invariant is settled/changed, record it in [[Decisions_Log]] and link the relevant ledger item.*

## Invariants (working)
1. **Harm is an assessment, not an intrinsic property.** "Harmful" is a judgment made under a perspective/standard/horizon, not a bare fact about an entity.
2. **Neutral backbone first.** Factors, roles, effects, and situations should be representable without smuggling in a final verdict.
3. **Perspective-relative plurality is first-class.** Different perspectives/traditions may classify the same case differently; divergence is representable, not erased.
4. **Assessment is explicit.** Claims should be traceable to an assessment/determination context (who/which lens, under what standard, over what horizon/scope).
5. **Horizon/scope matters.** Bounding choices (temporal horizon, causal boundary, included/excluded factors) can change the verdict and must be representable.
6. **No silent completeness.** Missingness/uncertainty/dispute is representable; absence of a claim is not treated as evidence of absence.
7. **Separation of concerns.** Core model, judging layer, perspective catalogs/vocabularies, schema/technical artifacts, and release-specific design notes evolve with clear boundaries.
8. **No-drift governance.** Canonical decisions live in [[Decisions_Log]]; canonical prioritization lives in the global ledger [[v0.03.01 - Feature Roadmap and Change Ledger]]; version release plans are views only.

## Sources / related notes
- [[Harm Ontology - Architectural Compass]]
- [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]]
- [[Design Note - Perspectives, Disciplines, Traditions and Agency (open)]]
- [[Decisions_Log]]