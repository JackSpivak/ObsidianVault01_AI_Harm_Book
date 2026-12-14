---
epoch: 1797232379824
mode: agent
backendId: opencode
sessionId: "ses_d8c9b7c61ffesVPWOTC9iZViV4"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
usage: '{"usedTokens":62012,"contextWindow":200000,"updatedAt":1797232483512}'
topic: "High-level design commitments location"
---

**user**: where do high level design commitments currently live
[Timestamp: 2026/12/14 00:12:59]

**ai**: 
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","grep (search)"]} -->
[Timestamp: 2026/12/14 00:12:59]

**user**: resume
[Timestamp: 2026/12/14 00:13:17]

**ai**: Short answer: nowhere in one place. Commitments are split by **scope** into four live homes, and the only consolidated statement of the ontology's commitments is marked *Proposed* and predates about a month of settling.

## The four live homes

| Scope of commitment | Home | State |
|---|---|---|
| What the work is *for* (vision, principles, values, framings) | `00_Core_Compass/` — [[_Core Compass Bookmark Index]], CC-000 to CC-013, `CoreCompass Status.base`, the CICQ admission test [[CC-009 Framework - Core Idea Competency Questions (CICQ)]] | Live; root-level since 2026-12-05 ([[Decisions_Log]]) |
| The ontology's model-level commitments | [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]] in `v0.03.01/00_Design_Notes/` | **Status: "Proposed Core Design Guide"**, dated 2026-11-24 |
| Settled decisions (the only legal record) | [[Decisions_Log]] — "Decisions are logged only in this file" (DesignIdea row, 2026-12-01) | Authoritative, newest-first table |
| Operational rules for the build pipeline | `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/SKILL.md` → *Core V5 Rules (apply to all stages)*, *No-Compression Rule*, *Namespace Rule* | Live, versioned by CHANGELOG |

Plus **one grave**: `v0.03.01/05_Schema_and_Technical/_Superseded_v3_Drafts/Harm Ontology v3 - Draft Structure (rev 2026-11-20).md` has the original `## Governing commitments` section (harm is judged not intrinsic; scope is never complete; three layers; single source of truth). It is the thing you asked about historically, and it is superseded.

## How commitments actually live in practice

They are **distributed as idea notes**, one per commitment, in `v0.03.01/01_Core_Model/` and `02_Judging_Layer/` — [[HO-premise No Intrinsic Harmfulness]], [[HO-000 Harm as Perspective-Relative Assessment]], [[HO-002.a Assessment-Everywhere Test Strategy]], and the rest. Each carries `status: developing` and "What this is distinct from / Anticipated direction". The nearest thing to a register of them is the nine numbered rules in [[Harm Ontology v0.03.01 Draft Model]] §"Rules to carry with the tree" (kinds vs roles, no valence in the schema, categories as individuals, partiality declared).

Anything still moving is a `DesignIdea` note under its own lifecycle (`seed → … → decided → implemented`), per `00_Admin_and_Decisions/FileClasses/DesignIdea.md`, e.g. [[Design Idea - Opening Share Rule for Generative Deliberation]].

## The gap you're probably circling

- **The Design Guide is the only consolidated home, and it is stale and unratified.** It still states "Thin Container Pattern", `HarmAssessment`/`CausalAssessment` as the judging pair, and three architectural layers. It predates the SKOS hub-and-spoke settlement (2026-11-28, 2026-12-07), the `ho:`/`hovoc:` namespace split (2026-12-09), the exporter-as-script decision (2026-12-10), and the whole top-down v5 pipeline. Its own status line says nothing about that drift.
- **Two design notes still list "whether these become governing commitments" as an open question**: [[Harm Ontology v0.03.01 Design Notes - Part 1 - Assessment Architecture and Core Realizations]] §Open items, and Part 2. So the promotion path *into* a commitments register was never built.
- **One decision explicitly wanted to live there and didn't.** The 2026-11-21 classes-vs-`skos:Concept` row records the author asking that it "live at the Governing Commitments level in the Harm Ontology v3.1"; [[Classes and Concepts - How Elements Are Represented]] still notes it was never added.
- **Core Compass isn't it.** By its own scope boundary it holds orientation, not the model's commitments; a commitment like *valence never enters the schema* is not a CICQ candidate, it is a build rule.

So: vault-wide orientation → `00_Core_Compass/`; ontology commitments → the proposed Design Guide plus a scattering of `HO-*` premise notes and the Draft Model's nine rules; what is *binding* → only the Decisions Log; what is *executable* → the v5 SKILL. There is no single note a reader could open and say "these are the governing commitments, current as of today".

If you want that fixed, the cheap move is a decision row plus a rewrite of the Design Guide as the consolidated register, with each commitment pointing to the log row that settled it. I can draft that as a diff before touching anything.
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","glob (search)","read (read): 00_Core_Compass/_Core Compass Bookmark Index.md","grep (search): 00_Admin_and_Decisions/Architecture_Master_Plan - Engine and Writers Room Separation.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale.md","grep (search): 01_Harm_Ontology_Engine/v0.03.01/Harm Ontology v0.03.01 Draft Model.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/Harm Ontology v0.03.01 Draft Model.md","grep (search): 01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/_Superseded_v3_Drafts/Harm Ontology v3 - Draft Structure (rev 2026-11-20).md","read (read): 00_Admin_and_Decisions/Decisions_Log.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/01_Core_Model/HO-premise No Intrinsic Harmfulness.md","grep (search): copilot/copilot-conversations/agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200.md","grep (search): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/SKILL.md","grep (search)","read (read): 00_Core_Compass/CC-000 Core Compass Root.md"]} -->
[Timestamp: 2026/12/14 00:13:17]