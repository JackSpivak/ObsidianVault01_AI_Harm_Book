---
fileClass: Idea
type: idea
status: seed
bookmark: ME-001
kind: method
kind_status: confirmed
confirmation_source: CT-2026-12-03-1
confirmation_row: Council Composition by Competing Priorities
canonical_id: me-001-council-composition-by-competing-priorities
territory: new
tags:
  - method/persona-design
  - method/council-design
aliases:
  - Competing Priorities Trigger
  - Council composition
  - Council Composition by Competing Priorities
created: 2026-12-03
---

# ME-001 Council Composition by Competing Priorities
## Why this is distinct

- It is about selecting the set, not describing a member: three named mechanisms that decide which experts appear, plus an override for when the default is wrong.
- It concedes that an unconstrained prompt does not design anything. Composition is an artefact of training-data frequency unless a deliberate opposition rule or selection rule is added.
- It treats disagreement as a design output rather than a by-product: the panel is assembled as opposing pairs, not as a set of complementary experts.

## Anticipated direction

- Separate "coverage" from "tension" as two different composition goals. Coverage asks whether every relevant school or function is represented; tension asks whether any two members must argue. A council can satisfy one and fail the other.
- Use the selection-rule slot as the place where a council's blind spots are corrected, instead of hoping the model volunteers an outsider.

## Conceptual territory

Panel and council composition; archetype selection; the effect of framing on which perspectives a model retrieves.

## Summary

- Mechanism 1, **topic-to-archetype mapping**: the model scans training data for the classic functions of the domain and creates one expert per pillar. For a SaaS launch it finds four pillars - Finance, Product, Growth/Marketing, Engineering - and populates them by default.
- Mechanism 2, the **competing priorities trigger**: one closing sentence forces opposing forces instead of harmonious ones, and the model pairs archetypes known to argue in real life (speed vs quality, profit vs user delight, short-term execution vs long-term risk).
- Mechanism 3, the **"organizational psychologist" framing**: it primes group dynamics and cognitive diversity rather than a list of job titles.
- The override: a Selection Rule placed just before the dimensions produces contrarian composition (one expert from an unrelated field; one skeptical customer instead of an advisor; a dedicated pre-mortem skeptic).
- Stated limit: leave the prompt open and the model will always pick the most statistically common archetypes for the topic.

## Original wording

> When you insert a topic (like "launching a SaaS product" or "buying a rental property"), the AI scans its training data for the classic business functions, disciplines, or stakeholders always involved in that domain. For a SaaS launch, its training data overwhelmingly associates success with four core pillars: Finance, Product, Growth/Marketing, and Engineering. So it defaults to creating an expert for each pillar.

> That single sentence forces the AI to select opposing forces rather than harmonious ones. Instead of picking four friendly advisors, it deliberately pairs archetypes known to argue in real life:
>
> - Speed vs. Quality (e.g., Growth Hacker vs. Senior Systems Architect)
> - Profit vs. User Delight (e.g., Bootstrapped CFO vs. Visionary Designer)
> - Short-term Execution vs. Long-term Risk (e.g., Sales Lead vs. Legal/Compliance Counsel)

> By telling the AI at the very start to "Act as an organizational psychologist", you prime it to think about group dynamics and cognitive diversity rather than just listing job titles.

> If you leave the prompt open, the AI will always pick the most statistically common archetypes for your topic. If you want more unusual, creative, or contrarian perspectives, you can add a Selection Rule right before the dimensions:
>
> - For contrarian thinking: "At least one expert must come from an unrelated field (e.g., evolutionary biology, military strategy, or behavioral economics) to offer outside-the-box analogies."
> - For customer-centricity: "One persona must not be an advisor at all, but rather a skeptical, cynical version of my target customer."
> - For risk management: "Include a dedicated 'Pre-Mortem Skeptic' whose sole job is to figure out how this plan fails catastrophically."

The trigger sentence itself:

> Ensure the experts represent genuinely competing priorities so their advice creates productive tension rather than consensus.

- **Attribution:** Gemini: model and version not recorded (the transcript's final turn refers to the Gemini desktop app).
- **Source:** Classical Philosophy Harm Taxonomy Council, exported transcript with no timestamps, turns 2–4 — [[Design Experiment - Classical Philosophy Harm Taxonomy Council - Verbatim Transcript]]
- **External references:** none in the source.

## Real-world examples

> [!todo] needs author review

## Why it matters to the book

> [!todo] needs author review

## Open questions

- Do the three opposition pairs transfer outside business? The transcript's own Classical council later claims "East-West symmetry without flattening" as its justification - symmetry of traditions, not opposition of priorities. That is coverage dressed as tension, and the source never distinguishes them.
- If composition follows training-data frequency, then a council built on a low-frequency topic silently loses the archetype that would matter most. Is there a check for this, or only the manual selection rule?
- The `[INSERT NUMBER, e.g., 4]` slot is a count, not a criterion. What decides whether a topic needs four members or six - and does adding members reliably add tension, or just add coverage?

## Related

- [[ME-002 Council Persona Profile - Five Dimensions]] - the companion idea: how each selected member is then described.
- [[HO-012 Classical Philosophy Harm Taxonomy]] - the council whose composition this rule produced.

## Confirmation

- **Kind:** method
- **kind_status:** confirmed
- **Source:** classify table [[CT-2026-12-03-1]], row 9 (tick variant)
- **Author's words:** "ticked rows confirmed"
- **Date confirmed:** 2026-12-03

> One row of a reviewed classify table, not an individual review. The author ticked this row in the artifact; the tick is the per-row evidence, and the words above are the table's attestation.
