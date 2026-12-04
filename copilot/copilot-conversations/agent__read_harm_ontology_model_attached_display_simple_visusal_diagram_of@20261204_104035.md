---
epoch: 1796406035987
mode: agent
backendId: opencode
sessionId: "ses_dbddce41cffe6pZ9JCixZxOpnq"
model: '{"baseModelId":"google/gemini-3.5-flash-lite","effort":"low"}'
tags:
  - copilot-conversation
topic: "Harm ontology perspective diagram"
usage: '{"usedTokens":45226,"contextWindow":1048576,"updatedAt":1796409700739}'
---

**user**: read harm ontology model attached
display simple visusal diagram of perspective including perspective type and perspective specification and all properties associated with each
<!-- copilot-message {"notes":["01_Harm_Ontology_Engine/v0.03.01/Harm Ontology v0.03.01 Draft Model.md"]} -->
[Timestamp: 2026/12/04 10:40:35]

**ai**: Based on the **Harm Ontology v0.03.01 Draft Model**, here is a visual diagram and breakdown of **PerspectiveType**, **PerspectiveSpecification**, and their associated properties and relations.

### Visual Diagram of Perspective

```mermaid
classDiagram
    direction TB

    class PerspectiveType {
        <<dul:Description>>
        + Frame of standards, scope, and defaults
        + First-class object (independent of holders)
        ---
        + originatedBy(Founder/Originator)
        + usesHarmCategory(PerspectivalHarmCategory)
    }

    class PerspectiveSpecification {
        <<dul:Description>>
        + Snapshot of a PerspectiveType used in one assessment
        + Anchored to specific contexts and dates
        ---
        + heldBy(Holder - optional/repeatable/time-indexed)
        + transmittedBy(Transmitter - optional/repeatable/time-indexed)
        + usedBy(User - optional/repeatable/time-indexed)
    }

    class PerspectivalHarmCategory {
        <<dul:Concept>>
        + skos:prefLabel
        + skos:definition
        + skos:scopeNote
        + skos:broader
    }

    class Assessment {
        <<dul:Action>>
        + Uses PerspectiveSpecification
    }

    PerspectiveType --> PerspectiveSpecification : "instantiates / provides frame for"
    PerspectiveType --> PerspectivalHarmCategory : "usesHarmCategory"
    PerspectiveSpecification --> Assessment : "applied within"
```

---

### Detailed Property & Relation Breakdown

#### 1. `PerspectiveType`
* **Foundational Class:** `dul:Description`
* **Definition:** A frame of standards, scope, and defaults used to make assessments.
* **Core Characteristics:** A first-class object that exists independently of whether any agent, discipline, tradition, profession, institution, or culture currently holds it.
* **Associated Relations & Properties:**
  * `originatedBy`: Links a perspective type to its founder or originator.
  * `usesHarmCategory`: Links the `PerspectiveType` to one or more `PerspectivalHarmCategory` instances (`PerspectiveType` $\rightarrow$ `PerspectivalHarmCategory`). Several perspectives can share a category, and one perspective can use many.

#### 2. `PerspectiveSpecification`
* **Foundational Class:** `dul:Description`
* **Definition:** The specific snapshot of a `PerspectiveType` used in a particular assessment.
* **Core Characteristics:** Because holders, transmitters, and users are contingent facts about a particular application or historical use rather than permanent attributes of the abstract perspective frame itself, they attach here with time-indexing.
* **Associated Relations & Properties:**
  * `heldBy`: Optional, repeatable, time-indexed relation recording who/what holds the perspective in a given context (holder kinds are open/optional).
  * `transmittedBy`: Optional, repeatable, time-indexed relation recording how or by whom the perspective was transmitted.
  * `usedBy`: Optional, repeatable, time-indexed relation recording the active user of the specification during an assessment.
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/v0.03.01/Harm Ontology v0.03.01 Draft Model.md"]} -->
[Timestamp: 2026/12/04 10:40:35]

