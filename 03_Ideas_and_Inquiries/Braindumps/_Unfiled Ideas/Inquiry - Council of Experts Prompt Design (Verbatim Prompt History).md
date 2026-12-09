---
fileClass: Inquiry
type: inquiry
status: developing
bookmark: draft
kind: method
kind_status: provisional
canonical_id:
territory: new
spawned_by: "[[council_of_experts_revised_design_chat]]"
tags:
  - method/prompting
  - method/council-design
aliases:
  - Council of Experts Revised Design — full transcript
  - Verbatim prompt history — Council of Experts prompt design
created: 2026-12-08 12:51 PM
---

# Inquiry - Council of Experts Prompt Design (Verbatim Prompt History)

> [!info] What this note is
> One design session, captured whole: a summary of the improvements it produced and the reason given for each, then the full dialogue — prompts and responses, in order, unedited. The transcript is imported from [[council_of_experts_revised_design_chat|Council-Of-Experts Revised Design Chat]]. Nothing in it is paraphrased; the only change is that turn headings sit one level deeper so they nest under this note.

## Topic / question

- Does a persona prompt steer what a model retrieves, or does the model supply the persona from general training and treat the prompt as decoration? And once a council of personas exists, can prompt language make it diverge run to run instead of replaying a script?

## Statement of intent

- Hold both sides of the session, so each improvement can be checked against the reasoning that produced it rather than only against its conclusion.
- The harvested method notes keep the conclusions: [[ME-001 Council Composition by Competing Priorities]], [[ME-002 Council Persona Profile - Five Dimensions]], [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]]. This note keeps the argument, including the options that were proposed and then rejected.

## Why this diverges

- The method notes state how to build a council. This records why the wording of the build changed eight times, which is the part a later reader cannot reconstruct from the final template.
- It preserves the author's own version of the schema at Turns 9 and 10. Everything after that is the assistant's cleaned version, so those two pastes are the only evidence of what the author actually wrote.
- It carries two rationales that are asserted rather than demonstrated (formatting as attention control; engineered run-to-run divergence). Keeping them inside the transcript makes their status visible.

## Improvements proposed, and the rationale given

> [!info] How to read this
> Each row is a change to the template or the debate protocol that appears in the transcript. The rationale column is the reason offered in the chat, not a finding this vault has tested. Row numbers are for reference only.

