---
fileClass: Idea
type: idea
status: seed
bookmark: ME-002
kind: method
kind_status: confirmed
confirmation_source: CT-2026-12-03-1
confirmation_row: Council Persona Profile - Five Dimensions
canonical_id: me-002-council-persona-profile-five-dimensions
territory: new
tags:
  - method/persona-design
  - method/prompting
aliases:
  - Five-Dimension Persona Prompt
  - Council persona profile
  - Council Persona Profile - Five Dimensions
created: 2026-12-03
---

# ME-002 Council Persona Profile - Five Dimensions
## Why this is distinct

- It is a grammar for describing one council member, not a list of members. The five dimensions are written as questions that behave like instructions, so a profile can be replayed as a debating voice rather than admired as a character sketch.
- The two added dimensions are the load-bearing ones: **Mental Models** gives the member tools to argue with, and **Blind Spots & Council Friction** gives it a reason to disagree. The original three (perspective, style, rules) describe a person; these two make the person usable in an adversarial setting.
- It separates three things that persona prompts usually blend: what the member values (1), how it diagnoses (2), how it sounds (3), what it refuses (4), and where it fails (5).

## Anticipated direction

- Adopt as the standard profile body wherever the vault builds perspective councils (the Classical Council, a writers' council, an assessment panel), so that member profiles are comparable across councils and can be swapped.
- Dimension 5 may need to leave the individual profile. Friction is a property of a pair, not of a member, so a "clash matrix" held once per council may be more honest than repeating each member's preferred opponent inside its own profile.

## Conceptual territory

Council and panel design; persona prompting; the tension between specifying an agent and over-specifying it.

## Summary

- The source starts from an existing three-dimension persona prompt (perspective, style, rules). Asked whether to add dimensions or add detail, it answers: both, and adds two dimensions - Mental Models, and Blind Spots & Friction.
- The reason given is failure mode, not completeness: asking a model to write more about perspective or style produces fluff, while the two new dimensions give the expert analytical tools and force it to clash instead of politely agreeing.
- Each dimension carries pointed sub-questions. These act as a spotlight: the model already holds the expert knowledge, and the specific question forces retrieval of concrete frameworks, metrics and speech patterns instead of a safe summary.
- A consequence the source draws explicitly: detail appearing in a generated example is not evidence that the prompt contained it. Detail only belongs in the prompt when you want to steer toward a particular flavour of expert.

## Original wording

> I would both add more detail to your existing dimensions and introduce two new ones: Mental Models and Blind Spots & Friction.

> Simply telling an AI to "write more" about a persona's Perspective or Style usually results in fluff. Adding Mental Models gives the expert actual analytical tools to use during a debate, while Blind Spots & Friction forces them to clash with other council members instead of politely agreeing.

> Design a council of [INSERT NUMBER, e.g., 4] distinct experts. Do NOT summarize them in short blurbs. For each expert, generate a deep, comprehensive profile in Markdown format using the exact five dimensions below. Write at least 3–4 substantive bullet points or a dense paragraph per dimension.

The five dimensions, as worded in the prompt:

> **1. Core Perspective & Worldview:** What is their primary objective, philosophical stance, and definition of success? What do they value above all else when evaluating an idea?
>
> **2. Mental Models & Frameworks:** What specific methodologies, diagnostic questions, heuristics, or industry metrics do they automatically apply to problems?
>
> **3. Communication Style & Voice:** How do they structure their arguments? Describe their tone, vocabulary, pacing, and include a 1-sentence example of how they would push back on a bad idea.
>
> **4. Rules of Engagement (Constraints):** What are their non-negotiable standards? What must they always check for, and what kinds of solutions are they strictly forbidden from recommending?
>
> **5. Blind Spots & Council Friction:** What do they habitually undervalue or overlook? Which other archetype on this council do they naturally clash with, and why?

> Actionable rules: Instead of passive traits ("cares about money"), the Rules of Engagement give the AI strict behavioral instructions when roleplaying the council later.

> Built-in debate: By explicitly defining Council Friction, you prime the AI to simulate real pushback when you feed your council a problem.

> Because the AI already "knows" everything about how a CFO or bootstrapped operator thinks, asking those pointed questions acts like a spotlight—forcing the model to dig past its surface-level summary and retrieve concrete frameworks, metrics, and speech patterns.

- **Attribution:** Gemini: model and version not recorded (the transcript's final turn refers to the Gemini desktop app).
- **Source:** Classical Philosophy Harm Taxonomy Council, exported transcript with no timestamps, turns 2–3 — [[Design Experiment - Classical Philosophy Harm Taxonomy Council - Verbatim Transcript]]
- **External references:** none in the source.

## Real-world examples

> [!todo] needs author review

## Why it matters to the book

> [!todo] needs author review

## Open questions

- Does dimension 5 belong to the member or to the pair? A profile that names "which other archetype it clashes with" bakes a bilateral relation into a unilateral document, and breaks when the council's membership changes.
- Is the "spotlight" claim testable? The source asserts that pointed sub-questions retrieve concrete frameworks. Nothing in the transcript checks whether two profiles generated from the same dimensions actually disagree when asked the same question.
- How much steering is too much? Dimension 1 is explicitly open ("leave it open ... the AI will invent the best archetypes"), but dimensions 2–4 push hard toward specificity. The trade-off point is not stated.

## Related

- [[ME-001 Council Composition by Competing Priorities]] - the companion idea: how the members are chosen, given this profile grammar.
- [[HO-012 Classical Philosophy Harm Taxonomy]] - the council this prompt was pointed at.
- [[ME-004 Embodied Experience Councils for Uncanny Detection]] - an existing council in the vault that could be re-profiled with these five dimensions.

## Confirmation

- **Kind:** method
- **kind_status:** confirmed
- **Source:** classify table [[CT-2026-12-03-1]], row 10 (tick variant)
- **Author's words:** "ticked rows confirmed"
- **Date confirmed:** 2026-12-03

> One row of a reviewed classify table, not an individual review. The author ticked this row in the artifact; the tick is the per-row evidence, and the words above are the table's attestation.
