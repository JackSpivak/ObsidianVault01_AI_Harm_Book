---
fileClass: Reference
type: architecture
status: draft
tags: [ontology/harm, architecture, schema, vocabulary]
aliases: [Schema Vocabulary Boundary, Harm Ontology Schema Vocabulary Boundary]
created: 2026-12-14
updated: 2026-12-14
---

# Schema / Vocabulary Boundary

*Cross-version boundary note for schema and vocabulary layers. This summarizes the split; the detailed working reference is the crosswalk/vocabulary notes.*

## Layer split (working)
- **`ho:`** — core ontology/schema layer (classes/properties; model structure). No perspective-catalog individuals.
- **`hosh:`** — shared hub/vocabulary structures used across perspectives (where applicable).
- **`hov:`** — perspective/tradition vocabulary layer.
- **`hovoc:` / catalog partitions** — perspective-specific catalog/vocabulary content (per existing crosswalk/partition decisions).

## Boundary rules (working)
- Do not put perspective-catalog individuals into `ho-def.ttl` core schema.
- Keep mapping/crosswalk semantics explicit; do not assume SKOS mapping inheritance unless a closure/materialization rule is declared.
- Namespace/export/partition decisions should be recorded in [[Decisions_Log]] and reflected in the canonical ledger / handoffs.

## Authoritative / related references
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Handoff - Catalog Partitioning and Run Outputs]]
- [[Handoff - Mapping Edges and Catalog Conformance]]
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[ho-def.ttl]]
- [[v0.03.01 - Feature Roadmap and Change Ledger]]