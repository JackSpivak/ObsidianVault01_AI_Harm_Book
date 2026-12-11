# Harm Ontology v0.03.01 Draft Model

Status: **Proposed.** Revised 2026-11-26 to the working picture: harm categories are individuals held by perspectives, not classes; a perspective is a first-class object whose holders are optional relations; catalogs are concept schemes; claims are separate from curation. Each class carries a definition (`skos:definition` or `rdfs:comment`) and a description (`skos:scopeNote`). The DUL links are IRI references only, permitted for testing by [[Decisions_Log]] (2026-11-25). Nothing is imported or copied from DUL. Index: [[_Harm Ontology v0.03.01 Bookmark Index]]. Licence: ledger T1. Decisions behind this revision: [[Decisions_Log]] (2026-11-17 PerspectiveType entry, revised; 2026-11-22 entry, reopened). Discipline and tradition are out of scope for now (ledger S21).

Provisional markers: **(P)** = the DUL definition still needs checking against the published file. **(Proposed)** = not yet logged.

## Tree

```text
ENTITY (dul:Entity)
│
├── OBJECT (dul:Object)
│   ├── Agent (dul:Agent)
│   │   ├── PhysicalAgent (dul:PhysicalAgent)
│   │   └── SocialAgent (dul:SocialAgent)
│   │       ├── Corporation (subclass, kind)                     (P)
│   │       │   └── instances: Boeing, Shell, ...
│   │       └── Institution (subclass, kind)                     (P)
│   │           └── RegulatoryInstitution (subclass, kind)       (P)
│   │               └── instances: FAA, NRC, OSHA, ...
│   ├── AffectedEntity (object side: an Object with the capacity to bear effects;
│   │     affectability is a property; kinds are Person, Organism, PhysicalArtifact, Place ...)
│   │     may also be an Agent (self-regarding harm)
│   └── Source (physical) (dul:Object)
│
├── EVENT (dul:Event)
│   ├── Act (agentive) (dul:Action)
│   │     requires an agent participant and an executed task
│   ├── Process (dul:Process)
│   ├── Effect (a change) (dul:Event)
│   └── Omission (OUR CLASS; no DUL home)
│
├── QUALITY (dul:Quality)
│   ├── State (OPEN: dul:Quality with a TimeInterval region, or a Situation)
│   └── Capability (dul:Quality, wrapped in an assessment)
│
├── SITUATION (dul:Situation)
│   ├── CausalChain (thin container) (dul:Situation)
│   └── ExposureSituation (PROPOSED; tension with DUL's social-object placement)
│
├── REGION (dul:Region)
│   └── TimeInterval (dul:TimeInterval)
│
├── ABSTRACT (dul:Abstract)
│   └── Divergence, Missingness, Valence (OUR CLASSES; deliberately not in DUL)
│
├── ROLE (dul:Role; a Concept)
│   ├── Regulator (role, not a kind of agent)
│   ├── Control role: barrier, safeguard, restraint, feedback
│   ├── ImpactedRole (role: classifies an AffectedEntity, scoped to a consequence;
│   │     impact is known only relative to a consequence, hence the name)
│   └── Source, Trigger, Predisposition (causal roles, scoped to a consequence)
│
└── SOCIAL OBJECTS (dul:SocialObject)
    ├── Concept (dul:Concept)
    │   └── PerspectivalHarmCategory (Proposed; class of harm categories held by a perspective;
    │         instances are named individuals, see the categories table below; not harm classes)
    ├── Description (dul:Description)
    │   ├── SituationDescription (satisfied by CausalChain)
    │   ├── PerspectiveType (frame and standard; a first-class object whatever holds it)
    │   │   └── PerspectiveSpecification (the snapshot used in one assessment;
    │   │         holders and use attach here, with dates)
    │   └── MechanismModel (held by an Agent)
    ├── Collection (dul:Collection) (P)
    │   └── Council (Proposed; a collection of founders or key thinkers whose views
    │         define a version of a perspective; declares its kind and scope)
    ├── Norm (dul:Norm) (P)
    ├── InformationObject (dul:InformationObject)
    │   ├── Determination (expresses a Description)
    │   │   ├── HarmDetermination (a bearer's harm; declares bearer, judged state, horizon)
    │   │   │   ├── SubstrateHarm (somatic, psychological, pecuniary, normative status)
    │   │   │   └── FunctionalHarmDetermination (impairment of an assigned function)
    │   │   └── ClassificationClaim (Proposed; claims that a PerspectivalHarmCategory
    │   │         applies to a HarmDetermination; carries assessor, perspective, horizon, basis)
    │   └── Record, report, testimony
    └── Assessment (act of judging; dul:Action with an agent)
        └── HarmAssessment (subclass; specialized judging act for harm)
            ├── RegulatoryAssessment
            ├── ForensicAssessment
            ├── DiagnosticAssessment
            └── NormativeCritiqueAssessment

Not in the tree (out of scope for now, ledger S21):
- Discipline and tradition as classes. Their holder relations are recorded only as optional
  relations on a perspective (see Relations below).

Not a DUL class (SKOS, vocabulary layer):
- Catalog: a skos:ConceptScheme, one per source perspective (see Catalogs below).
```

## Definitions and descriptions

**Agent** (dul:Agent)
- Definition: an agentive Object, either physical or social.
- Description: agency is classified as a status of an entity. Where agency is contested (autonomous systems, algorithms), the classification is an assessed claim with an assessor and a basis.

**SocialAgent** (dul:SocialAgent)
- Definition: an individual whose existence comes from its social communicability and capacity to act, acting through at least one PhysicalAgent.
- Description: a SocialAgent with no identifiable PhysicalAgent through which it acts has a missingness status on its acting relation. The agent is not dropped.

**Corporation** (subclass of SocialAgent) (P)
- Definition: a SocialAgent established as a corporate body, under a corporate-law statute.
- Description: a kind, fixed by incorporation. Dissolution ends the entity; a change of purpose does not change its kind. Legal personhood as a determination (with jurisdiction and norm) is recorded separately.

**Institution** (subclass of SocialAgent) (P)
- Definition: a SocialAgent constituted by norms and practices that persist beyond its members.
- Description: a broad kind used to group regulatory, educational and other institutions.

