---
canonical_id: harm-ontology-bookmark-index
type: index
status: developing
tags: [index/bookmarks, ontology/harm]
aliases: [Harm Ontology Bookmark Index, HO Index]
created: 2026-11-14
---

# Harm Ontology — Bookmark Index

*A living table of contents for designing the perspective-relative harm ontology. It describes what has been found. It doesn't limit what can be found next.* Maintained under the bookmark-index-maintainer rules (`.claude/skills/bookmark-index-maintainer/SKILL.md`). Registered in the [[_Master Bookmark Index]]. Prefix `HO-`.

**Releases:** [[_Harm Ontology v0.03.01 Bookmark Index|v0.03.01]] (active). The frozen v1.0 archive (`v0.01.00/`) gets its own iteration index when the archive is created.

**Architecture (cross-version):** [[Harm Ontology - Architectural Compass]] (guiding light / organization rule) · folder `01_Harm_Ontology_Engine/00_Architecture/` · canonical ledger [[v0.03.01 - Feature Roadmap and Change Ledger]]

## Bookmarks
Click the arrow beside an item to open or close its branch.

- [[HO-000 Harm as Perspective-Relative Assessment|HO-000 — Root: harm as perspective-relative assessment]]: theories of harm describe harm rather than classify it. Neutral factors, roles and effects are judged by assessments taken from perspectives.
	- **HO-I — Core model** (tier, no page of its own): what exists in a harm situation (neutral of verdicts).
		- [[HO-I.a Factor and CausalRole|HO-I.a — Factor and CausalRole]]: neutral factors (Act, Process, Omission, Condition, Structure, Risk) bear roles in specific causal chains.
			- [[HO-006 Causal Chain - an Assessed Selection with a Horizon|HO-006 — Causal chain]] (also under top-level HO-006; v4 proposed): the missing Chain class that CausalRole refers to.
		- [[HO-I.b Effect and Cascades|HO-I.b — Effect and cascades]]: neutral effects with AffectedEntity-specific properties. Effects can bear roles and lead to further effects.
		- [[HO-I.c Phenomenality - Observability and Experienceability|HO-I.c — Phenomenality]]: Phenomenal / NonPhenomenal / ConditionallyPhenomenal, applied separately to observability and experienceability.
	- **HO-II — Judging layer** (tier): how anything comes to count as harmful or beneficial.
		- [[HO-II.a Assessment and Evaluative Standard|HO-II.a — Assessment and evaluative standard]]: each assessment is one judgment, made under a standard (formerly "theory of harm").
		- [[HO-II.b Assessment Horizon - the Sai Weng Trap|HO-II.b — Assessment horizon: the Sai Weng trap]]: whoever sets the horizon sets the verdict.
		- [[HO-II.c Judgment as Assessment - Reasoning over Precedent|HO-II.c — Judgment as assessment]]: a court judgment is an assessment with authority, procedure, ratio and finality.
		- [[HO-II.d Perspective - Ten Optional Properties|HO-II.d — Perspective]]: the photographic model (position, time, optics, purpose, operator).
				- [[PerspectiveStructure 0.01|HO-II.d.1 — PerspectiveStructure 0.01]]: base state of the PerspectiveType (the lens tradition a Perspective instantiates). Eight attribute groups, each marked object / annotation / datatype. Under seven-council review.
					- [[v-0.01 ClassicalCouncil Review of - PerspectiveStructure 0.01|HO-II.d.1.a — Classical Council review]]: proposes a Stance group, the four causes as the basis of Aim, splitting status, constitutive blind spots, misnaming and effect on holder.
					- [[v-0.01 EthicsCouncil Review of - PerspectiveStructure 0.01|HO-II.d.1.b — Ethics Council review]]: proposes a Normative core group, moral circle as a third scope axis, interests / costs / voice split, and legitimacy conditions on authority.
					- [[v-0.01 LegalCouncil Review of - PerspectiveStructure 0.01|HO-II.d.1.c — Legal Council review]]: proposes an Institutional group, the description/evaluation split, date-stamped meanings and procedural integrity (Fuller's eight desiderata).
					- [[v-0.01 LogicCouncil Review of - PerspectiveStructure 0.01|HO-II.d.1.d — Logic Council review]]: proposes corroboration and calibration instead of verification, accountability locus (rule by Nobody), family-resemblance concepts, and two pruning rules (minimal core, pragmatic test).
					- [[v-0.01 PhysicsCouncil Review of - PerspectiveStructure 0.01|HO-II.d.1.e — Physics Council review]]: proposes invariants and transformation rules (a test for perspectival vs factual divergence), performativity and feedback, scale of validity, anomalies and observer cost.
					- [[v-0.01 SciFiCouncil Review of - PerspectiveStructure 0.01|HO-II.d.1.f — Sci-Fi Council review]] (physics-bounded): proposes a Subject's side group, Power and Infrastructure facets, accepted harm as distinct from blind spots, and manipulability.
					- [[v-0.01 CognitiveCouncil Review of - PerspectiveStructure 0.01|HO-II.d.1.g — Cognitive Council review]]: proposes AI systems as recordable lenses (training provenance), suppressors as a fourth kind of blind spot, precision weighting, intent weighting, stance toward the object, and degeneracy as a Divergence subtype.
				- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes|HO-II.d.2 — Vocabulary crosswalk]]: hub-and-spoke vocabulary (SKOS concept hubs, discipline schemes, graded mappings), separating the ontology, profiles and vocabulary layers. Worked example: congruence across five disciplines.
					- [[Integral Altitude Scale|HO-II.d.2.a — Integral altitude scale]]: Wilber's scale as value records: 4 bands (= Gilligan's stages), 6 Gebser stages, 12 colours; primary-text verification noted per level.
				- [[PerspectiveStructure Proposal Draft 3.1|HO-II.d.3 — PerspectiveStructure 0.02]]: consolidated PerspectiveType ("tradition"): minimal core, 12 display groups, 2 profiles; Perspective as abstract umbrella over PerspectiveType and PerspectiveSpecification; placed in v3.
		- [[HO-II.e Missingness Statuses and Domain Profiles|HO-II.e — Missingness and domain profiles]]: open world, SHACL "addressed, not known", Unknown / NotApplicable / Undisclosed / Disputed / Pending.
	- **HO-III — Meta layer** (tier): relations between judgments, and to other vocabularies.
		- [[HO-III.a Divergence and Integration - True but Partial|HO-III.a — Divergence and integration]]: typed disagreement between assessments. The main value-add.
		- [[HO-III.b Reusing Expert Domain Vocabularies|HO-III.b — Reusing expert vocabularies]]: map by default, reference identifiers, import only small cores.
