---
epoch: 1795924045212
mode: agent
backendId: opencode
sessionId: "ses_dda9703baffeNUDmiLqVrWsttI"
model: '{"baseModelId":"anthropic/claude-haiku-5-5","effort":"low"}'
tags:
  - copilot-conversation
topic: "SKOS vocabulary structure"
usage: '{"usedTokens":78555,"contextWindow":1000000,"updatedAt":1795924114788}'
---

**user**: Build SKOS vocab structure
[Timestamp: 2026/11/28 20:47:25]

**ai**: The **SKOS (Simple Knowledge Organization System) vocabulary structure** in the Harm Ontology architecture is designed to strictly separate **lexical and interdisciplinary meaning** (the vocabulary layer) from **formal logic and reasoning** (the OWL schema layer). 

As established in [[Classes and Concepts - How Elements Are Represented]] and [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]], keeping terminologies in SKOS prevents non-logical labeling hierarchies from burdening the OWL reasoner while allowing rich, multi-perspective reconciliation.

---

### 1. The Three-Layer Architecture
1. **Ontology Layer (OWL / `ho:`):** Structural classes (`ho:PerspectiveType`, `ho:Assessment`) and object properties (`ho:congruence`, etc.) used for formal reasoning and querying.
2. **Profiles Layer (SHACL / `hosh:`):** Validation rules and domain profiles defining completion and missingness requirements.
3. **Vocabulary Layer (SKOS / `hov:` & discipline schemes):** Curated concept schemes (`skos:ConceptScheme`), cross-discipline hub concepts (`skos:Concept`), discipline-specific spoke concepts (`law:`, `eth:`, `phil:`, `pol:`, `sci:`, `cog:`, `lit:`, `soc:`, `psy:`, `int:`), and crosswalk mappings.

---

### 2. Concept Schemes (`skos:ConceptScheme`)
The vocabulary layer is organized into dedicated schemes:
* **The Hub Scheme (`hov:hubs`):** Groups cross-discipline concept hubs (`skos:Concept`) that capture recurrent ideas across fields (e.g., `hov:congruence`, `hov:omission`, `hov:blindSpot`).
* **Discipline & Tradition Schemes:** Each recognized domain has its own concept scheme containing its native terms (spokes):
  * `law:` — Law vocabulary (e.g., `law:congruence`)
  * `eth:` — Ethics vocabulary (e.g., `eth:operativeMaxim`)
  * `phil:` — Philosophy vocabulary (e.g., `phil:zhengming`)
  * `pol:` — Political theory vocabulary (e.g., `pol:sprachregelung`)
  * `sci:` — Philosophy of Science vocabulary (e.g., `sci:cargoCultScience`)
  * `cog:` — Cognitive science vocabulary
  * `psy:` — Developmental psychology vocabulary
  * `soc:` — Sociology vocabulary
  * `lit:` — Literature vocabulary
  * `int:` — Integral theory vocabulary

---

### 3. The Hub-and-Spoke Pattern & Mapping Properties
Instead of forcing every discipline into a single rigid hierarchy, terms from different traditions are mapped to neutral central **hubs** using standard SKOS semantic mapping properties:
* `skos:exactMatch`: The terms are fully interchangeable.
* `skos:closeMatch`: Nearly identical; usable across most contexts.
* `skos:narrowMatch`: The discipline's term represents a more specific case of the hub.
* `skos:broadMatch`: The discipline's term is broader than the hub concept.
* `skos:relatedMatch`: Conceptually connected, but distinct phenomena.

Each mapping link also carries context such as `skos:scopeNote` detailing nuances, and `hov:assertedBy` recording source provenance.

---

### 4. Rich Documentation Properties
Every concept in the SKOS layer is fully documented using standard W3C SKOS and custom project extensions:
* **Identification:** `skos:prefLabel`, `skos:altLabel`
* **Semantics:** `skos:definition`, `skos:scopeNote`, `skos:example`, `skos:editorialNote`, `skos:historyNote`
* **Custom Annotations:** `hov:explanation`, `hov:boundaryTests`, `hov:citationVerification`, `hov:keyThinkers`, `hov:assertedBy`

---