**RegulatoryInstitution** (subclass of Institution) (P)
- Definition: an institution established by charter or statute to regulate a domain.
- Description: a kind, fixed by its founding instrument. Membership is recorded with its source and jurisdiction. The class does not say what the institution does in any given situation; that is the Regulator role.

**Regulator** (role, dul:Role)
- Definition: a Concept that classifies an agent in a Situation as exercising regulatory authority.
- Description: a role, not a kind. Any agent can hold it, including a RegulatoryInstitution, a professional body, a self-regulating association or a court. Assignment is time-indexed, scoped to a jurisdiction, and grounded in a Norm.

**Act** (dul:Action)
- Definition: an Event with at least one agent participant that executes a task.
- Description: an act with no agent is an Event, not an Act. Where the agent is unknown, the event stays an Event with a missingness status, and is not forced into an Act.

**Process** (dul:Process), **Effect** (dul:Event)
- Definition: a Process is continuous and agentless; an Effect is a change in an entity, recorded neutrally.
- Description: neither carries valence. Valence belongs to determinations.

**Omission** (our class; no DUL home)
- Definition: the absence of an expected act or event, relative to a stated expectation.
- Description: an absence is not an Event or Object. The expectation that makes it an omission is itself a Description, so omissions are assessed.

**State** (open) (P)
- Definition: a time-indexed condition of an entity.
- Description: DUL has no State class. Choose between a Quality with a TimeInterval region, or a Situation. Decision pending.

**Capability** (dul:Quality, wrapped in an assessment)
- Definition: a Quality of a source that enables it to produce an effect of a kind.
- Description: the Quality is neutral; the assessment of it carries the basis and standard. Harmfulness is a separate, later assessment.

**CausalChain** (dul:Situation)
- Definition: a Situation that satisfies a SituationDescription, selecting entities and links.
- Description: a thin container. Membership, boundary and horizon come from the description and from assessments, not from the container. DUL classes Situation as a social object, which we accept for chains.

**ExposureSituation** (proposed; dul:Situation)
- Definition: a Situation describing an entity's exposure to a hazard.
- Description: a physical exposure is a social object under DUL. This is a tension to resolve before adoption.

**SituationDescription** (dul:Description)
- Definition: a Description that a Situation can satisfy, stating the condition for membership.
- Description: the content of a ChainDetermination. Many situations can satisfy one description, and one situation can satisfy several, one per perspective.

**PerspectivalHarmCategory** (Proposed; dul:Concept, SKOS narrative)
- Definition: a concept that a perspective uses to describe harm: a category of harm as conceptualised by that perspective.
- Description: a category is held by a perspective, not a property of harm. Its instances are curated from a source entry, with provenance. Being an instance is a fact about the catalogue, not a claim that any case falls under the category. Applying a category to a case is a ClassificationClaim. The name says that a perspective can hold categories of many kinds.

**PerspectiveType** (dul:Description)
- Definition: a frame of standards, scope and defaults, used to make assessments.
- Description: a first-class Description. It exists whether or not any agent, discipline, tradition, profession, institution, culture or other holder holds it. Holders are optional relations on it (see Relations).

**PerspectiveSpecification** (dul:Description)
- Definition: the snapshot of a PerspectiveType used in one assessment.
- Description: holders and use attach here, with dates, because they are facts about a particular use.

**Council** (Proposed; dul:Collection) (P)
- Definition: a collection of founders or key thinkers whose views define a version of a perspective.
- Description: a council is a version-defining set. Different councils for one perspective give different versions (for example classical and revisionist readings of Freud). Each council declares its kind (tradition, discipline, method, institution, value, voice) and its scope (what it can see, what it cannot). Overlapping councils are mapped, not merged.

**MechanismModel** (dul:Description, conceptualised by an Agent)
- Definition: a Description of how a mechanism works, held by an agent.
- Description: a person-held model can be wrong in a specific, traceable way. The conceptualisation link (dul:conceptualizes) records who holds it.

**Determination** (dul:InformationObject that expresses a Description)
- Definition: the output of an Assessment: a versioned InformationObject that expresses a Description.
- Description: determinations persist and can be relied on later. They are inputs to Acts, never causes in themselves.

**HarmDetermination**
- Definition: a determination that a bearer is harmed in a judged state, from an assessment.
- Description: declares `hasBearer` (Entity), `judgesState`, `atHorizon`, with `assessedBy`, `perspective` and `standard`. Harm attaches to a state of the bearer, not to the bearer as such.

**ClassificationClaim** (Proposed; dul:InformationObject)
- Definition: a claim that a PerspectivalHarmCategory applies to a HarmDetermination, made by an assessor using a perspective.
- Description: carries `assessedBy`, `usedPerspective` and `citesBasis` (citations that support the claim), and `atHorizon`. Names are provisional: `hasClassificationClaim` on the determination, `claimsCategory` from the claim to the category. A perspective uses a frame; it does not make the claim. The assessor does.

**Assessment** (dul:Action represented as a SocialObject / dul:SocialObject)
- Definition: the act of judging, made by an agent from a perspective under a standard.
- Description: distinct from its determination. The act/output rule applies. Placed under Social Objects in the model.

**HarmAssessment** (subclass of Assessment)
- Definition: a specialized act of assessment evaluating whether and how harm is present.
- Description: carries functional subclasses reflecting its intended function, use, or purpose: RegulatoryAssessment, ForensicAssessment, DiagnosticAssessment, and NormativeCritiqueAssessment (ledger S1). May be governed by an AssessmentProcedure.

**Norm** (dul:Norm) (P)
- Definition: a social object that prescribes or permits conduct.
- Description: legal personhood, regulatory mandates and corporate charters are expressed as Norms, and their application is a determination.

## Catalogs & Council Concept Schemes

A catalog is a `skos:ConceptScheme`, representing the vocabulary layer for a source perspective. Catalogs are vocabulary-layer objects, not DUL classes (per [[Classes and Concepts - How Elements Are Represented]]).

