---
fileClass: Reference
type: architecture
status: draft
tags: [ontology/harm, architecture, conventions]
aliases: [Harm Ontology Naming and Modeling Conventions, Ontology Naming and Modeling Conventions]
created: 2026-12-14
updated: 2026-12-14
---

# Naming and Modeling Conventions

*Cross-version naming/modeling rules. Version-specific schema details belong with the version's schema/technical notes.*

## Naming
- **Assessment vs. Determination:** Assessment = act/process of judging; Determination = recorded output (versioned/persistent) where that distinction is used.
- **Harm / Harmfulness / Remedy:** qualify as assessed/determined/imagined/perspectival where relevant; avoid using bare "harm" as an intrinsic property.
- **Causal boundary vs. Temporal horizon:** causal boundary = stop nodes / what is included in the chain; temporal horizon = time window considered. They are related but not interchangeable.
- **Version spelling:** use the padded release spelling `v0.03.01` for the active line (per existing vault convention).

## Modeling conventions (working)
- Prefer **explicit relations** over implied meaning in labels.
- Keep **neutral descriptive entities** distinct from **evaluative judgments**.
- Use **perspective/catalog mappings** rather than forcing one global category when traditions diverge.
- Treat DUL/upper-ontology alignments as explicit modeling choices; mark provisional alignments where unchecked.
- When a convention affects schema or shared practice, link the supporting decision in [[Decisions_Log]] or the relevant ledger item.

## References
- [[Harm Ontology v0.03.01 Draft Model]]
- [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[v0.03.01 - Feature Roadmap and Change Ledger]]