### 5. Ordered Collections for Scales
For developmental or dimensional hierarchies (such as Integral altitude scales, Gebser stages, or Kohlberg moral levels), the SKOS vocabulary structure utilizes `skos:OrderedCollection` coupled with `skos:memberList` to preserve sequential ranking (e.g., lowest to highest).
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","glob (search)","grep (search)","read (read): 04_Ideas Topics Concepts/Harm Ontology/Vocabulary Crosswalk - Concept Hubs and Discipline Schemes.md","read (read): 04_Ideas Topics Concepts/Harm Ontology/ontology/tests/three_layer_mini/ho-vocabulary-mini.ttl","read (read): 04_Ideas Topics Concepts/Harm Ontology/ontology/scripts/build_three_layer_mini.py"]} -->
[Timestamp: 2026/11/28 20:47:25]

**user**: read harm ontology handoff
[Timestamp: 2026/11/28 20:48:01]

**ai**: **Error:** Internal error: You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://aistudio.google.com/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/rate-limit. 
* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000, model: gemini-3.5-flash-lite, description: Generate content input tokens per minute limit exceeded on Free Tier. See https://aistudio.google.com/docs/rate-limits.
Please retry in 54.103225131s.
more message: Internal error: You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://aistudio.google.com/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/rate-limit. 
* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000, model: gemini-3.5-flash-lite, description: Generate content input tokens per minute limit exceeded on Free Tier. See https://aistudio.google.com/docs/rate-limits.
Please retry in 54.103225131s.
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)"]} -->
[Timestamp: 2026/11/28 20:48:01]

**user**: resume
[Timestamp: 2026/11/28 20:48:24]

**ai**: I've read **Handoff — Harm Ontology** (`03_The Writer's Room/Handoff - Harm Ontology.md`). It was last updated 2026-11-25, and the chats from 11-25 to 11-28 are not reflected in it.

**Status**
- The v3 design is drafted in [[Harm Ontology v3 - Draft Structure]]. No production v3 `.ttl` exists yet.
- Nothing is adopted. Variant B of the assessment-everywhere test can't be adopted until the non-expert test passes.
- Migration Phase 0 is partly done: the v1 `.ttl` is repaired and validated, and the tooling is set up.

**Current focus (2026-11-25): common schema and DUL alignment**
- Every harm is proposed as a `HarmDetermination` with `hasBearer`, `judgesState`, `atHorizon`, `assessedBy`, `perspective` and `standard`.
- Logged on 11-25: the shallow actor tree, AffectedEntity replacing Receptor, functional harm as a determination subclass, the bearer declaration, and the competency-question method.
- Open items to settle first are HD21 (State), HD9 (Situation and Event bearers), HD24 (naming) and HD26 (DUL checks), in [[Harm Ontology v3.1 — Feature Roadmap and Change Ledger]].
- The saved tree in [[Harm Ontology v0.03.01 Draft Model]] is out of date and awaits your confirmation before it is replaced.

**Later focus (2026-11-25): nonce tests**
- Question: does querying the ontology's relations change what a model finds, compared with reading the file as text?
- Two inconsistencies so far: the same node reads differently across runs, and one perpetrator property is read in opposite ways across texts.
- Still to do: expert judgments for the five texts, a provenance check on quoted definitions, and a model-only condition.
- Nothing from this session is logged in [[Decisions_Log]].

**Pending decisions and open issues**
- Splitting Assessment into Causal, Valence and Responsibility (HO-005).
- Causal standards such as but-for, NESS and INUS.
- Reifying `participatesIn` as a claim.
- A v4 Chain class (HO-006).
- The evidence anchor.
- HO-007 on agents, participation and assessing organizations, which is still awaiting your confirmation of its bookmark shape.
- Editor-first requirement: you rejected generated pages and scripts as the way to maintain the model, and everything must be editable in Protégé. Instances still show no properties to fill in, because classes have no domains, ranges or property groups yet.
- The layer-1 name "schema" is adopted but not logged.
- Narrative placement is open again.

**Next steps from the handoff**
1. Test the Horizon case (R01), which needs sourced research first.
2. Re-read author decisions 5–21 before building further on them.
3. Confirm or challenge the toy-case scoring, and answer the CQ8 "directly affected" wording question.

**Cautions**
- Toy data is fiction, and claims that the structure "blocks" traps are hypotheses.
- Many references are from memory and unverified.
- The root files `Interdisciplinary_Harm_Ontology_Compendium.md` and `Interdisciplinary Harm Ontology.ttl` await an archive decision. Ask before moving them.

Your earlier request was "Build SKOS vocab structure." That is not in the handoff's next steps. Do you want me to continue with that, or with one of the items above?
<!-- copilot-message {"tools":["read (read): 03_The Writer's Room/Handoff - Harm Ontology.md"]} -->
[Timestamp: 2026/11/28 20:48:24]