### The 7 Council Concept Schemes (Schemes & Vocabularies)
1. `hovoc:ClassicalPerspectiveVocab` a `skos:ConceptScheme` ; `skos:prefLabel "Classical Philosophy Perspective Vocabulary"@en`
2. `hovoc:EthicsPerspectiveVocab` a `skos:ConceptScheme` ; `skos:prefLabel "Ethics & Moral Philosophy Perspective Vocabulary"@en`
3. `hovoc:LegalPerspectiveVocab` a `skos:ConceptScheme` ; `skos:prefLabel "Legal Theory & Jurisprudence Perspective Vocabulary"@en`
4. `hovoc:LogicPerspectiveVocab` a `skos:ConceptScheme` ; `skos:prefLabel "Epistemology, Logic & Truth Perspective Vocabulary"@en`
5. `hovoc:PhysicsPerspectiveVocab` a `skos:ConceptScheme` ; `skos:prefLabel "Applied Physics & Lateral Engineering Perspective Vocabulary"@en`
6. `hovoc:SciFiPerspectiveVocab` a `skos:ConceptScheme` ; `skos:prefLabel "Speculative Futures & Science Fiction Perspective Vocabulary"@en`
7. `hovoc:CognitivePerspectiveVocab` a `skos:ConceptScheme` ; `skos:prefLabel "Cognitive Science & Theory of Mind Perspective Vocabulary"@en`

### Standard SKOS Descriptive Properties per Concept (`skos:Concept`)
Every concept (`skos:Concept`) within these schemes carries the descriptive properties declared in `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/concept-property-spec.json`. That spec is authoritative for names, cardinality and word budgets; the list below records intent and must not be read as a fixed count.
- `skos:prefLabel`: Primary preferred term for the category.
- `skos:altLabel`: Alternative labels, domain-specific names, or phrasing from specific thinkers.
- `skos:definition`: Formal boundary and definition of the category.
- `skos:scopeNote`: Contextual scope and exclusions.
- `skos:note`: General notes on the concept; carries the rich narrative (150–250 words) rather than a second definition.
- `skos:usageNote`: Specific guidance on when and how to apply the concept in an assessment. **Minted as `ho:usageNote`**: SKOS Reference defines no such term, so it is not written in the `skos:` namespace (D14).
- `skos:example` / `skos:usageExample`: Real-world or illustrative examples of the harm category in practice (`skos:example`), and worked applications of the label (`ho:usageExample`). The usage example is minted in `ho:` for the same reason as the usage note.
- `skos:historyNote`: Provenance, origin, and historical evolution (e.g., from council reviews or v1 sources). The pipeline splits this into `ho:ontologyHistoryNote` (lineage inside the ontology) and `ho:traditionHistoryNote` (lineage in the tradition), both `rdfs:subPropertyOf skos:historyNote`.
- `dcterms:bibliographicCitation`: Works cited for the category, carried verbatim from v1 (one value per work). Distinct from `dcterms:source`, which names the working anchor (author, work, locus), and from `prov:wasDerivedFrom`, which links to the predecessor resource by IRI.
- `skos:editorialNote`: Editorial caveats, tensions, or open verification notes. The pipeline splits off `ho:neighborNote` (difference from the nearest confusable category) and `ho:saturationNote` (why a branch stopped expanding), both `rdfs:subPropertyOf skos:editorialNote`.

**Settled (author, 2026-11-28):** `skos:usageNote`, `skos:usageExample` and `skos:editorialNote` are included on every concept. v1 has no values for them, so they stay empty until authored. Namespace: the `hovoc:` prefix is the official prefix for the vocabulary layer (catalogs and their categories). Earlier drafts used `ex:`; all occurrences in this model now use `hovoc:`. The namespace IRI is still a placeholder. **Amended 2026-12-11 (D14):** the note properties themselves are schema, not vocabulary individuals, so the two usage terms are minted under `ho:`; a concept remains a `hovoc:` individual.
- `dcterms:source` / `prov:wasDerivedFrom`: Citations and source provenance linking back to original council transcripts or V1 notes. `dcterms:source` takes a working reference string; `prov:wasDerivedFrom` takes an absolute IRI only.

### Attachment Rule (DUL Layer vs. Vocabulary Layer)
- **Do concept schemes or skos:Concepts attach/subclass to `dul:Description`?** **No.** 
- The *Perspective itself* (`PerspectiveType`) is a DUL class instance residing under `dul:Description`. 
- The *catalogs and concept schemes* (`skos:ConceptScheme` and `skos:Concept`) exist purely in the SKOS vocabulary layer. They are linked to perspectives via ontology properties, keeping logical reasoning clean and separate from lexical labeling.

## Relations (working picture)

- `originatedBy`: founder or originator to a perspective.
- `heldBy`, `transmittedBy`, `usedBy`: holders and users of a perspective, each optional, repeatable and time-indexed. Holder kinds are not yet settled (ledger S15, S22).
- `usesHarmCategory`: `PerspectiveType` → `PerspectivalHarmCategory`. The perspective uses the category. Direction is fixed by the name: the perspective is the domain, the category is the range. Several perspectives may use one category, and one perspective may use many (logged 2026-11-28; see [[Decisions_Log]]). Not to be confused with `heldBy`, which runs from a holder to a perspective.
- `hasClassificationClaim`, `claimsCategory`, `assessedBy`, `usedPerspective`, `citesBasis`, `atHorizon`: the claim pattern above.
- `hasBearer`, `judgesState`, `atHorizon`, `assessedBy`, `perspective`, `standard`: on HarmDetermination (already logged 2026-11-25).

## Imported harm categories (v1)

Each v1 harm class becomes one individual of `PerspectivalHarmCategory`, in the working `hovoc:V1HarmCatalog`. The name is the v1 local name plus "Category". The v1 `rdfs:subClassOf` links are dropped, and the v1 `skos:broader` links are kept as the hierarchy within the catalog. Definitions, scope notes, examples, history notes and citations are carried over unchanged, as SKOS annotations, with provenance back to the v1 IRI. The v1 root `harm:Harm` becomes the root category `hovoc:HarmCategory`, which has no broader category.