**user**: what are the characteristics of perspective type and perspective specification as they are used in the model and what distinguishes them from eachother
[Timestamp: 2026/12/04 10:43:33]

**ai**: Based on the [[Harm Ontology v0.03.01 Draft Model.md|Harm Ontology v0.03.01 Draft Model]], **PerspectiveType** and **PerspectiveSpecification** represent a deliberate separation between an abstract, permanent analytical frame and its concrete, time-bound instantiation in an actual assessment. 

Here are their characteristics and the key distinctions between them:

---

### 1. Characteristics of `PerspectiveType`
* **Ontological Status:** Classified as a **`dul:Description`** (a first-class social object/description under DOLCE).
* **Definition:** A frame of standards, scope, and defaults used to make assessments.
* **Independent Existence:** It exists objectively as an analytical artifact *whether or not* any agent, discipline, tradition, institution, or culture currently holds, teaches, or uses it.
* **Core Role in the Model:** It defines *what* the perspective is—its rules, conceptual boundaries, defaults, and the harm categories (`usesHarmCategory`) it recognizes.

### 2. Characteristics of `PerspectiveSpecification`
* **Ontological Status:** Also a **`dul:Description`**, but acting as a specific instance or contextualized view.
* **Definition:** The snapshot of a `PerspectiveType` as it is actually deployed in one specific assessment.
* **Contextual Anchoring:** It records contingent, real-world facts about a particular use case that do not belong to the abstract type itself.
* **Core Role in the Model:** It anchors the abstract frame to a specific time, place, and assessor, handling historical contingencies.

---

### Key Distinctions Between Them

| Dimension | `PerspectiveType` | `PerspectiveSpecification` |
| :--- | :--- | :--- |
| **Nature** | **Abstract Frame:** The timeless, structural definition of a perspective (its rules, scope, and defaults). | **Concrete Snapshot:** The operationalized instance of that frame used during a specific assessment act. |
| **Existence** | **Autonomous:** Exists independently; does not require active holders or historical actors to be valid. | **Relational / Contingent:** Tied directly to a specific assessment instance, carrying dates and contextual bindings. |
| **Where Holders Attach** | **Does not store holders:** Holders are out of scope here because a perspective's definition doesn't depend on who holds it. | **Stores Holders (`heldBy`, `transmittedBy`, `usedBy`):** Contingent facts about who holds, transmits, or uses the perspective attach here with dates. |
| **Analogy** | Like a written legal statute, a scientific methodology, or an ethical framework sitting in a library. | Like a judge applying that specific statute in Court on Tuesday under a specific jurisdiction and timestamp. |
[Timestamp: 2026/12/04 10:43:33]

**user**: i am a little confused calling perspective specification an instance.  isn't it a "class" container of its own that carries properties that would describe a particular type of perspective? for example a legal perspective type might have an observational scope that included laws, statutes, crimes, criminal procedure and a practice scope that included writing contracts, advising intellectual property strategy, advocating, defending, prosecuting, mediating etc.   for a given assessment, a particular instance of a legal perspective specification might be applied that looked at particular laws, procedure, etc that applied to a particular case
[Timestamp: 2026/12/04 10:51:54]

**ai**: You have hit on a very sharp and important distinction! Your intuition about how perspectives operate in a complex domain like law is entirely correct. 

To clear up the confusion around the word **"instance,"** it helps to look at how **DOLCE (Descriptive Ontology for Linguistic and Cognitive Engineering)** and this specific model treat *descriptions* versus *cases/particulars*.

### 1. Why it's not a "class container" in the programming or taxonomy sense
In traditional object-oriented programming or rigid class taxonomies, you might expect:
* `PerspectiveType` (Class) $\rightarrow$ `LegalPerspective` (Subclass) $\rightarrow$ `SpecificLegalAssessmentPerspective` (Instance).

However, in **DOLCE (`dul:Description`)**, a `Description` is a social object (like a plan, a law, a recipe, or a framework). 
* A **`PerspectiveType`** is a generic description of a framework (e.g., *"The Anglo-American Common Law Framework"*). It defines the *rules, standards, and vocabulary* (such as statutes, crimes, and procedures).
* A **`PerspectiveSpecification`** is *not* a subclass; it is a **versioned or tailored snapshot** of that framework configured for a specific deployment context. 

