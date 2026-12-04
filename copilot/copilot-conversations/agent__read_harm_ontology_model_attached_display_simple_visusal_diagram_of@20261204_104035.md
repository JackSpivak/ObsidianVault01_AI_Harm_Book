---
epoch: 1796406035987
mode: agent
backendId: opencode
sessionId: "ses_dbddce41cffe6pZ9JCixZxOpnq"
model: '{"baseModelId":"google/gemini-3.5-flash-lite","effort":"low"}'
tags:
  - copilot-conversation
topic: "Harm ontology perspective diagram"
usage: '{"usedTokens":24994,"contextWindow":1048576,"updatedAt":1796406218320}'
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