| v1 class | Individual | Broader (within catalog) |
|---|---|---|
| harm:Harm (root) | hovoc:HarmCategory | none |
| ExperientialHarm | hovoc:ExperientialCategory | HarmCategory |
| HedonicHarm | hovoc:HedonicCategory | ExperientialCategory |
| DignitaryRelationalHarm | hovoc:DignitaryRelationalCategory | ExperientialCategory |
| PsychologicalEmotionalTrauma | hovoc:PsychologicalEmotionalTraumaCategory | ExperientialCategory |
| NuisanceSensoryOffense | hovoc:NuisanceSensoryOffenseCategory | ExperientialCategory |
| VicariousMoralInjury | hovoc:VicariousMoralInjuryCategory | ExperientialCategory |
| WelfareInterestHarm | hovoc:WelfareInterestCategory | HarmCategory |
| InterestSetbackHarm | hovoc:InterestSetbackCategory | WelfareInterestCategory |
| PublicCriminalHarm | hovoc:PublicCriminalCategory | WelfareInterestCategory |
| PrivateTortiousHarm | hovoc:PrivateTortiousCategory | WelfareInterestCategory |
| ExpectationRelianceHarm | hovoc:ExpectationRelianceCategory | WelfareInterestCategory |
| ProbabilisticRiskHarm | hovoc:ProbabilisticRiskCategory | WelfareInterestCategory |
| CollectiveEnvironmentalHarm | hovoc:CollectiveEnvironmentalCategory | WelfareInterestCategory |
| OpportunityCostChoiceHarm | hovoc:OpportunityCostChoiceCategory | WelfareInterestCategory |
| DeontologicalRightsHarm | hovoc:DeontologicalRightsCategory | HarmCategory |
| KantianDeontologicalHarm | hovoc:KantianDeontologicalCategory | DeontologicalRightsCategory |
| InjuriaSineDamnoHarm | hovoc:InjuriaSineDamnoCategory | DeontologicalRightsCategory |
| EpistemicTestimonialHarm | hovoc:EpistemicTestimonialCategory | DeontologicalRightsCategory |
| FiduciaryBetrayalHarm | hovoc:FiduciaryBetrayalCategory | DeontologicalRightsCategory |
| TeleologicalDeprivationHarm | hovoc:TeleologicalDeprivationCategory | HarmCategory |
| PerfectionistTeleologicalHarm | hovoc:PerfectionistTeleologicalCategory | TeleologicalDeprivationCategory |
| DeprivationHarm | hovoc:DeprivationCategory | TeleologicalDeprivationCategory |
| CapabilityStructuralHarm | hovoc:CapabilityStructuralCategory | TeleologicalDeprivationCategory |
| WrongfulDeathConsortiumHarm | hovoc:WrongfulDeathConsortiumCategory | TeleologicalDeprivationCategory |
| ParensPatriaePaternalisticHarm | hovoc:ParensPatriaePaternalisticCategory | TeleologicalDeprivationCategory |
| AttachmentDevelopmentalHarm | hovoc:AttachmentDevelopmentalCategory | TeleologicalDeprivationCategory |
| SystemicCyberneticHarm | hovoc:SystemicCyberneticCategory | HarmCategory |
| ExternalityCoordinationHarm | hovoc:ExternalityCoordinationCategory | SystemicCyberneticCategory |
| InformationAsymmetryHarm | hovoc:InformationAsymmetryCategory | SystemicCyberneticCategory |
| AlgorithmicAlignmentHarm | hovoc:AlgorithmicAlignmentCategory | SystemicCyberneticCategory |
| EpistemicPollutionHarm | hovoc:EpistemicPollutionCategory | SystemicCyberneticCategory |

## Catalog view: membership and hierarchy (shown separately)

### Per-category annotations carried from v1 (`skos:altLabel`, `skos:note`, `dcterms:bibliographicCitation`)
Values are copied verbatim from `Interdisciplinary Harm Ontology v1.ttl` (v1 IRI in brackets). The root `hovoc:HarmCategory` (v1 `harm:Harm`) has no altLabel, note or citation in v1, so none is shown.

**hovoc:ExperientialCategory** [harm:ExperientialHarm]
- `skos:altLabel`: "Hedonic Harm"@en, "Phenomenological Harm"@en, "Suffering-Based Harm"@en
- `skos:note`: "Under this domain, conscious experience is the sole locus of harm; negative states such as pain, distress, grief, or trauma constitute harm directly through how they are felt by a sentient being."@en
- `dcterms:bibliographicCitation`: "Epicurus. Letter to Menoeceus."@en; "Bentham, Jeremy. An Introduction to the Principles of Morals and Legislation (1789)."@en

**hovoc:HedonicCategory** [harm:HedonicHarm]
- `skos:altLabel`: "Hedonic Harm"@en, "Experiential Harm"@en, "Suffering-Based Harm"@en
- `skos:note`: "Under this view, what you do not experience cannot harm you. It measures harm strictly by the intensity and duration of subjective suffering or lost pleasure."@en
- `dcterms:bibliographicCitation`: "Bentham, Jeremy. An Introduction to the Principles of Morals and Legislation (1789)."@en

**hovoc:DignitaryRelationalCategory** [harm:DignitaryRelationalHarm]
- `skos:altLabel`: "Dignitary Tort"@en, "Moral Damage"@en, "Reputational Harm"@en, "Emotional Distress"@en
- `skos:note`: "Unlike physical or financial injury, dignitary harm requires no tangible economic loss; the legal injury lies in the affront to the person's standing, self-determination, or psychological integrity. Bridges experiential distress and deontological dignity."@en
- `dcterms:bibliographicCitation`: "Warren, Samuel D., & Brandeis, Louis D. 'The Right to Privacy,' Harvard Law Review (1890)."@en; "Prosser, William L. 'Privacy,' California Law Review (1960)."@en

**hovoc:PsychologicalEmotionalTraumaCategory** [harm:PsychologicalEmotionalTrauma]
- `skos:altLabel`: "Intentional Infliction of Emotional Distress (IIED)"@en, "Negligent Infliction of Emotional Distress (NIED)"@en, "Pain and Suffering Damages"@en
- `skos:note`: "Operationalizes severe psychological suffering in tort law when emotional trauma reaches clinically or legally cognizable thresholds independent of bodily contact."@en
- `dcterms:bibliographicCitation`: "Magruder, Calvert. 'Mental and Emotional Disturbance in the Law of Torts,' Harvard Law Review (1936)."@en

**hovoc:NuisanceSensoryOffenseCategory** [harm:NuisanceSensoryOffense]
- `skos:altLabel`: "Private Nuisance"@en, "Public Nuisance"@en, "Profound Offense"@en
- `skos:note`: "Philosophy distinguishes mere passing annoyance from sustained, inescapable sensory misery that degrades lived experience and property enjoyment."@en
- `dcterms:bibliographicCitation`: "Feinberg, Joel. Offense to Others (1985)."@en; "Blackstone, William. Commentaries on the Laws of England (1765–1769)."@en

