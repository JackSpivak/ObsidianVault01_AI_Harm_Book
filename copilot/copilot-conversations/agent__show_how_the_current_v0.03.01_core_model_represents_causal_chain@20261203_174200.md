---
epoch: 1796344920840
mode: agent
backendId: opencode
sessionId: "ses_dc180959dffe9DR8g5tdDOwcXs"
model: '{"baseModelId":"google/gemini-3.5-flash-lite","effort":"low"}'
tags:
  - copilot-conversation
topic: "v0.03.01 core model causal chain"
usage: '{"usedTokens":29900,"contextWindow":1048576,"updatedAt":1796344993864}'
---

**user**: show how the current v0.03.01 core model represents causal chain
[Timestamp: 2026/12/03 17:42:00]

**ai**: In the current **v0.03.01** core model of the Harm Ontology, causation and causal chains are not treated as monolithic, objective, single-cause sequences. Instead, the model represents causal architecture through a layered, perspective-relative, and modular approach. 

The representation of causal chains rests on four core pillars:

---

### 1. Factors and Causal Roles (`[[HO-I.a Factor and CausalRole]]`)
Rather than reducing causation to a sequence of raw "events" (which struggles to handle structural conditions, omissions, or background states), the ontology separates **what a thing is** from **what part it plays in a specific chain**:
* **Factor**: Neutral entities that can act as causal inputs. Factor types include *Acts, Processes, Omissions, Conditions, Structures,* and *Risks*.
* **CausalRole**: The specific part a factor plays in one particular chain (e.g., *Trigger, Enabler, Amplifier, Conduit, ProximateCause, DistalCause*). 
* **Role Properties**: Roles carry specific attributes such as causal necessity (but-for, sufficient, overdetermined, contributory), proximity, causal share, distribution, foreseeability, and associated answerable agents. Because roles are distinct from the factors themselves, the *same* factor can play different roles in different chains (e.g., an engagement loop can be an *amplifier* of radicalization in one chain and a *trigger* for sleep loss in another).

### 2. Factor Assemblies & The "Perfect Storm" (`[[HO-003 Causal Assembly - the Perfect Storm]]`, `[[HO-005 Assessed Membership and Systematic Omission]]`)
Real-world harms—especially complex AI or systemic harms—seldom stem from a single isolated cause. Instead, they arise from an assembly of contributing factors:
* **`FactorAssembly` (Thin Container)**: A causal assembly is treated as a thin container (an identifier and label only). 
* **`participatesIn`**: Factors link to assemblies via `participatesIn`. 
* **As-Assessed Membership**: Crucially, whether factors are "jointly sufficient" or belong to an assembly is **not** asserted as an objective truth. Instead, membership, sufficiency, and omissions are supplied entirely by competing or aligned **`CausalAssessment`** records. 
* **Systematic Omission**: Because omission is normal in reality, the model tracks what factors were `leftOut` of an assessment and whether that omission was a blind spot, negligent, or suppressed.

### 3. Assessment-Driven Attribution and Non-Exclusive Conflict Rules (`[[HO-002.a Assessment-Everywhere Test Strategy]]`, `[[Harm Ontology v3 Toy Case Results]]`)
Causation is evaluated through **`CausalAssessment`** (a specialized subclass of Assessment):
* **Additive vs. Exclusive Claims**: To prevent false disputes (where two analysts name different contributing factors like a policy flaw vs. a software bug), causal attributes are typed as non-exclusive by default. Contributing factors are **additive**; a genuine conflict (resulting in a status of **Disputed**) only occurs when an assessment explicitly *denies* a cause or claims it is the *sole* cause.