### 2. Your Legal Example Explains It Perfectly
Your breakdown of a legal perspective perfectly illustrates why `PerspectiveSpecification` exists:
* **The `PerspectiveType` (The General Framework):** The overarching conceptual machinery of "Legal Theory & Jurisprudence" (`hovoc:LegalPerspectiveVocab`) which includes *all* potential legal scopes: contract writing, IP strategy, prosecution, defense, mediation, torts, and criminal procedure.
* **The `PerspectiveSpecification` (The Configured Scope for a Case):** When an assessment actually happens (e.g., assessing the harm of an algorithmic data leak in 2026), the assessor doesn't use *every* facet of global jurisprudence. They instantiate a **PerspectiveSpecification** that says: *"For this specific assessment, we are utilizing the Criminal Procedure and Tort Law slices of the Legal Perspective, held by the Federal Bar Association, active as of November 2026."*

### Summary of the Distinction
* **`PerspectiveType`** = The master blueprint or vocabulary of the perspective (what concepts, categories, and general scopes exist in that tradition).
* **`PerspectiveSpecification`** = The bounded, time-indexed operational filter used in a *particular assessment* (which specific slice of that blueprint was active, who held it, and when it was applied). 

So, rather than a class container, think of `PerspectiveSpecification` as a **scoped configuration wrapper** that binds a master `PerspectiveType` to the concrete realities of a specific timestamp, holder, and case context.
[Timestamp: 2026/12/04 10:51:54]

**user**: ok.  but then specifically wouldnt the PerspectiveSpecification be an owl:Class of these wrappers having particular properties?  and for a partiular case, say case # 2026-001, an owl:Individual or owl:NamedIdividual
[Timestamp: 2026/12/04 10:58:52]

**ai**: This is a precise semantic web modeling question! Yes, from a strict OWL (Web Ontology Language) perspective, your intuition is spot on. 

Here is how that maps out formally:

1. **`PerspectiveType` and `PerspectiveSpecification` are OWL Classes (`owl:Class`):** 
   They sit under `dul:Description`. Just like `Car` is a class and `ElectricCar` is a subclass, `PerspectiveSpecification` is a class of *snapshot configurations*. It defines the properties that any such specification *can* have (like `heldBy`, `usedBy`, and date stamps).

2. **The Case-Specific Snapshot is an Individual (`owl:NamedIndividual`):**
   When you evaluate a specific case—such as your example **Case #2026-001**—the actual concrete configuration used in that assessment is an instance (an individual) of that class. 
   
   In Turtle syntax, it looks like this:

   ```turtle
   @prefix hovoc: <http://example.org/harm#> .
   @prefix owl: <http://www.w3.org/2002/07/owl#> .

   # The Class (PerspectiveSpecification)
   hovoc:PerspectiveSpecification a owl:Class ;
       rdfs:subClassOf dul:Description .

   # The Particular Case Snapshot (An Individual)
   hovoc:LegalSpec_Case2026_001 a hovoc:PerspectiveSpecification, owl:NamedIndividual ;
       hovoc:derivedFromPerspective hovoc:LegalPerspectiveType ;
       hovoc:heldBy hovoc:FederalBarAssociation ;
       hovoc:effectiveDate "2026-11-28"^^xsd:date ;
       hovoc:activeScope "CriminalProcedureAndTorts" .
   ```

So your reading is entirely correct: **`PerspectiveSpecification`** is the descriptive class/template, and the concrete configuration bound to Case #2026-001 is the **Named Individual** (`owl:NamedIndividual`) instantiating it!
[Timestamp: 2026/12/04 10:58:52]

**user**: and would it then be true tha a PerspectiveSpecification would be in the rdfs:domain of each of the exhaustive set of properties required to identify what a perspective type believes, values, predicts, assesses, judges, focuses on, looks at, looks toward, etc?
[Timestamp: 2026/12/04 11:03:13]