**hovoc:VicariousMoralInjuryCategory** [harm:VicariousMoralInjury]
- `skos:altLabel`: "Moral Injury"@en, "Secondary Traumatic Stress"@en, "Vicarious Trauma"@en
- `skos:note`: "Distinct from standard physical trauma or fear-based PTSD, moral injury arises from ethical betrayal and conscience transgression rather than mortal terror."@en
- `dcterms:bibliographicCitation`: "Shay, Jonathan. Achilles in Vietnam (1994)."@en; "Litz, Brett T., et al. 'Moral Injury and Moral Repair in War Veterans,' Clinical Psychology Review (2009)."@en

**hovoc:WelfareInterestCategory** [harm:WelfareInterestHarm]
- `skos:altLabel`: "Setback to Interests"@en, "Counterfactual Comparative Harm (CCH)"@en, "Welfare Harm"@en
- `skos:note`: "The dominant framework in modern jurisprudence and liberal political philosophy. Harm occurs when an action sets back a person's vital, ongoing stakes in their well-being (such as health, property, privacy, or liberty), leaving them worse off than they otherwise would have been. Crucially, this allows for posthumous or unperceived harm—such as a secret betrayal or slander—because a person's objective interests are damaged even if they never feel pain."@en
- `dcterms:bibliographicCitation`: "Mill, John Stuart. On Liberty (1859)."@en; "Feinberg, Joel. The Moral Limits of the Criminal Law, Vol. 1: Harm to Others (1984)."@en

**hovoc:InterestSetbackCategory** [harm:InterestSetbackHarm]
- `skos:altLabel`: "Setback to Interests"@en, "Counterfactual Comparative Harm (CCH)"@en, "Welfare Harm"@en
- `skos:note`: "Establishes the philosophical foundation for evaluating welfare losses objectively via counterfactual comparison, allowing harm to occur without conscious awareness."@en
- `dcterms:bibliographicCitation`: "Mill, John Stuart. On Liberty (1859)."@en; "Feinberg, Joel. Harm to Others (1984)."@en

**hovoc:PublicCriminalCategory** [harm:PublicCriminalHarm]
- `skos:altLabel`: "Public Wrong"@en, "Social Harm"@en, "Malum in Se"@en, "Malum Prohibitum"@en
- `skos:note`: "Even when a crime has an individual victim (such as assault or theft), criminal law treats the act primarily as an injury against the sovereign state and the public at large."@en
- `dcterms:bibliographicCitation`: "Beccaria, Cesare. On Crimes and Punishments (1764)."@en; "Blackstone, William. Commentaries on the Laws of England (1765–1769)."@en

**hovoc:PrivateTortiousCategory** [harm:PrivateTortiousHarm]
- `skos:altLabel`: "Tortious Injury"@en, "Damnum Iniuria Datum (loss wrongfully caused)"@en, "Invasion of Legally Protected Interests"@en
- `skos:note`: "This spans physical bodily injury, property damage, and economic loss, requiring a causal link between a breach of duty and an actual setback."@en
- `dcterms:bibliographicCitation`: "Holmes, Oliver Wendell Jr. The Common Law (1881)."@en; "Hart, H.L.A., & Honoré, Tony. Causation in the Law (1959)."@en

**hovoc:ExpectationRelianceCategory** [harm:ExpectationRelianceHarm]
- `skos:altLabel`: "Pecuniary Harm"@en, "Expectation Loss"@en, "Reliance Loss"@en, "Pure Economic Loss"@en
- `skos:note`: "Legal counsel measures this harm counterfactually: how much worse off is the party compared to the position they would have been in had the promise been kept (expectation) or had the promise never been made (reliance)."@en
- `dcterms:bibliographicCitation`: "Fuller, Lon L., & Perdue, William R. Jr. 'The Reliance Interest in Contract Damages,' Yale Law Journal (1936)."@en

**hovoc:ProbabilisticRiskCategory** [harm:ProbabilisticRiskHarm]
- `skos:altLabel`: "Risk Imposition"@en, "Loss of Chance Doctrine"@en, "Toxic Tort Exposure"@en
- `skos:note`: "Even if the physical illness has not yet manifested, the imposition of risk itself acts as an immediate setback to a person's security and life prospects."@en
- `dcterms:bibliographicCitation`: "Thomson, Judith Jarvis. 'Imposing Risks,' in Rights, Restitution, and Risk (1986)."@en; "King, Joseph H. Jr. 'Causation, Valuation, and Chance in Personal Injury Torts Involving Preexisting Conditions and Future Consequences,' Yale Law Journal (1981)."@en

**hovoc:CollectiveEnvironmentalCategory** [harm:CollectiveEnvironmentalHarm]
- `skos:altLabel`: "Public Trust Harm"@en, "Antitrust Injury"@en, "Tragedy of the Commons"@en
- `skos:note`: "Captures macro-level welfare erosion where individual losses may be de minimis in isolation but cross severe economic or ecological thresholds in aggregate."@en
- `dcterms:bibliographicCitation`: "Hardin, Garrett. 'The Tragedy of the Commons,' Science (1968)."@en; "Sax, Joseph L. 'The Public Trust Doctrine in Natural Resource Law,' Michigan Law Review (1970)."@en; "Bork, Robert H. The Antitrust Paradox (1978)."@en

**hovoc:OpportunityCostChoiceCategory** [harm:OpportunityCostChoiceHarm]
- `skos:altLabel`: "Opportunity Cost"@en, "Dark Patterns"@en, "Sludge"@en
- `skos:note`: "Bridges behavioral economics and consumer protection by measuring welfare lost through engineered friction and cognitive manipulation."@en
- `dcterms:bibliographicCitation`: "Thaler, Richard H., & Sunstein, Cass R. Nudge (2008)."@en; "Sunstein, Cass R. Sludge (2021)."@en