- [[HO-001 Harm by Habituation and Captured Assent|HO-001 — Harm by habituation and captured assent]]: AI's typical harm may be the self you are trained into, not a loss you suffer.
- [[HO-002 Ontology Stress-Test Suite|HO-002 — Ontology stress-test suite]]: the one place where the model is tested against hard cases (Pass / Partial / Fail / Untested). It turns design claims into tests.
	- [[HO-002.a Assessment-Everywhere Test Strategy|HO-002.a — Assessment-everywhere test strategy]]: competency questions with pass criteria written in advance, variant A vs B, toy case then Horizon, non-expert query test for silent omission.
- [[HO-003 Causal Assembly - the Perfect Storm|HO-003 — Causal assembly: the perfect storm]]: factors `participatesIn` a jointly sufficient assembly. Engineered or exploited assemblies of harmless parts are an attack vector.
- [[HO-004 Criticality, Leverage and the Limits of Scope|HO-004 — Criticality, leverage and the limits of scope]]: time makes the model asymmetric (settled past, open future). Scope can never be asserted complete; inclusion by leverage, not only magnitude; sensitivity as an attack vector.
- [[HO-005 Assessed Membership and Systematic Omission|HO-005 — Assessed membership and systematic omission]]: which factors count as causes is itself assessed, and omission is the norm. Re-attribution cases as the test method. Revises HO-003 (pending).
	- [[HO-002.a Assessment-Everywhere Test Strategy|HO-002.a — Assessment-everywhere test strategy]] (also under HO-002): tests HO-005's pending items.
- [[HO-006 Causal Chain - an Assessed Selection with a Horizon|HO-006 — Causal chain: an assessed selection with a horizon]] (**v4 proposed**, not decided): v3 has CausalRole "in one chain" but no Chain class. A thin Chain, bounded by a horizon (finite `maxHorizon`), with horizon part of the claim key. (also under HO-I.a)