| # | Improvement | Change to the prompt | Rationale given |
|---|---|---|---|
| 1 | Define the header fields inside the prompt | Add a "Header Format & Definitions" block above the schema: historical figure for voice and text anchors, tradition for school and epistemology, archetype for the modern decision role | Single-word labels are polysemous and compress the instruction; the model spends reasoning inferring what a label means. Explicit definitions move it from guessing to constrained execution, stop the tradition being repeated as the archetype, and fix which dimension draws on which input |
| 2 | Keep Tradition a school, not a domain | Revert `[Tradition / Domain]` to `[Tradition]`, defined as *hairesis* / *secta* / *jia* with a documented lineage and a shared epistemology | A domain is a subject area; a tradition is a lineage with a canon and non-negotiable axioms. Widening it reopens the polysemy the definitions had just closed: "Ethics is a domain; Deontology, Virtue Ethics and Mohism are traditions" |
| 3 | Ask for the distinctive epistemology, not a summary | Require "the baseline claims about reality, causality, and how humans acquire valid knowledge that most uniquely distinguish this tradition from its immediate historical rivals", with original-language terms | General summaries default to caricature ("Stoics don't feel emotions"). Forcing contrast with rivals pulls specific mechanisms out — Stoic *katalepsis*, Legalist *fa* — instead of pop philosophy |
| 4 | Budget length per dimension | 75–140 words for dimension 1 (60–120 was proposed at Turn 8), 3–4 bullets for 2 and 4, one dense paragraph for 3 and 5 | "Be comprehensive" produces either fluff to fill the space or a treatise. A hard ceiling plus a dense micro-schema (terms and mechanics, no biography) lands between the caricature and the essay |
| 5 | Make the markup consistent and symmetric | Reuse one header string in the definitions and the schema; repeat `- **1.**` to `- **5.**`; indent sub-bullets by two spaces | Markdown acts as a structural attention anchor: a repeated pattern sets an autoregressive rhythm that reduces dropped sections, and unmatched delimiters split attention between two competing patterns |
| 6 | Split the workflow into stages | Stage 1 instantiate once, Stage 2 rules of engagement, Stage 3 N rounds, Stage 4 synthesis, with four fillable variables at the top | Separates generation from deliberation, so "3 rounds" can only mean debate; keeps the internal rules locked while topic, member count, tradition mix and round count vary |
| 7 | Force non-obvious openings and varied moves | Random opening speaker; ban the tradition's most predictable argument; one move from a five-item menu, never the previous speaker's move; latch onto a peripheral thread; one quoted point per turn; no early consensus | Each persona has a highest-probability opening, so identical runs converge. Low-probability entries branch the trajectory, peripheral targeting stops everyone funnelling onto the main thesis, and one point per turn keeps threads traceable |
| 8 | Steelman before strike | Restate the strongest version of the point being answered before rebutting or extending it | Without it the debate becomes parallel monologues and straw men, and later rounds build on isolated claims rather than on real collisions |
| 9 | Replace consensus with conditional convergence | Stage 4 reports the robust intersection, its validity conditions, the unresolved fault lines, and explicit minority dissents | "Reach consensus" makes the model smooth away exactly the differences the council was built to produce; preserving dissent keeps the trade-off visible |
| 10 | Trigger it with values, and separate instantiation from debate | "instantiate 6 ancient philosophers ..., then conduct 3 rounds of structured debate ..." rather than "go" or "... over 3 rounds" | "go" leaves the brackets unfilled and the model invents defaults; "over 3 rounds" placed next to "create a council" is ambiguous about what repeats |

> [!warning] Two rationales are claims, not findings
> - **Formatting measurably changes interpretation** (Turn 11). The answer is "yes, measurably", with no measurement offered. Since formatting is tokens, the direction is plausible; the size of the effect is untested here.
> - **The protocol produces run-to-run divergence** (Turns 12–13). The mechanism is argued soundly — path dependence, random entry, sampling — but both illustrative runs in the chat are invented, and nothing was run twice. The protocol is designed for divergence; it is not shown to cause it.
> - The same turn keeps a necessary caveat: every voice comes from one model's weights, so the result is structured friction inside one latent space, not independent minds with separate stakes.

**Rejected along the way**

- `[Tradition / Domain]` — reopens polysemy; a domain is not a lineage (Turn 7).
- Forced consensus — flattens the tension the council exists to create (Turn 15).
- Fixed roster order every round — replaced by friction-based floor passing (Turns 13, 15).
- Running the recipe on "go" with the brackets unfilled (Turn 16).

## Anticipated direction

- Evidence for [[ME-002 Council Persona Profile - Five Dimensions]]: its dimension wording is quoted at Turn 1, and Turns 7–10 rewrite it. The `Historical Figure — Archetype (Tradition)` split and the two-part definition of Tradition may deserve their own note.
- Evidence for [[ME-001 Council Composition by Competing Priorities]]: the closing sentence about genuinely competing priorities is in the seed prompt and survives every revision.
- The anti-centroid and entry-move protocol is the one piece with a checkable claim: same council, same question, two runs, count how many arguments overlap. Until that is run it stays a proposal.
- Two open questions are not yet notes: do the word budgets (75–140, then 60–120) hold on a second model, and is tradition retrieval better served by the definitions block or by a longer tradition name in the header?

## Conceptual territory

- Persona and role prompting; semantic retrieval and polysemy; length budgets as attention control; multi-persona simulation; sampling and path dependence; history of philosophy as a vocabulary source; harm taxonomy as the test problem.

## Lineage