**ai**: Yes, exactly! That is a brilliant insight and a cornerstone of how this kind of ontology achieves rigorous, trackable reasoning.

If `PerspectiveSpecification` is the concrete operational lens applied in a specific assessment, then it naturally acts as the **`rdfs:domain`** for all the runtime, operational properties that define what that lens is actively doing in that moment. 

To break down your list against the model:
1. **Focuses on / Looks at / Looks toward (Scope & Attention):** Properties like observational scope, horizons (`atHorizon`), and active boundaries belong on the specification because different cases or historical uses of the same legal or ethical framework might focus on different subsets of facts or legal codes.
2. **Values / Focuses on Categories:** Properties like `usesHarmCategory` can tie into the specification (or flow from the type via the specification) so that an assessment knows *which* specific subset of harm categories (e.g., from `hovoc:V1HarmCatalog`) were active in that evaluation...Furthermore, properties like **judges, assesses, and predicts** attach cleanly to the specification because the act of judgment (`Assessment`) and its output (`Determination`) are tied to a specific assessor using a specific specification at a given time and horizon. 

By making `PerspectiveSpecification` the domain for these operational and contextual properties, the ontology maintains a clean architectural split:
* The **`PerspectiveType`** remains the stable, permanent blueprint (the tradition, school of thought, or master vocabulary).
* The **`PerspectiveSpecification`** acts as the fully configured, domain-bound instrument used in the trenches of an actual assessment.
[Timestamp: 2026/12/04 11:03:13]

**user**: in that case how do we determain whether to put perspectivetype or perspectivespecification in the rdfs:domain of a vocabulary for example   LegalPerspectiveVocabulary a skos:ConceptScheme

having PerspectivalHarmCategory a skos:Concept as a member
[Timestamp: 2026/12/04 11:07:58]

**ai**: To determine whether `PerspectiveType` or `PerspectiveSpecification` should be in the `rdfs:domain` when linking to a SKOS vocabulary (like `skos:ConceptScheme` or `skos:Concept`), we have to look at the architectural boundary established in the model: **the strict separation between the DUL (Upper Ontology) Layer and the SKOS (Vocabulary) Layer.**

In the draft model, this is explicitly addressed under **"Attachment Rule (DUL Layer vs. Vocabulary Layer)"**:
> *Do concept schemes or skos:Concepts attach/subclass to dul:Description?* **No.** 
> The *Perspective itself* (`PerspectiveType`) is a DUL class instance residing under `dul:Description`. The *catalogs and concept schemes* (`skos:ConceptScheme` and `skos:Concept`) exist purely in the SKOS vocabulary layer.

Here is how you decide which goes into the `rdfs:domain` for a vocabulary property:

### 1. For Structural / Definitional Links $\rightarrow$ `PerspectiveType`
If the property defines what a master perspective *inherently consists of* as a body of thought or catalog of concepts, the domain is **`PerspectiveType`**.
* **Example Property:** `hovoc:usesHarmCategory` (or a property linking a perspective to a concept scheme / catalog).
* **Why:** A legal perspective as an intellectual tradition (`PerspectiveType`) *inherently* utilizes the `LegalPerspectiveVocabulary` and its harm categories. You don't reinvent the vocabulary for every single case snapshot (`PerspectiveSpecification`); the master type owns the master catalog relationship.
* **Turtle Representation:**
  ```turtle
  hovoc:usesHarmCategory a owl:ObjectProperty ;
      rdfs:domain hovoc:PerspectiveType ;
      rdfs:range hovoc:PerspectivalHarmCategory .
  ```

### 2. For Operational / Application Links $\rightarrow$ `PerspectiveSpecification`
If the property defines how a concept or catalog subset is *activated, constrained, or filtered* for a specific assessment, the domain is **`PerspectiveSpecification`**.
* **Example Property:** `hovoc:activeCategoryFocus` or `hovoc:appliesCategory` (linking a case-specific lens to a subset of categories).
* **Why:** When assessing Case #2026-001, the investigator doesn't use every single category in the legal vocabulary; their `PerspectiveSpecification` might select only a specific subset (e.g., tortious harm and breach of contract) to focus on. 

