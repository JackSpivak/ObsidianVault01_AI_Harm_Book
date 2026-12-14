# Harm Ontology v0.03.01 Design Guide: Vision, Principles, Commitments, Rationale

**Status:** Living design guide (pre-TTL working spec; reconciled in place)  
**Version:** v0.03.01  
**Related Indexes:** [[_Harm Ontology v0.03.01 Bookmark Index]]  
**Related architecture:** [[Harm Ontology - Architectural Compass]]  
**Supersedes:** Prior v1/v2/v3 structural assumptions that treated harm as an ontic/intrinsic object.

> Pre-TTL rule (settled 2026-12-14, [[Decisions_Log]]): this guide is the normative/intended design. The v0.03.01 Compendium is the living working spec / conceptual implementation record, updated in place (inconsistencies resolved, not appended). Until a model scope is instantiated in stable TTL, the compendium is authoritative for the current decided/conceptual model; when a scope is instantiated in stable TTL, TTL becomes source of truth for that scope and the corresponding compendium content becomes generated or mechanically checked.

---

## 1. Vision & Core Premise

Harm Ontology v0.03.01 establishes a radically honest, epistemically grounded foundation for modeling harm, risk, and structural impact across disciplines.

The foundational commitment of v0.03.01 is simple and non-negotiable: **Harm is an assessment, never an intrinsic property.**

There are no objective, ontic "harms" floating in physical reality. A physical event (such as a storm, a chemical reaction, or an algorithmic denial of service) is neutrally real. Whether that event, process, or structure counts as "harmful" - and how contributions to it are attributed - is **inevitably an assessment made from a perspective**.

---

## 2. Core Principles & Commitments

1. **Describe vs. Classify:** Theories of harm and discipline perspectives *describe and judge* situations; they do not classify intrinsic properties of the universe as "harmful" or "harmless."
2. **Assessment-Everywhere Architecture:** All evaluations of valence (harmful/beneficial), cause (attribution), and responsibility are modeled as first-class assessments (`HarmAssessment`, `CausalAssessment`) linked to an evaluating perspective.
3. **The Thin Container Pattern:** Complex groupings - such as causal assemblies (`FactorAssembly`) or causal chains - are treated as "thin containers" (an identifier and label only). Their membership, sufficiency, boundaries, and omissions are never asserted as objective facts; they are supplied entirely by competing or aligned assessments.
4. **Perspective-Relative Worldviews:** Every evaluation is anchored to a `PerspectiveType` (the tradition, lens, or discipline framework) and instantiated via a `PerspectiveSpecification` (the specific analytical snapshot or "shot").
5. **Open World & Explicit Missingness:** The schema assumes an open world where omissions, blind spots, and unstated assumptions are first-class objects of inquiry rather than hidden edge cases.

---

## 3. Rationale: Abandoning Ontic Harm

Earlier iterations of harm ontologies attempted to maintain taxonomic trees of "harm types" (e.g., somatic, psychological, pecuniary) as intrinsic classes of things. This created an unresolvable philosophical trap: the same event (such as cutting down a forest) would simultaneously have to be classified as both "environmental harm" (under an ecological lens) and "economic benefit" (under a resource extraction lens), generating logical contradictions in an OWL reasoner.

v0.03.01 resolves this by removing "Harm" as a first-class class. Instead:
- **Reality is neutral:** Acts, processes, omissions, conditions, and structures are represented as neutral **Factors** and **Effects**.
- **Judgments are perspectival:** When an institution or discipline evaluates reality, it generates a **HarmAssessment** against a stated Evaluative Standard, utilizing its own conceptual vocabulary (its "Spoke" scheme).
- **Disagreement is structural:** Divergent verdicts between disciplines (e.g., legal liability versus economic efficiency) are represented natively as first-class divergences between assessments, preserving multidisciplinary integrity without forcing a false consensus.

---

## 4. Architectural Layers