- Earlier runs of the same recipe: [[Council of Experts Setup]], [[council-of-experts first comprehensive run]], [[Classical Philosopher Conversation]], [[classical-harm-council-part1]]. This chat is the revision pass over that recipe's wording.
- The template under discussion is the one harvested as [[ME-002 Council Persona Profile - Five Dimensions]]; the composition rule is [[ME-001 Council Composition by Competing Priorities]].
- The five-stage split that later formalized instantiation, debate and synthesis is [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]].

## Summary

The session starts with the author asking how the assistant can tell the pasted "Council of Experts" text is a template, and getting the admission that it is inference from bracketed placeholders, meta-instructional framing and repeated scaffolding — no parser, no rule. From there the author works on the header: each member becomes a historical figure, a functional archetype, and an academic tradition, with tradition doing the retrieval and archetype doing the modern decision role. The author's own objection drives the rest — single words are weak retrieval keys — so the template gains an explicit definitions block, a two-part definition of tradition (textual lineage plus shared epistemology and metaphysics), a word budget per dimension, and a contrastive cue asking what distinguishes the tradition from its immediate rivals, specifically to block caricature.

The second half turns from retrieval to interaction. The author asks whether a council that reads each other's turns is theatre or something emergent, then presses for more run-to-run divergence: a menu of analytical moves, a ban on the most predictable opening, attention to peripheral rather than central claims. The assistant adds steelman-before-strike and friction-based floor passing, and argues against forced consensus. The chat closes with the protocol run on six classical figures over three rounds, producing six harm domains, two cross-cut axes, four conditional recommendations and three dissents.

## Original wording — Verbatim transcript

*Attribution: every prompt is the author's own text; every response is Gemini's, model and version not recorded. Source: [[council_of_experts_revised_design_chat|Council-Of-Experts Revised Design Chat]], an exported Gemini chat carrying times of day but no year ([inferred] 2026). The import below is unchanged text; the only edit is one extra `#` on each turn heading so the turns nest under this section. Code blocks are untouched, and gaps in the source, such as "(truncated in source)" at Turn 9, are left as they stand.*

<!-- TRANSCRIPT-IMPORT -->

## Notes

- **The export carries no year and no message dates beyond the hour.** Timestamps read "December 5 at 2:53 PM"; [inferred] 2026 from this vault's calendar. A later harvest of the same file should check this note first, because the dialogue is now duplicated here on purpose.
- **The two long pastes are single lines.** Turns 9 and 10 each hold a ```markdown fenced block whose content is one unbroken line — the template as it was flattened on paste. Both are reproduced exactly as stored; any wrapping is the editor's.
- **One gap in the source is on the assistant's side.** The Turn 9 reply's Aristotle voice paragraph ends "*(truncated in source)*". Nothing is missing from the prompts; a full rebuild of the session would have to recover that paragraph from the original app.
- **The assistant's cleaned template is not the author's text.** The Turn 11 reply restates a standardized version, and [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]] holds a later five-skill one. Neither is what Turns 9 and 10 contain.
- **Turn 6 is a bare "yes"** and is kept because it accepts the definitions block, which is the template the rest of the chat revises.
- **The test problem was a harm taxonomy.** The council was pointed at "a hierarchically classified taxonomy of types of harm" (Turn 16). Turn 20's reply returns six domains, four conditional recommendations and three dissents. That catalog is not the eight-domain taxonomy in [[HO-012 Classical Philosophy Harm Taxonomy]]: both come from classical-philosophy councils, but different runs and different cuts.

## Related

- [[ME-001 Council Composition by Competing Priorities]] — the composition rule the seed prompt's last sentence carries.
- [[ME-002 Council Persona Profile - Five Dimensions]] — the profile grammar these prompts revise.
- [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]] — the later five-stage formalization.
- [[HO-012 Classical Philosophy Harm Taxonomy]] — the other classical-council taxonomy in the vault; a different cut of the same problem, not this chat's output.
- [[council_of_experts_revised_design_chat|Council-Of-Experts Revised Design Chat]] — the source transcript, both sides.