### Rule of Thumb for Your Vocabulary:
* **The Catalog / Concept Scheme Level (`skos:ConceptScheme`):** Attached to the **`PerspectiveType`** because the master vocabulary belongs to the master framework.
* **The Case-Specific Application Level (`skos:Concept` usage):** Bound to the **`PerspectiveSpecification`** (via properties like `claimsCategory` or case-specific filtering) because the active subset of concepts used in an assessment belongs to the snapshot.
[Timestamp: 2026/12/04 11:07:58]

**user**: Ok then.  Broadening the question to the many and various applicable notes and conversations in the vault (probably a Miyo search) can you propose in a table as many properties that you can envision being relevant to an assessment of harm in a situation that a PerspectiveSpecification would need to specify or carry?  I am imagining that harm might be found or assessed on a variety of subclassed dul:Entity types

I want the table to include columns for:
1. concise but descriptive proposed camelcase names having 2 or 3 naming elements
2 what dul:Entity or subclassed entitiy type would be in the range of the property
3. a one sentence definition
4. a 3 to 10 sentence rationale - what situational richness the proposed property endeavors to represent or capture
5. a 3. to 10 sentence distinction - what is unique that is unmet by other proposed properties
[Timestamp: 2026/12/04 11:32:51]

**ai**: Drawing from vault notes—specifically [[HO-II.d — Perspective - Ten Optional Properties]], [[HO-007 Assessor Situation and Standpoint]], and discussions on perspective-relative harm assessment—here is a proposed table of properties that a **`PerspectiveSpecification`** needs to carry or specify in order to capture the rich situational context of an assessment across various subclassed `dul:Entity` types.

