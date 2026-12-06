---
epoch: 1796532297945
mode: agent
backendId: opencode
sessionId: "ses_db82d1770ffeK5k5R7bvCnwi08"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
usage: '{"usedTokens":42055,"updatedAt":1796532358961}'
topic: "SKOS properties on harm"
---

**user**: skos: properties on harm
[Timestamp: 2026/12/05 21:44:57]

**ai**: 
<!-- copilot-message {"tools":["execute (other)","glob (search)","grep (search)"]} -->
[Timestamp: 2026/12/05 21:44:57]

**user**: skos: properties on harm only derived from vault notes or conversations not from LLM training or web
[Timestamp: 2026/12/05 21:45:44]

**ai**: Based on the vault notes, architecture specifications, and recorded design conversations (such as [[Harm Ontology v0.03.01 Draft Model]], the SKOS vocabulary build discussions, and the [[Decisions_Log]]), the SKOS properties and classes utilized to structure, annotate, and interconnect harm categories within the vault's vocabulary layer (`hovoc:`) are categorized below:

---

### 1. Core Identification & Labelling Properties
* **`skos:prefLabel`**: The primary preferred term for the harm category within its concept scheme.
* **`skos:altLabel`**: Alternative labels, domain-specific terminology, alternative phrasing from specific historical thinkers, or tradition-specific names (notably used for tradition labels per decision log entries).

### 2. Narrative & Definitional Annotation Properties
* **`skos:definition`**: The formal boundary and definition establishing what the category covers.
* **`skos:scopeNote`**: Contextual boundaries, application scope, and explicit exclusions (what the category *does not* cover).
* **`skos:note`**: General explanatory narrative and substantive commentary detailing the philosophical or legal grounding of the harm concept.
* **`skos:historyNote`**: Provenance, intellectual history, and historical evolution of the concept (carrying over council review findings and v1 source lineages).

### 3. Operational & Editorial Guidance Properties
* **`skos:usageNote`**: Specific guidance on when and how to apply the harm category during an assessment.
* **`skos:example` / `skos:usageExample`**: Illustrative, real-world examples demonstrating the harm category in practice.
* **`skos:editorialNote`**: Editorial caveats, internal tensions, open verification notes, and unresolved review questions.

### 4. Hierarchy & Structural Properties
* **`skos:broader`**: Hierarchical link connecting a category to its parent concept within a concept scheme (forming the hierarchical tree of harm categories).
* **`skos:topConceptOf`**: Designates the root and top-level categories at the apex of a scheme.
* **`skos:inScheme`**: Links a vocabulary concept to its containing `skos:ConceptScheme` (noted in the vault as being generated automatically from ontology membership relations like `usesHarmCategory` rather than hand-edited).

### 5. Vocabulary & Collection Classes
* **`skos:Concept`**: The fundamental RDF class for vocabulary terms (e.g., `PerspectivalHarmCategory` individuals).
* **`skos:ConceptScheme`**: The RDF class representing catalogs and vocabularies (e.g., `hovoc:V1HarmCatalog`, `hovoc:LegalPerspectiveVocab`).
* **`skos:OrderedCollection`** & **`skos:memberList`**: Utilized for developmental or dimensional hierarchies (such as Integral altitude scales and moral/developmental stages) to preserve sequential ranking.

### 6. Cross-Discipline Mapping Properties
* **`skos:exactMatch`**: Indicates full interchangeability between discipline terms and hub concepts.
* **`skos:closeMatch`**: Indicates nearly identical meaning, usable across most contexts.
* **`skos:narrowMatch`**: Indicates the discipline's term represents a more specific case of the hub concept.
* **`skos:broadMatch`**: Indicates the discipline's term is broader than the hub concept.
* **`skos:relatedMatch`**: Indicates conceptual connection between distinct phenomena across disciplines.
<!-- copilot-message {"tools":["glob (search)","read (read): copilot/copilot-conversations/harm upper property families.md","grep (search)"]} -->
[Timestamp: 2026/12/05 21:45:44]

**user**: harvest this verbatim as core compass
[Timestamp: 2026/12/05 21:50:01]

**ai**: **Error:** Internal error: You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://aistudio.google.com/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/rate-limit. 
* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000, model: gemini-3.5-flash-lite, description: Generate content input tokens per minute limit exceeded on Free Tier. See https://aistudio.google.com/docs/rate-limits.
Please retry in 51.083546625s.
more message: Internal error: You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://aistudio.google.com/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/rate-limit. 
* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000, model: gemini-3.5-flash-lite, description: Generate content input tokens per minute limit exceeded on Free Tier. See https://aistudio.google.com/docs/rate-limits.
Please retry in 51.083546625s.
<!-- copilot-message {"tools":["glob (search)","read (read): copilot/skills/idea-harvester/SKILL.md","read (read): 00_Core_Compass/CC-000 Core Compass Root.md","read (read): 00_Core_Compass/_Core Compass Bookmark Index.md"]} -->
[Timestamp: 2026/12/05 21:50:01]

**user**: resume
[Timestamp: 2026/12/05 21:50:23]

**ai**: 
<!-- copilot-message {"tools":["glob (search)","read (read): 00_Core_Compass/Templates/Template - Core Compass Idea.md","write (edit): 03_Ideas_and_Inquiries/_Unfiled Ideas/SKOS Properties on Harm (verbatim).md"]} -->
[Timestamp: 2026/12/05 21:50:23]