### 4. Horizons and Bounded Chains (`[[HO-006 Causal Chain - an Assessed Selection with a Horizon]]`, `[[HO-004 Criticality, Leverage and the Limits of Scope]]`)
Effects ramify indefinitely into an open future and past, making a "complete" causal chain an unreachable limit concept:
* **Horizon-Bounded Selection**: Chains are selected and bounded by a declared **horizon** (`assessmentHorizon` / `maxHorizon`). 
* **Chain-Level Claims**: Analysts can evaluate the net result or trajectory across a chain without claiming exhaustive completeness. Including the horizon in the claim key ensures that differing timescales (e.g., "beneficial at 2 years" vs. "harmful at 20 years" / *the Sai Weng effect*) are correctly managed as distinct scoped claims rather than false contradictions.
<!-- copilot-message {"tools":["glob (search)","grep (search): 01_Harm_Ontology_Engine/v0.03.01","read (read): 01_Harm_Ontology_Engine/v0.03.01/01_Core_Model/HO-006 Causal Chain - an Assessed Selection with a Horizon.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/01_Core_Model/HO-003 Causal Assembly - the Perfect Storm.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/01_Core_Model/HO-I.a Factor and CausalRole.md"]} -->
[Timestamp: 2026/12/03 17:42:00]

**user**: can you show simplified visual diagram
[Timestamp: 2026/12/03 17:42:39]

**ai**: Here is a simplified visual diagram of how the v0.03.01 core model represents causal chains, factors, assemblies, and assessments:

```mermaid
graph TD
    subgraph Factors & Roles Layer
        F[Factor <br/><i>(Act, Process, Omission, Condition, Structure, Risk)</i>] -->|plays role| CR[CausalRole <br/><i>(Trigger, Enabler, Amplifier, Conduit, etc.)</i>]
        CR -->|withinAssembly / participatesIn| FA[FactorAssembly <br/><i>(Thin Container: The "Perfect Storm")</i>]
    end

    subgraph Assessment Layer (Perspective-Relative)
        CA[CausalAssessment <br/><i>Subclass of Assessment</i>] -->|assesses membership & sufficiency| FA
        CA -->|assesses causal link| F
        CA -->|uses standard / procedure| P[EvaluativeStandard & Procedure]
        CA -->|bounded by| H[Horizon <br/><i>assessmentHorizon / maxHorizon</i>]
    end

    subgraph Outcomes & Effects
        FA -->|sufficientFor / leadsTo| Eff[Effect / Outcome]
    end

    style FA fill:#f9f,stroke:#333,stroke-width:2px
    style CA fill:#bbf,stroke:#333,stroke-width:2px
    style F fill:#fbf,stroke:#333,stroke-width:1px
    style CR fill:#fbf,stroke:#333,stroke-width:1px
```

### Key Takeaways from the Structure:
1. **Separation of Object and Role**: A **Factor** is what a thing *is*, while a **CausalRole** is the specific part it plays in a given chain.
2. **The "Perfect Storm" Container**: Factors participate in a **FactorAssembly** (a thin container representing a multi-factor cause).
3. **Assessed, Not Asserted**: Membership, sufficiency, and omissions are never declared as absolute objective facts—they are entirely supplied and contested via **CausalAssessments**.
4. **Horizon Bounding**: Chains and assemblies are evaluated under a declared **Horizon** to handle ramifying long-term effects without requiring an impossible, fully complete causal history.
[Timestamp: 2026/12/03 17:42:39]

**user**: structure diagram failed can you fix?
[Timestamp: 2026/12/03 17:43:11]

**ai**: Here is a simplified and cleaner version of the diagram with plain-text labels to ensure it renders correctly:

```mermaid
graph TD
    subgraph Factors and Roles
        F[Factor: Act, Process, Omission, Condition] --> CR[CausalRole: Trigger, Enabler, Amplifier]
        CR --> FA[FactorAssembly: Thin Container]
    end

    subgraph Assessment Layer
        CA[CausalAssessment] -->|assesses membership| FA
        CA -->|assesses attribution| F
        CA -->|bounded by| H[Assessment Horizon]
    end

    FA --> Eff[Effect and Outcome]
```
[Timestamp: 2026/12/03 17:43:11]