- **Layer 1 (Neutral Backbone):** `Factor`, `Effect`, `FactorAssembly` (thin container), `CausalRole`. Completely valence-neutral.
- **Layer 2 (Perspectival & Judging Layer):** `PerspectiveType`, `PerspectiveSpecification`, `HarmAssessment`, `CausalAssessment`. Handles the machinery of evaluation, standards, horizons, and scope.
- **Layer 3 (Discipline Modules & Vocabularies):** SKOS concept schemes (e.g. `eco:`, `law:`, `int:`) attached via the Hub-and-Spoke pattern, allowing individual disciplines/traditions to extend the ontology with their own vocabulary while mapping to shared structure.

For cross-version boundaries and conventions, see [[Harm Ontology - Architectural Compass]], [[02-naming-and-modeling-conventions]], and [[03-schema-vocabulary-boundary]].

---

## 5. Settled Model Commitments (centralized)

*Summaries only; canonical decision records remain in [[Decisions_Log]].*

### 5.1 Assessment / Determination lifecycle (Settled 2026-12-02)
- A `HarmAssessment` is modeled as an ongoing activity/process. Its completion is determined organically by the presence of a linked output artifact (`HarmDetermination`), not by a complex internal state machine.
- A `HarmDetermination` records one of three outcome types:
  1. **Positive assignment** of a specific `PerspectivalHarmCategory` (leaf or mid-tier in the SKOS hierarchy).
  2. **Neutral / non-harmful finding**.
  3. **Failed / inconclusive investigation**.
- Source: [[Decisions_Log]] (2026-12-02, "Assessment completion and HarmDetermination outcomes"); [[Harm Ontology v0.03.01 Draft Model]].

### 5.2 Category/catalog structure and perspective plurality (Settled 2026-12-02; revises 2026-11-28)
- Category hierarchies may be **perspective-unique**; some core concepts may span multiple perspectives.
- Catalogs/concept schemes may host perspective-specific category branches alongside shared core concepts.
- The earlier "one shared `skos:broader` tree for all categories (for now)" rule (2026-11-28) is **superseded** by this revised decision.
- Source: [[Decisions_Log]] (2026-12-02, "Reopened & Revised: Category hierarchy can be perspective-unique, spanned by core concepts").

### 5.3 Vocabulary ownership / one home per category (Settled 2026-12-07; amended 2026-12-10)
- One home per `PerspectivalHarmCategory` (one catalog/scheme home via `PerspectiveType hasVocabulary skos:ConceptScheme`).
- Home and origin are one fact; origin history in `skos:historyNote`.
- No shared harm categories in the vocabulary layer; a scheme must not contain categories from two perspectives.
- Sharing/similarity is stated only by mapping edges, not by duplicate/shared category membership.
- No asserted `skos:broader` crosses a catalog. Where a true parent sits in another catalog, use `skos:broadMatch`/`skos:narrowMatch` and accept the entailed `broader` as specified.
- `skos:exactMatch` is never asserted inside one catalog. `skos:closeMatch` may be asserted inside or across catalogs per the amended rule (symmetric, not transitive; no home change).
- Source: [[Decisions_Log]] (2026-12-07 "Adopt A..." and 2026-12-10 mapping amendment); [[Handoff - Hub and Spoke Tradition Vocabulary]].

### 5.4 Membership source-of-record (Settled 2026-11-28)
- The ontology assertion `PerspectiveType usesHarmCategory PerspectivalHarmCategory` is the single stored record of membership.
- `skos:inScheme` is generated from it and checked (never hand-edited as a parallel record); validation fails on stale/orphan mismatch.
- Source: [[Decisions_Log]] (2026-11-28).