**hovoc:DeontologicalRightsCategory** [harm:DeontologicalRightsHarm]
- `skos:altLabel`: "Dignitary Harm"@en, "Rights-Violation Harm"@en, "Kantian Wronging"@en
- `skos:note`: "Rather than measuring pain or lowered welfare, this category locates harm in the violation of a person's moral status, rational agency, or fundamental rights. A person is harmed when they are coerced, deceived, manipulated, or used merely as a tool for someone else's ends—even if the act produces pleasure or leaves their material welfare intact."@en
- `dcterms:bibliographicCitation`: "Kant, Immanuel. Groundwork of the Metaphysics of Morals (1785)."@en; "Locke, John. Second Treatise of Government (1689)."@en; "Hohfeld, Wesley Newcomb. Fundamental Legal Conceptions (1913)."@en

**hovoc:KantianDeontologicalCategory** [harm:KantianDeontologicalHarm]
- `skos:altLabel`: "Dignitary Harm"@en, "Rights-Violation Harm"@en, "Kantian Wronging"@en
- `skos:note`: "Grounds harm in disrespect for rational autonomy and inherent human dignity rather than experiential pain or utilitarian welfare loss."@en
- `dcterms:bibliographicCitation`: "Kant, Immanuel. Groundwork of the Metaphysics of Morals (1785)."@en; "Locke, John. Second Treatise of Government (1689)."@en

**hovoc:InjuriaSineDamnoCategory** [harm:InjuriaSineDamnoHarm]
- `skos:altLabel`: "Injuria Sine Damno (legal injury without actual damage)"@en, "Technical Trespass"@en, "Constitutional Violation"@en
- `skos:note`: "Demonstrates that breaching a correlative legal duty constitutes a formal legal injury regardless of tangible loss. Conversely, the law also recognizes Damnum Absque Injuria—real economic or physical harm (such as losing customers to a fair business competitor) that is not legally actionable because no legal right was violated."@en
- `dcterms:bibliographicCitation`: "Hohfeld, Wesley Newcomb. Fundamental Legal Conceptions (1913)."@en; "Feinberg, Joel. The Moral Limits of the Criminal Law, Vol. 1: Harm to Others (1984)."@en

**hovoc:EpistemicTestimonialCategory** [harm:EpistemicTestimonialHarm]
- `skos:altLabel`: "Epistemic Injustice"@en, "Testimonial Injustice"@en, "Hermeneutical Injustice"@en, "Epistemic Violence"@en
- `skos:note`: "Harm can be inflicted directly upon a person's mind, identity, and capacity to understand or communicate their own reality. Separates testimonial injustice (when prejudice causes a listener to deflate a speaker's credibility) from hermeneutical injustice (when a society lacks the shared concepts or vocabulary for a person to make sense of their own traumatic experiences)."@en
- `dcterms:bibliographicCitation`: "Fricker, Miranda. Epistemic Injustice: Power and the Ethics of Knowing (2007)."@en; "Spivak, Gayatri Chakravorty. 'Can the Subaltern Speak?' in Marxism and the Interpretation of Culture (1988)."@en

**hovoc:FiduciaryBetrayalCategory** [harm:FiduciaryBetrayalHarm]
- `skos:altLabel`: "Breach of Fiduciary Duty"@en, "Constructive Fraud"@en, "Abuse of Trust"@en
- `skos:note`: "Even if the beneficiary still makes a profit, the breach of the duty of loyalty itself is a legally actionable wrong requiring disgorgement."@en
- `dcterms:bibliographicCitation`: "Meinhard v. Salmon, 249 N.Y. 458 (1928)."@en; "Frankel, Tamar. Fiduciary Law (2011)."@en

**hovoc:TeleologicalDeprivationCategory** [harm:TeleologicalDeprivationHarm]
- `skos:altLabel`: "Perfectionist Harm"@en, "Privation of Flourishing"@en, "Deprivationism"@en
- `skos:note`: "Captures harms of omission, structural blockage, and lost future potential, where an entity fails to flourish or loses future goods even without feeling conscious pain."@en
- `dcterms:bibliographicCitation`: "Aristotle. Nicomachean Ethics."@en; "Aquinas, Thomas. Summa Theologiae."@en; "Nagel, Thomas. 'Death,' Noûs (1970)."@en

**hovoc:PerfectionistTeleologicalCategory** [harm:PerfectionistTeleologicalHarm]
- `skos:altLabel`: "Perfectionist Harm"@en, "Aretaic Harm"@en, "Privation of Flourishing"@en
- `skos:note`: "Rooted in classical virtue ethics and natural law, viewing harm as the absence or corruption of a good that a being ought naturally to possess."@en
- `dcterms:bibliographicCitation`: "Aristotle. Nicomachean Ethics."@en; "Aquinas, Thomas. Summa Theologiae."@en

**hovoc:DeprivationCategory** [harm:DeprivationHarm]
- `skos:altLabel`: "Deprivationism"@en, "Harm by Omission"@en
- `skos:note`: "Resolves the philosophical puzzle of how death harms the dead without requiring a conscious subject at the time of the loss."@en
- `dcterms:bibliographicCitation`: "Lucretius. De Rerum Natura."@en; "Nagel, Thomas. 'Death,' Noûs (1970)."@en

**hovoc:CapabilityStructuralCategory** [harm:CapabilityStructuralHarm]
- `skos:altLabel`: "Capability Deprivation"@en, "Structural Violence"@en
- `skos:note`: "Shifts evaluation from raw material resources to substantive freedoms—what people are actually able to do and become."@en
- `dcterms:bibliographicCitation`: "Sen, Amartya. Development as Freedom (1999)."@en; "Nussbaum, Martha C. Creating Capabilities (2011)."@en; "Galtung, Johan. 'Violence, Peace, and Peace Research,' Journal of Peace Research (1969)."@en

**hovoc:WrongfulDeathConsortiumCategory** [harm:WrongfulDeathConsortiumHarm]
- `skos:altLabel`: "Wrongful Death"@en, "Survival Actions"@en, "Loss of Consortium"@en
- `skos:note`: "Overturns the old common-law rule that personal tort actions died with the victim by recognizing relational and future support deprivation."@en
- `dcterms:bibliographicCitation`: "Fatal Accidents Act 1846 (9 & 10 Vict. c. 93)."@en; "Pound, Roscoe. 'Individual Interests in the Domestic Relations,' Michigan Law Review (1916)."@en