- **Ontology notes from the 2026-12-03 sweep** (batch branch, no page of its own; HO-007 to HO-033): 27 notes confirmed out of the inbox by classify table [[CT-2026-12-03-1]]. Held as one branch so the batch stays visible; re-place into the tiers above as each is reviewed.
	- [[HO-007 Assessor Situation and Standpoint|HO-007 - Assessor situation and standpoint]]: harm looks different from a billionaire's position and a destitute one, and values alone do not explain the gap.
	- [[HO-008 Capability Approach - Sen and Nussbaum|HO-008 - Capability approach]]: Sen and Nussbaum judge well-being by what people can do and be, not by income or reported happiness.
	- [[HO-009 Cascading and Secondary Harms|HO-009 - Cascading and secondary harms]]: a lost job leads to missed rent, eviction and ill health; the ontology must say where a cascade ends.
	- [[HO-010 Causal Chains - Occurrents, Participants and Completeness Validation|HO-010 - Causal chains]]: a chain is a structure whose members are linked by object properties; completeness is a separate, SHACL-layered judgment.
	- [[HO-011 Circumstance, Situation, Description and Networks|HO-011 - Circumstance and situation]]: a circumstance is a collection of events; a situation is the subset of circumstances that satisfies some description.
	- [[HO-012 Classical Philosophy Harm Taxonomy|HO-012 - Classical philosophy taxonomy]]: 20 harms from four schools, four per council member, under four super-classes.
	- [[HO-013 Competency Questions per Entity Kind|HO-013 - Competency questions per entity kind]]: each kind of entity may be harmful for different reasons, which one shared question set would hide.
	- [[HO-014 Dreams and Mischief - Boundary Tests of Harm|HO-014 - Dreams and mischief]]: boundary tests asking whether a dream can harm, and whether the ontology holds harm carried by experience alone.
	- [[HO-015 Entities of Harmfulness and Carefulness|HO-015 - Entities of harmfulness]]: what are all the entities involved in harmfulness, and all those involved in carefulness.
	- [[HO-016 External AI-Risk Ontologies - Alignment and Additions for Harm Ontology v3|HO-016 - External AI-risk ontologies]]: the AIRO-family work models risk management, not harm the way this project does; what to borrow and what to add.
	- [[HO-017 Harm as Setback to What Is Valued - Perspective Value Articulation|HO-017 - Harm as setback]]: harm is a setback to something valued, so it looks different from each perspective's values.
	- [[HO-018 Harmfulness as a State|HO-018 - Harmfulness as a state]]: two harmless parts can be harmful together under the right conditions, as with binary and chemical weapons.
	- [[HO-019 Harmfulness as Dispositional Capacity and DUL Mapping|HO-019 - Dispositional capacity]]: harmfulness is the disposition or propensity for future harm, mapped to DUL.
	- [[HO-020 Harmfulness Is an Assessment - Storm, Gun and Reified Class|HO-020 - Harmfulness is an assessment]]: calling a storm or a gun harmful is always a judgment about a mechanism, never a property.
	- [[HO-021 Harm-Opportunity Tension and Weighing|HO-021 - Harm-opportunity tension]]: if every harm is an opportunity and every opportunity a harm, weigh both against values.
	- [[HO-022 Imagined Harm - Temporal Split and Evidentiary Grounding|HO-022 - Imagined harm]]: forecasts are not records, so `AssessedHarm` is limited to past and present harm.
	- [[HO-023 Intervention Stages|HO-023 - Intervention stages]]: interventions before harm alter states to prevent, limit or lessen it, and after harm address its effects.
	- [[HO-024 Mirror Roles - Rescuer, Mitigator, Beneficiary and Intermediary|HO-024 - Mirror roles]]: object of harm, means of harm, perpetrator and victim, plus rescuer, mitigator, beneficiary and intermediary as separate attributes.
	- [[HO-025 Modular Schema over a Shared Instance Graph|HO-025 - Modular schema]]: domain modules such as `psych:` and `legal:` extend a shared core over one instance graph.
	- [[HO-026 Non-Reasoning Intelligence - Forests, Coral Reefs and Ecosystem Services|HO-026 - Non-reasoning intelligence]]: can a forest, reef or ecosystem service be intelligent without reasoning.
	- [[HO-027 Object Properties and Annotation Properties|HO-027 - Object vs annotation properties]]: object properties connect entities; annotation properties carry metadata.
	- [[HO-028 Open Harm Categories - Harm Beyond Human Experience|HO-028 - Open harm categories]]: keep empty, TBD categories for kinds of harm AI development may produce later.
	- [[HO-029 Participation Threshold and Distance from Harm|HO-029 - Participation threshold]]: participation is distance along one or more axes, and a harm needs a rule for which nearby agents count.
	- [[HO-030 Scale Vocabulary|HO-030 - Scale vocabulary]]: scale needs its own words so that magnitude and reach can be compared.
	- [[HO-031 Second-Order Taxonomic Harm|HO-031 - Second-order taxonomic harm]]: classifying, policing or moralizing can itself harm, as the Daoist Naturalist's standing audit assumes.
	- [[HO-032 Synonyms for Harm|HO-032 - Synonyms for harm]]: which words mean the same thing to which perspective.
	- [[HO-033 Threat-Detection Ontologies and MITRE ATT&CK|HO-033 - Threat-detection ontologies]]: whether threat-detection ontologies such as MITRE ATT&CK would be a subset of a harm detection ontology.

