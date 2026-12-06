---
fileClass: DesignIdea
type: design-idea
status: seed
decision_ref:
bookmark: draft
kind: ontology
kind_status: provisional
canonical_id:
territory: new
revisits:
tags:
  - ontology/vocabulary
  - ontology/skos
aliases:
  - AIAAIC crosswalk
  - aiaaic-harm-taxonomy
created: 2026-12-06 3:09 PM
---

# Design Idea - Import AIAAIC as a Graded SKOS Catalog

## Why this is distinct
- AIAAIC is the best-developed substrate taxonomy available to the project, but importing it as OWL classes would repeat the failure the [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]] describes: intrinsic harm classes collide in the reasoner as soon as one event fits two lenses.
- This proposes the alternative: one `skos:ConceptScheme` with graded mappings, so AIAAIC becomes one catalog among catalogs rather than the spine.

## Anticipated direction
- Create `aiaaic-harm-taxonomy` as a `skos:ConceptScheme`: nine `hovoc:PerspectivalHarmCategory` top concepts, 69 `skos:narrower`. Perspective line: "human-centred AI incident annotation, 2024."
- Map to hubs at mixed strength, keeping the specific-harm grain as the operational level.
- Re-home the three mechanism-like specifics (see [[AIAAIC Nine Harm Types - Structure, Coverage and Misfit]]) to `ho:CausalRole` rather than to a harm category.

## Conceptual territory
- `hovoc:` vocabulary layer, `skos:ConceptScheme`, graded mapping (exact / close / broad / narrow / related), `ho:AffectedEntity`, `AssessedHarm` vs `AssessedImaginedHarm`.

## The choice
How should AIAAIC enter the ontology: as mirrored OWL classes, as one graded SKOS catalog, or not at all (cited only in prose)?

## Options considered
1. **OWL classes mirroring the nine.** Rejected: reintroduces intrinsic harm types and open-world friction; AIAAIC's own overlaps become contradictions.
2. **One SKOS catalog with graded mappings.** Preferred: keeps AIAAIC flat and perspectival, preserves its specific-harm grain, and lets other taxonomies sit alongside it.
3. **Prose citation only.** Safe but loses the operational vocabulary and the 69 definitions.

## Summary
- **Grade the mappings, don't force them.** `exactMatch` only where the value axis genuinely coincides (Physical, Environmental, Reputational). `broadMatch` for the four overloaded types (Autonomy, Psychological, Societal and Cultural, Human Rights). `narrowMatch` where the family is wider (Material, Epistemic, Structural). **No match** for Existential.
- **Keep five hubs AIAAIC under-institutionalises** — epistemic, structural, relational, cultural/sacred, existential. Without explicit targets, AIAAIC's fragments would silently define the ontology's scope.
- **Borrow its operational grain where it is stronger.** Its 11 enumerated rights and 9 environmental specifics are real content the 13-family table lacks; they belong as specific-harm rows under the normative and environmental families.
- **Annotate bearer and modality on every mapped row.** `AffectedEntity` for the victim/business/society switch; `AssessedHarm` vs `AssessedImaginedHarm` plus `ho:atHorizon` for "actual or potential".
- **Do not import its Autonomy type wholesale as the agency family.** Three of its four specifics are property and identity rights (IP/copyright, personality rights, impersonation), which belong under material and normative.

## Original wording
> "now compare the AIAAIC harm families with those identified above"
- **Attribution:** Author
- **Source:** Copilot chat, 2026-12-05 00:12 — [[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]
- **External references:** Abercrombie et al., arXiv:2407.01294v2; [[Interdisciplinary_Harm_Ontology_Compendium v2]]; [[Harm Ontology v0.03.01 Draft Model]].

## Real-world examples
- An AIAAIC incident record tagged *Societal and Cultural → Societal inequality* would map to the structural hub, not to the societal type as a whole — the graded mapping is what makes that possible without deleting the original tag.

## Why it matters to the book
> [!todo] needs author review

## Open questions
- Does `exactMatch` require a shared definition, or is a shared label enough? (Label-only matching would make Physical exact by name but not by extent.)
- Which of the 69 specifics are worth carrying as narrower concepts, and which should collapse to `ObjectOfHarm` or `AffectedEntity` values?
- Does "actual or potential" belong on the concept, the incident annotation, or the `HarmDetermination`?

## Implementation
<!-- build state and what is pending; leave empty until decided -->
-

## Development notes
### 2026-12-06 — harvested
- Proposed from the 2026-12-05 comparison; nothing designed or decided.

## Follow-on notes
-

## Related
- [[AIAAIC Nine Harm Types - Structure, Coverage and Misfit]]
- [[Harm Grammar - Value Axis, Substrate Axis and Six Working Terms]]
- [[Design Idea - Vocabulary Placement - Narrative, OWL Classes or Mixed]]
- [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]]

## Confirmation
- **Kind:** ontology (provisional; confirmed by the author only)
- **kind_status:** provisional
- **Source:** (none yet)
- **Author's words:** (none)
- **Date confirmed:** (none)