### 5.5 Namespace / layer boundary (Settled 2026-11-28, 2026-12-09)
- `ho:` is the model/schema layer (classes and properties). `hovoc:` holds vocabulary-layer individuals only (schemes/categories and pipeline records as specified), not property/class definitions.
- Detailed boundary and naming rules: [[03-schema-vocabulary-boundary]], [[02-naming-and-modeling-conventions]], [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]].
- Source: [[Decisions_Log]] (2026-11-28, 2026-12-09); [[ho-def.ttl]].

---

## 6. Vocabulary Layer: Hub-and-Spoke Commitment (settled direction)

The vocabulary layer is committed to a **hub-and-spoke** model.

- **Hubs** (`hov:`) are plain-named, cross-discipline reconciliation points: they document one ontology property/class concept and reconcile discipline-local terms for it.
- **Spokes** (discipline/tradition schemes such as `law:`, `eth:`, `phil:`, `int:`, etc.) preserve each discipline's own terminology, definitions, and narrative.
- A spoke belongs to one discipline scheme and maps to a hub; mappings use explicit grades (`exactMatch`, `closeMatch`, `broadMatch`, `narrowMatch`, `relatedMatch`) with scope notes/provenance.
- Convergence is derived from mappings/provenance, not asserted by fiat.
- This model supports multidisciplinary comparison without forcing false synonymy or a single universal vocabulary.

Sources: [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]; [[Handoff - Hub and Spoke Tradition Vocabulary]]; [[Decisions_Log]] (2026-12-07 Adopt A).

---

## 7. v0.03.01 Instantiation Targets (active design targets)

*These are explicit v0.03.01 targets. Items here are not all settled as mechanisms yet; when settled, record in [[Decisions_Log]] and update this guide/compendium in place.*

### 7.1 Hub semantics and recognition (target)
- Instantiate how hubs are recognized and represented in v0.03.01: clarify whether a given hub functions as a facet, an orthogonal view axis, a classification lens over spoke vocabularies, or a typed combination.
- Define hub construction/recognition rules: identification criteria, naming, scope, versioning, provenance, and relation to spoke terms.
- Define how hub/spoke mappings are authored/reviewed (including mapping-grade discipline and evidence).

### 7.2 Core-model bridge for testable mapping (target)
- Instantiate the mechanism for attaching hubs/spokes (and appropriate bridging/mapping relations) to the core model and judging layer.
- The bridge must make scenario/text mappings traceable: which text claim maps to which factor/effect/role/assessment/category, through which spoke term/hub, under which perspective.
- Support explicit gap/divergence reporting (unmapped claims, conflicting mappings, missing hub/spoke coverage), not silent omission.

### 7.3 Real-world scenario mapping test (target)
- v0.03.01 should be testable by mapping against real-world situation/scenario example texts.
- A mapping run should produce inspectable outputs: candidate mappings, perspective-specific category assignments, divergences, and unresolved gaps.
- This target is the practical validation path for the hub-and-spoke + core-model bridge design.

**Detail to be added:** after importing the detailed hub-and-spoke structure/implementation/examples discussion, add a short reconciled narrative here with links to that discussion/design note (do not paste raw transcript into the guide).

---

## 8. Source-of-Truth / Living-Doc Rule

- **Design Guide:** normative intent (this note).
- **Compendium (planned/in progress):** living, hand-maintained working spec / conceptual implementation record for v0.03.01; reconciled in place.
- **Decisions_Log:** canonical settled decision register.
- **Ledger:** canonical prioritization/roadmap ([[v0.03.01 - Feature Roadmap and Change Ledger]]); version release plans are views only.
- **TTL/schema:** partial/experimental until instantiated; becomes source of truth per instantiated scope (see pre-TTL rule above).

## References
- [[Decisions_Log]]
- [[Harm Ontology - Architectural Compass]]
- [[Harm Ontology v0.03.01 Draft Model]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[Handoff - Catalog Partitioning and Run Outputs]]
- [[Handoff - Mapping Edges and Catalog Conformance]]
- [[v0.03.01 - Feature Roadmap and Change Ledger]]
- [[Release Plan - v0.03.01]]