## Ontology files
- [[Harm Ontology v3 - Draft Structure]]: the consolidated v3 model.
- [[Harm Ontology Migration Plan]]: v1/v2 → v3 (phases 0–5).
- `ontology/Interdisciplinary Harm Ontology v1.ttl`: repaired, validated v1 (1.0.1).

## Premises
- [[HO-premise No Intrinsic Harmfulness|HO-premise — No intrinsic harmfulness]]: valence (harmful or beneficial) lives only in assessments. HO-I.b, HO-II.a, HO-II.b and HO-III.a all depend on it.

## Cross-references
- **HO-II.b and HO-III.a:** horizon is one of the axes a Divergence can turn on (the neighbours vs. the old man).
- **HO-II.d.1 and HO-II.d:** a Perspective (one shot) instantiates a PerspectiveType (the tradition). Type-level values are defaults the shot may override.
- **HO-II.d.2 and HO-II.e:** profiles set which properties are required; the crosswalk sets what they mean. A profile may display one discipline's labels.
- **HO-II.c and HO-II.b:** legal finality is law's way of closing the horizon.
- **HO-001 and [[_AI Governance & Safety Bookmark Index|002.II.a]]:** rubber-stamping is captured assent in an oversight setting.
- **HO-000 and [[_AI Governance & Safety Bookmark Index|003]]:** 003 covers building tooling for an ontology; this index covers the ontology's design.
- **HO-I.b and HO-II.e:** Effects with Undisclosed values held by the party with most to lose (the shadowban pattern).
- **This index and [[BK-026 The Self-Revising Harm Ontology]]** (unfiled story device): a model where harm is only ever judged, never intrinsic, is exactly what an AI could quietly re-weight.

- **HO-003 and HO-I.a / HO-III.a:** assemblies are made of Factors, and factor-level vs. assembly-level verdicts are a new kind of Divergence.
- **HO-004 and HO-II.b:** the predictability horizon is a principled limit on the Sai Weng horizon.
- **HO-004 and HO-003:** the most dangerous pattern is an assembly of individually innocuous, sub-threshold factors placed at critical points.
- **HO-005 and HO-003:** HO-005 revises HO-003's "jointly sufficient" to "as assessed" (pending tests).
- **HO-002 and every other entry:** each design claim in this index should eventually have a test case in HO-002. [[BK-026 The Self-Revising Harm Ontology]] is test T17.
- **HO-006 and HO-I.a / HO-II.b:** a Chain would give CausalRole something to point at (`withinChain`), and horizon bounds the chain. Horizon must be part of the claim key, or a chain assessed at two horizons shows a false Disputed.
- **HO-006 and HO-004:** a finite horizon means *declared and bounded*, not *complete*; the limit concepts (full causal past and future) and "scope is never complete" stay.
- **HO-006 and HO-003 / HO-002.a:** Chain is a thin container like FactorAssembly; its first test is one chain at two horizons in the toy case.
- **HO-002.a and HO-II.e:** shortcut status values (Settled / Disputed / NotAssessed) extend the missingness statuses.

## Summary
Created 2026-11-14 from the harm ontology redesign session ([[2026-11-14 Harm Ontology Redesign]]). Its decisions are logged in [[Decisions_Log]].

## Original wording
- **Author:** "i am almost certain that we will be expecting and need an entirely new bookmark index for ideas related to this ontology endeavor.  perhaps we could execute that now."
- **Source:** Obsidian Copilot agent session "philosopher adverse stress test harm ontology", 2026-11-14 (`copilot/copilot-conversations/agent__philosopher_adverse_stress_test_harm_ontology@20261114_071639.md`).