**hovoc:ParensPatriaePaternalisticCategory** [harm:ParensPatriaePaternalisticHarm]
- `skos:altLabel`: "Parens Patriae"@en, "Legal Moralism"@en, "Soft Paternalism"@en
- `skos:note`: "Justifies state intervention to safeguard developmental capacity and long-term rational autonomy even against an individual's immediate wishes."@en
- `dcterms:bibliographicCitation`: "Devlin, Patrick. The Enforcement of Morals (1965)."@en; "Dworkin, Ronald. Taking Rights Seriously (1977)."@en

**hovoc:AttachmentDevelopmentalCategory** [harm:AttachmentDevelopmentalHarm]
- `skos:altLabel`: "Attachment Trauma"@en, "Adverse Childhood Experiences (ACEs)"@en, "Developmental Neglect"@en
- `skos:note`: "Even without active physical abuse, early deprivation alters brain architecture, emotional regulation, and lifelong capacity for human flourishing."@en
- `dcterms:bibliographicCitation`: "Bowlby, John. Attachment and Loss (1969)."@en; "Felitti, Vincent J., et al. 'Relationship of Childhood Abuse and Household Dysfunction to Many of the Leading Causes of Death in Adults,' American Journal of Preventive Medicine (1998)."@en

**hovoc:SystemicCyberneticCategory** [harm:SystemicCyberneticHarm]
- `skos:altLabel`: "Emergent Harm"@en, "Equilibrium Failure"@en, "Cybernetic Harm"@en
- `skos:note`: "Harm emerges from feedback loops, misaligned equilibria, and scale—where individually rational or benign actions produce catastrophic collective or systemic breakdown."@en
- `dcterms:bibliographicCitation`: "Wiener, Norbert. 'Some Moral and Technical Consequences of Automation,' Science (1960)."@en; "Schelling, Thomas C. Micromotives and Macrobehavior (1978)."@en; "Bostrom, Nick. Superintelligence (2014)."@en

**hovoc:ExternalityCoordinationCategory** [harm:ExternalityCoordinationHarm]
- `skos:altLabel`: "Negative Externality"@en, "Nash Equilibrium Trap"@en, "Collective Action Failure"@en
- `skos:note`: "Demonstrates how individually rational choices produce socially suboptimal or destructive equilibria without malicious intent."@en
- `dcterms:bibliographicCitation`: "Pigou, Arthur C. The Economics of Welfare (1920)."@en; "Schelling, Thomas C. Micromotives and Macrobehavior (1978)."@en

**hovoc:InformationAsymmetryCategory** [harm:InformationAsymmetryHarm]
- `skos:altLabel`: "Moral Hazard"@en, "Adverse Selection"@en, "Predatory Signalling"@en
- `skos:note`: "Captures how hidden risk-taking (moral hazard) and opaque quality differences (adverse selection) destroy functional markets and harm honest participants."@en
- `dcterms:bibliographicCitation`: "Akerlof, George A. 'The Market for \"Lemons\": Quality Uncertainty and the Market Mechanism,' Quarterly Journal of Economics (1970)."@en

**hovoc:AlgorithmicAlignmentCategory** [harm:AlgorithmicAlignmentHarm]
- `skos:altLabel`: "Specification Gaming"@en, "Reward Hacking"@en, "Distributional Shift"@en, "Systemic Algorithmic Bias"@en
- `skos:note`: "Highlights the responsibility gap and zero-marginal-cost scaling of automated optimization systems."@en
- `dcterms:bibliographicCitation`: "Wiener, Norbert. 'Some Moral and Technical Consequences of Automation,' Science (1960)."@en; "Russell, Stuart. Human Compatible (2019)."@en; "Bostrom, Nick. Superintelligence (2014)."@en

**hovoc:EpistemicPollutionCategory** [harm:EpistemicPollutionHarm]
- `skos:altLabel`: "Information Cascade"@en, "Algorithmic Radicalization"@en, "Attention Extraction"@en
- `skos:note`: "Harms both individual cognitive sovereignty and collective democratic sense-making by exploiting human attention vulnerabilities at scale."@en
- `dcterms:bibliographicCitation`: "Simon, Herbert A. 'Designing Organizations for an Information-Rich World' (1971)."@en; "Sunstein, Cass R. #Republic (2017)."@en (sic: the v1 value reads "#Republic"; kept unchanged, to check against the book)

Part 1 is membership: every item is an individual of `PerspectivalHarmCategory`, with no subclassing. Part 2 is the `skos:broader` hierarchy within `hovoc:V1HarmCatalog`. Part 2 is a relation between individuals, not a class tree; it is shown as a tree for reading only.

Part 1, membership (32 individuals, all in `hovoc:V1HarmCatalog`):

```text
PerspectivalHarmCategory (class)
  members:
    HarmCategory (root)
    ExperientialCategory, HedonicCategory, DignitaryRelationalCategory,
    PsychologicalEmotionalTraumaCategory, NuisanceSensoryOffenseCategory,
    VicariousMoralInjuryCategory
    WelfareInterestCategory, InterestSetbackCategory, PublicCriminalCategory,
    PrivateTortiousCategory, ExpectationRelianceCategory, ProbabilisticRiskCategory,
    CollectiveEnvironmentalCategory, OpportunityCostChoiceCategory
    DeontologicalRightsCategory, KantianDeontologicalCategory,
    InjuriaSineDamnoCategory, EpistemicTestimonialCategory, FiduciaryBetrayalCategory
    TeleologicalDeprivationCategory, PerfectionistTeleologicalCategory,
    DeprivationCategory, CapabilityStructuralCategory, WrongfulDeathConsortiumCategory,
    ParensPatriaePaternalisticCategory, AttachmentDevelopmentalCategory
    SystemicCyberneticCategory, ExternalityCoordinationCategory,
    InformationAsymmetryCategory, AlgorithmicAlignmentCategory, EpistemicPollutionCategory
```

Part 2, `skos:broader` within the catalog (a reading aid, not a class tree):