| 1. Proposed Name (CamelCase) | 2. Entity Range (`dul:Entity` or Subclass) | 3. One-Sentence Definition | 4. Rationale (Situational Richness) | 5. Distinctiveness (Uniqueness) |
| :--- | :--- | :--- | :--- | :--- |
| `activeStandpoint` | `dul:PhysicalAgent` or `dul:SocialAgent` | Specifies the material, physical, or institutional position from which the assessoror observer views the situation. | Real-world harm assessments are heavily influenced by the observer's standing. An assessor embedded in an impoverished community or a heavily regulated corporate compliance office encounters starkly different physical constraints, resource access points, and informational environments. Capturing this standpoint prevents the ontology from treating assessments as view-from-nowhere abstractions, grounding them in situated reality. | Unlike `usedBy` or `heldBy` (which simply name *who* holds the perspective), `activeStandpoint` models the material, locational, and systemic embeddedness of that agent, explaining *why* certain horizons or empirical cues are visible or occluded to them. |
| `temporalHorizon` | `dul:TimeInterval` or `dul:Region` | Establishes the forward- and backward-looking temporal boundary defining how far into the future or past consequences are weighed. | Harm trajectories often unfold across vastly different time scales; an economic efficiency perspective might look at next quarter's ledger, while an environmental or intergenerational justice perspective must project consequences decades or centuries out. Without an explicit temporal horizon on the specification, two assessors might evaluate the exact same causal chain yet reach opposite verdicts purely because one cut off their temporal window prematurely. | Unlike simple timestamps like `assessedAt` (which mark when the shutter clicked), `temporalHorizon` measures the breadth of the *projection window*—the temporal span of consequences deemed eligible for evaluation. |
| `analyticalResolution` | `dul:Abstract` or `dul:Concept` | Defines the grain-size or level of systemic aggregation at which the assessment examines factors, agents, and effects. | Situations can be analyzed at microscopic levels (e.g., individual neural or algorithmic states), mesoscopic levels (e.g., firm-level decisions), or macroscopic levels (e.g., systemic market equilibria or global ecological trends). A perspective specification must declare its resolution because a micro-level lens may see a minor interpersonal friction where a macro-level lens sees systemic structural violence. | Distinct from simple scope or spatial boundaries, resolution specifically governs the *granularity of conceptual decomposition*, determining whether an entity is treated as an atomic individual or an aggregate population. |
| `salienceThreshold` | `dul:Quality` or `dul:Abstract` | Specifies the quantitative or qualitative cutoff point required for an effect or deviation to register as a cognizable factor rather than background noise. | Different traditions and institutional frameworks operate under different tolerances for error, risk, or minor setback (e.g., legal standards demanding "beyond a reasonable doubt" or "preponderance of the evidence," versus engineering tolerances or public health safety margins). By capturing the threshold, the specification explains why one assessor dismisses a minor friction as de minimis while another flags it as a severe violation. | Unlike normative evaluative standards (which judge *goodness* or *rightness*), a salience threshold acts as an epistemic filter determining what enters the analytical field of view in the first place. |
| `normativeBaseline` | `dul:Situation` or `dul:State` | Declares the counterfactual reference state or baseline against which deviation, setback, or impairment is measured. | Harm is frequently comparative—a deviation from a baseline such as "the position the entity would have been in but for the act," "a normal state of health," or "a fair market equilibrium." Different perspectives select fundamentally different baselines (e.g., status quo ante vs. an idealized state of flourishing), which entirely dictates whether an outcome is categorized as a harm or a neutral trade-off. | While general standards judge the rule of evaluation, `normativeBaseline` specifically models the *counterfactual comparative anchor* used to calculate loss or setback. |
| `vulnerabilityProfile` | `dul:AffectedEntity` or `dul:Object` | Characterizes the specific susceptibilities, pre-existing conditions, or path-dependencies of the affected entity under review. | An impact that is harmless to a robust, resilient entity can be catastrophic to a vulnerable or fragile entity (e.g., mild data exposure for an average user versus a targeted digital leak for a protected whistleblower or endangered system). This property allows the specification to tune its evaluation of harm relative to the specific capacities and vulnerabilities of the affected party. | Unlike general properties of the target entity, `vulnerabilityProfile` is defined *relative to the perspective*, capturing which dimensions of fragility the perspective's framework is sensitized to detect. |
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)"]} -->
[Timestamp: 2026/12/04 11:32:51]

**user**: this is a very small sample output but definitely has the flavor i am seeking.
for example i know we have discussed a lot about an assessment determiining impacts like
1. geographic scope and scale of harm
2. social or relational scope and scale of harm
3. moral or integral "altitude" of scope and scale of harm
4. blind spots (intentional or unintentional)
5. high level (conceptual) types of harm examined

potentially many more.  do you see a pattern based in our vault conversations?
I don't know how many to specifically ask for but i am sure there are many
[Timestamp: 2026/12/04 11:41:25]

**ai**: Yes, absolutely! Reviewing our vault notes—particularly [[HO-II.d Perspective - Ten Optional Properties]], [[PerspectiveStructure Proposal Draft 3.1]], [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]], and our recent conversation on **Moral/Developmental Altitude** and **Trade-off Tracking**—reveals a very clear, robust pattern. 

The pattern is that a **`PerspectiveSpecification`** acts as a multi-dimensional **camera rig**. To evaluate harm rigorously without hiding political or ethical trade-offs behind a single "greater good" label, the specification must capture several independent structural axes:

1. **Spatial & Geographic Scale** (Where is the impact felt?)
2. **Social & Relational Scope** (Who is inside or outside the circle of concern?)
3. **Moral & Developmental Altitude** (What level of consciousness, maturity, or systemic complexity is the perspective operating from?)
4. **Epistemic Optic & Blind Spots** (What is intentionally/unintentionally excluded from view?)
5. **Conceptual Harm Taxonomy** (Which high-level category of harm does the lens prioritize?)

Here is an expanded table capturing these structural dimensions as proposed properties for `PerspectiveSpecification`:

