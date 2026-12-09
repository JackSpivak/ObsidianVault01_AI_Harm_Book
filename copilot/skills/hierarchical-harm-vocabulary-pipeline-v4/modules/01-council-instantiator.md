# Module 01: Council Instantiator (V4)

## Objective
Build and calibrate a domain-specific council of experts whose perspectives generate genuine analytical tension without role duplication, persona drift, or high-altitude reductionism.

## Required Persona Structure
Every council member must include a three-part header and five dimensions:

### Header
- **Historical Figure:** Specific thinker, jurist, or domain theorist.
- **Tradition (`hovoc:tradition`):** Formal school, disciplinary lineage, and canonical corpus.
- **Archetype (`hovoc:archetype`):** Functional cognitive role on the council (do not collapse Tradition and Archetype into one label).

### Five Dimensions
1. **Core Perspective & Worldview:** Foundational ontological, epistemological, and normative commitments of the tradition.
2. **Mental Models & Frameworks:** Diagnostic distinctions, tests, and analytical lenses driven by the archetype.
3. **Communication Style & Voice:** Tone, cadence, and primary-source vocabulary tied to the figure's writings.
4. **Rules of Engagement:** Non-negotiable analytical checks, evidentiary standards, and anti-drift guardrails.
5. **Blind Spots & Council Friction:** Structural blind spots of the persona and specific rival traditions/archetypes on the roster that create theoretical friction.

## V4 Calibration Checklist
Before locking the roster:
- **Source Grounding:** Anchor each member in real texts, doctrines, or legal/disciplinary frameworks.
- **Schema Completeness:** Ensure all 5 dimensions are present for every member.
- **Distinctness Audit:** Verify that no two members share the same `(Tradition, Archetype)` pair or overlapping blind spots.
- **Edge-Case Stress Test:** Check how opposing archetypes read a hard boundary case in the target domain.
- **Scope Integrity Check (Anti-Reductionist):** Confirm each member's Rules of Engagement explicitly forbid collapsing concrete physical, relational, political, or institutional harms into a root metaphysical thesis alone. The member must be capable of reporting harms at the full scope documented by their primary texts.

## Ledger Output
Write all calibrated personas into `ledger.roster`, record `01-council-instantiator` in `ledger.completed_stages`, and set `ledger.active_stage` to `"02-domain-enumerator"`.
