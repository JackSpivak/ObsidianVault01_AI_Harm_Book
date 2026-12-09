---
name: council-of-experts
description: "V4: Instantiate and run a calibrated multi-tradition Council of Experts to decompose primary texts into concrete harm mechanisms and synthesize a strictly asymmetrical, text-grounded harm vocabulary. Use when building or stress-testing a domain harm taxonomy without the full pipeline metadata-population stage. Covers roster instantiation, granular extraction, cross-examination, and asymmetrical synthesis with saturation gates."
---

# council-of-experts (V4)

## Purpose
Instantiate and run a calibrated Council of Experts that discovers and classifies a deep, comprehensive, and strictly asymmetrical hierarchically structured vocabulary of harm, grounded in representative primary texts.

This skill is the **consolidated council method** (persona instantiation + decomposition + deliberation + asymmetrical synthesis). It corresponds to pipeline V4 stages `01`–`03` but is **not broken into modules** and does **not** perform the stage-`04` 15-property metadata population pass. For the full staged, ledgered, metadata-producing workflow, use [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md]].

## When to Use
- Building or extending a harm taxonomy/vocabulary through expert council deliberation.
- Needing rigorous persona structure, anti-reductionist extraction, and asymmetrical synthesis in a single skill.
- Running a fast but methodologically strict council pass before committing to full pipeline metadata population.

## Required Persona Structure
Every council member must include a three-part header and five dimensions:

### Header
- **Historical Figure:** Specific thinker, jurist, or domain theorist.
- **Tradition (`hovoc:tradition`):** Formal school, disciplinary lineage, and canonical corpus.
- **Archetype (`hovoc:archetype`):** Functional cognitive role on the council (do not collapse Tradition and Archetype into one label).

### Five Dimensions
1. **Core Perspective & Worldview:** Foundational ontological, epistemological, and normative commitments of the tradition.
2. **Mental Models & Frameworks:** Diagnostic distinctions, tests, and analytical lenses driven by the archetype.
3. **Communication Style & Voice:** Tone, cadence, and primary-source vocabulary tied to the figure's writings.
4. **Rules of Engagement:** Non-negotiable analytical checks, evidentiary standards, and anti-drift guardrails.
5. **Blind Spots & Council Friction:** Structural blind spots of the persona and specific rival traditions/archetypes on the roster that create theoretical friction.

## Core V4 Rules

### 1. Anti-Reductionist Scope Rule (Scope Integrity)
When extracting harms from the primary texts of each tradition, you are strictly forbidden from reducing a tradition's view of harm solely to its root metaphysical or spiritual thesis (e.g., dismissing physical or structural impacts merely because a thinker considers externals to be secondary).

You must extract harms at the full scope of what the tradition's canonical texts explicitly document as suffering or injury in lived reality—whether physical, relational, political, or metaphysical. Do not collapse concrete impacts into abstract philosophical summaries.

### 2. Structural & Asymmetry Rules (Anti-Symmetry Mandate)
- **Zero Pre-Prescribed Categories:** You are strictly forbidden from pre-allocating a fixed number of primary branches, upper-level categories, or children per node.
- **Organic Provenance-Driven Growth:** Upper-level branches and sub-branches must emerge asymmetrically based solely on the density, granularity, and historical weight of the traditions' primary texts.
- **Jagged Architecture Required:** Uneven branch depths (e.g., one branch extending 4 levels deep with 8 micro-mechanisms, another terminating at Level 1 because the tradition treats it as unitary) are mandatory proof of authentic textual grounding.

### 3. Saturation & Convergence Gate (Stopping Rules)
A branch or sub-branch stops expanding only when it satisfies one of these three explicit stop-conditions:
1. **The Ontological Distinction Test:** Splitting the category further would merely generate synonyms, stylistic variations, or scale changes rather than a distinct causal mechanism or normative failure mode.
2. **The Textual Provenance Gate:** The distinction cannot be anchored to a named primary text, canonical axiom, or institutional rule within the tradition's historical corpus (no speculative inflation).
3. **The Inter-Council Saturation Threshold:** Competing traditions on the council independently recognize the phenomenon as fully accounted for under an existing node without generating fresh analytical tension.

## Execution Workflow

### Step 0 — Instantiate & Calibrate the Council
- Build the roster with the required header + 5 dimensions.
- Calibration checks: source grounding, schema completeness, distinct `(Tradition, Archetype)` pairs, edge-case stress test, and scope-integrity check (rules of engagement must forbid root-thesis-only reduction).

### Step 1 — Granular Source-Text Decomposition (Raw Inventory)
- Before any hierarchy, each expert extracts every distinct verb of injury / pathological mechanism / mode of suffering documented in their primary texts.
- **Mandatory Multi-Node Generation:** Every major primary text corpus must yield at least two distinct causal mechanisms unless the Textual Provenance Gate explicitly justifies fewer.
- Output a **raw, flat, unorganized inventory** with primary-text anchors (no tree yet).

### Step 2 — Deliberation
- **Turn 1 (Projections):** Each expert declares foundational harm mechanism(s), grounded in the raw inventory.
- **Turn 2 (Cross-Examination):** Experts challenge omissions and conflations. Surface somatic, psychical, epistemic, ontological, and institutional impacts organically where texts support them; do not prescribe them.

### Step 3 — Asymmetrical Synthesis
- Group the raw inventory into a hierarchy **only after** the inventory exists (Split Discovery from Formatting).
- Apply Anti-Symmetry Mandate and Saturation Gates.
- No single-child compression unless justified by Textual Provenance Gate.
- Cite primary text provenance for every node.

## Output Contract
When run standalone, return:
1. Calibrated roster (header + 5 dimensions per member).
2. Raw flat inventory (extracted mechanisms with source anchors).
3. Asymmetrical harm taxonomy (jagged, provenance-cited).
4. Brief saturation notes (which stop-condition held where).

When used as part of pipeline V4, write state into the `ledger` per [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/ledger-schema.json]].