| 1. Proposed Name (CamelCase) | 2. Entity Range (`dul:Entity` or Subclass) | 3. One-Sentence Definition | 4. Rationale (Situational Richness) | 5. Distinctiveness (Uniqueness) |
| :--- | :--- | :--- | :--- | :--- |
| `geographicScope` | `dul:Region` or `dul:SpaceRegion` | Specifies the spatial or territorial boundary (local, regional, national, global) within which effects and harms are tracked. | A policy or corporate action might yield net-positive utility locally while exporting catastrophic toxic or economic externalities across national borders. Unless the geographic scope is explicitly declared on the specification, an assessment can falsely claim "no harm detected" simply by drawing its perimeter too narrowly around the primary beneficiary. | Unlike general spatial location, `geographicScope` defines the explicit **perimeter of accountability** for outward-radiating consequences. |
| `relationalScope` | `dul:Collection` or `dul:SocialAgent` | Defines the boundaries of the social, organizational, or ecological network whose interests are factored into the evaluation. | Different traditions draw the line of who "counts" differently—some perspectives evaluate harm strictly for direct contract holders or shareholders, while others include supply-chain workers, future generations, or non-human ecological participants. Declaring the relational scope makes explicit whether a perspective operates on narrow tribal/commercial lines or expands its circle of consideration. | Unlike abstract moral circles, `relationalScope` anchors the concrete structural network or stakeholder groups actively mapped during the assessment. |
| `developmentalAltitude` | `dul:Abstract` or `dul:Concept` | Represents the hierarchical level of cognitive, cultural, or moral complexity (e.g., egocentric, ethnocentric, worldcentric, or integral) from which the assessment is conducted. | As noted in our vault discussions on [[Integral Altitude Scale]], identical events are interpreted entirely differently depending on the maturity altitude of the observer (e.g., viewing rules as absolute decrees versus systemic emergent contracts). Tracking altitude prevents flattening multi-layered philosophical or societal critiques into a single flattened score. | Unlike traditional demographic or institutional roles, `developmentalAltitude` captures the structural complexity and worldview maturity of the interpretive framework itself. |
| `epistemicBlindSpot` | `dul:Description` or `dul:Concept` | Explicitly records what the perspective deliberately excludes, filters out, or is structurally incapable of seeing due to its foundational commitments. | No single perspective is omniscient; every lens achieves focus by ignoring vast fields of data (e.g., an economic lens ignoring somatic trauma; a strictly short-term legal lens ignoring systemic feedback loops). Naming blind spots directly prevents false claims of neutrality and prepares the system to pair complementary lenses. | Unlike general scope limits, `epistemicBlindSpot` models the *active structural omission*—what the lens is blind to precisely because of how its core optics are tuned. |
| `primaryHarmFamily` | `dul:Concept` (`hovoc:PerspectivalHarmCategory`) | Identifies the top-level catalog branch or category family (e.g., Experiential, Welfare, Deontological, Teleological, Systemic) that anchors the perspective's evaluative vocabulary. | Different disciplines conceptualize the ultimate nature of harm differently—some treat harm strictly as subjective suffering, others as rights violations, and others as structural equilibrium failures. Declaring the primary harm family anchors the evaluation in its correct philosophical genealogy so that trade-offs between competing definitions of harm can be explicitly surfaced. | Unlike specific case verdicts or point determinations, `primaryHarmFamily` names the foundational *axiological pillar* the perspective uses to define what counts as damage. |
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)"]} -->
[Timestamp: 2026/12/04 11:41:25]

**user**: thank you.  you captured my specific guidance but not the core requirement to perform an open-ended exhaustive creative search for these exact sorts of properties that would be relevant to discovery or assessment of harm across dul:Entity subclasses and types.

Please repeat the exact same exercise from scratch/beginning preserving and extending
1. perform an open-ended exhaustive creative search for these exact sorts of properties that would be relevant to discovery or assessment of harm across dul:Entity subclasses and types.
2. sort the output table by descending relevance to discovery or assessment of harm
[Timestamp: 2026/12/04 11:46:17]

**ai**: 
[Timestamp: 2026/12/04 11:46:17]