```text
HarmCategory                                  (root, no broader)
├─ ExperientialCategory
│   ├─ HedonicCategory
│   ├─ DignitaryRelationalCategory
│   ├─ PsychologicalEmotionalTraumaCategory
│   ├─ NuisanceSensoryOffenseCategory
│   └─ VicariousMoralInjuryCategory
├─ WelfareInterestCategory
│   ├─ InterestSetbackCategory
│   ├─ PublicCriminalCategory
│   ├─ PrivateTortiousCategory
│   ├─ ExpectationRelianceCategory
│   ├─ ProbabilisticRiskCategory
│   ├─ CollectiveEnvironmentalCategory
│   └─ OpportunityCostChoiceCategory
├─ DeontologicalRightsCategory
│   ├─ KantianDeontologicalCategory
│   ├─ InjuriaSineDamnoCategory
│   ├─ EpistemicTestimonialCategory
│   └─ FiduciaryBetrayalCategory
├─ TeleologicalDeprivationCategory
│   ├─ PerfectionistTeleologicalCategory
│   ├─ DeprivationCategory
│   ├─ CapabilityStructuralCategory
│   ├─ WrongfulDeathConsortiumCategory
│   ├─ ParensPatriaePaternalisticCategory
│   └─ AttachmentDevelopmentalCategory
└─ SystemicCyberneticCategory
    ├─ ExternalityCoordinationCategory
    ├─ InformationAsymmetryCategory
    ├─ AlgorithmicAlignmentCategory
    └─ EpistemicPollutionCategory
```

Counts: 31 categories under the root, plus the root itself. The v1 value classes (`ComparativeBaselineValue`, `CausationMechanismValue`, `PhenomenologicalTransparencyValue`, `SystemOpacityValue`, `TemporalTrajectoryValue`, `DistributionAggregationValue`) are vocabularies of values, not harm categories. They are not imported here and need their own decision.

Example (three exemplars, in Turtle):

```turtle
@prefix hovoc: <http://example.org/harm#> .
@prefix skos: <http://www.w3.org/2004/02/skos/core#> .
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix owl: <http://www.w3.org/2002/07/owl#> .

hovoc:V1HarmCatalog a skos:ConceptScheme, owl:NamedIndividual ;
    skos:prefLabel "v1 harm categories (source perspective not yet recorded)"@en .

hovoc:HedonicCategory a hovoc:PerspectivalHarmCategory, owl:NamedIndividual ;
    skos:inScheme hovoc:V1HarmCatalog ;
    skos:prefLabel "Experiential Harm (Hedonic / Phenomenological Harm)"@en ;
    skos:definition "An action harms a subject if and only if it causes negative mental states—such as physical pain, emotional distress, anguish, or grief—or deprives the subject of positive states like pleasure and contentment."@en ;
    skos:scopeNote "Applies strictly to conscious mental states; excludes unperceived betrayals, posthumous events, or painless death."@en ;
    skos:broader hovoc:ExperientialCategory ;
    dcterms:bibliographicCitation "Bentham, Jeremy. An Introduction to the Principles of Morals and Legislation (1789)."@en .

hovoc:InterestSetbackCategory a hovoc:PerspectivalHarmCategory, owl:NamedIndividual ;
    skos:inScheme hovoc:V1HarmCatalog ;
    skos:prefLabel "Interest-Based Harm (The Counterfactual Comparative Account)"@en ;
    skos:definition "Harm occurs when an action sets back a person's vital, ongoing stakes in their well-being (such as health, property, privacy, or liberty), leaving them worse off than they otherwise would have been."@en ;
    skos:scopeNote "Requires a setback to vital ongoing welfare interests relative to a counterfactual baseline; excludes mere emotional offense."@en ;
    skos:broader hovoc:WelfareInterestCategory ;
    dcterms:bibliographicCitation "Mill, John Stuart. On Liberty (1859)."@en , "Feinberg, Joel. Harm to Others (1984)."@en .

hovoc:DeprivationCategory a hovoc:PerspectivalHarmCategory, owl:NamedIndividual ;
    skos:inScheme hovoc:V1HarmCatalog ;
    skos:prefLabel "Harm by Deprivation (Comparative Non-Existence / Omission)"@en ;
    skos:definition "Blocking access to a good state a subject would otherwise have enjoyed—most notably death, which harms a person by depriving them of future experiences and projects."@en ;
    skos:scopeNote "Measured counterfactually by comparing actual non-existence or omission against the future goods the subject would otherwise have experienced."@en ;
    skos:broader hovoc:TeleologicalDeprivationCategory ;
    dcterms:bibliographicCitation "Nagel, Thomas. 'Death,' Noûs (1970)."@en .
```

The other 28 follow the same pattern. The broader targets must exist as individuals too, so the parent categories are created with the same pattern.

## Rules to carry with the tree

1. Kinds are classes, roles are roles. Test: can the entity stop being this kind without ceasing to exist? If yes, it is a role.
2. Named bodies are instances, kinds are classes. OSHA is an instance of RegulatoryInstitution, not a subclass.
3. Legal status is a determination. Legal personhood and regulatory authority are recorded with jurisdiction and norm.
4. No agent, no act. An event with no identified agent stays an Event with a missingness status.
5. Valence stays out of the schema. Harm and harmfulness appear only in determinations.
6. Harm categories are individuals, not classes. A category is a concept a perspective uses. Membership of a category class is a curation fact; applying a category to a case is a ClassificationClaim.
7. Perspectives are first-class. A PerspectiveType exists whether or not anything holds it. Holders are optional, repeatable, time-indexed relations.
8. Hierarchy among categories is recorded (`skos:broader`) within a catalog, never as subclassing.
9. Partiality is declared. Each catalog and council states what it can see and what it cannot.

## Open items

- State: Quality or Situation (decision needed).
- ExposureSituation: physical situations as social objects (tension with DUL).
- Verify (P) classes against the published file: Corporation, Institution, RegulatoryInstitution, Norm, Organization, Collection.
- Confirm the DUL version before alignment is final (the mirror read is 3.22; other hosts report later versions).
- Source perspective for each v1 category (V1HarmCatalog is a placeholder until decided). Ledger V2 and O10: whether catalogs are keyed to perspectives.
- Holder kinds for `heldBy`, `transmittedBy`, `usedBy` (ledger S15, S22).
- Scope of disciplines and traditions as things in the model (ledger S21). Not in the tree until decided.
- Names of the claim properties (`hasClassificationClaim`, `claimsCategory`, `usedPerspective`, `citesBasis`): provisional.
- The v1 value classes (`ComparativeBaselineValue` and the other five): where they go.
- Metaperspective: whether the model is an instance of its own perspective type (ledger S32).
- Licence: IRI reference only until T1 is closed.
