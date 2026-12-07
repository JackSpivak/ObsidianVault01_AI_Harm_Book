---
fileClass: Method
type: method
status: draft
method_version: "1.0"
supersedes:
bookmark: ME-010
canonical_id: me-010-structured-inquiry-and-epistemic-unfolding
tags:
  - method/structured-inquiry
  - method/epistemics
aliases:
  - Structured Inquiry and Epistemic Unfolding
  - Sequential Epistemic Unfolder
  - Ontological Archaeology
created: 2026-12-06
---

# ME-010 Structured Inquiry and Epistemic Unfolding

> A method note, kept in `00_Methods/` outside every release. The procedure it documents is already implemented as the `structured-inquiry-epistemic-unfolder` skill; this note states it so it can be cited, checked and revised like any other method. A run belongs in a session or result note that pins `method: [[ME-010 Structured Inquiry and Epistemic Unfolding]]` and `method_version: "1.0"`.

## Purpose

- Investigate a complex conceptual territory — a philosophical framework, an architectural design space, a gap in the harm ontology — one section at a time, so that assumptions, scope and grounding are visible before any conclusion is drawn.
- Supports the decision of what the inquiry has actually established, as distinct from what the model supplied from its own training or invented between turns.
- Prevents three failures that otherwise go unnoticed: premature closure, silent assumption-carrying from earlier conversation, and ungrounded speculation presented as ontology.

## Use when

- The question is conceptual and large enough that one answer cannot hold it: harm beyond human experience, how care and duty relate, how a schema should carve a contested domain.
- A design decision must be traceable: every claim needs a stated grounding mode (ontology, vault, or model priors) and a stated input set.
- A previous inquiry drifted, and the first task is to establish what was assumed rather than agreed.

## Don't use when

- The question is small, or already settled in canon; check `Canon_and_Continuity.md` and the `Decisions_Log.md` first.
- The task is drafting prose, editing manuscript, or harvesting notes. Those have their own procedures.
- A fixed deliverable (a table, a list of options, a decision) is wanted in one pass. This method deliberately will not deliver that in one turn.

## Inputs

| Input | Required | Notes |
|---|---|---|
| **A. Core guiding question** | Yes | One question, stated as a question. If the asker gives several, pick one and say which was set aside. |
| **B. Epistemic grounding mode** | Yes | `Ontology-Only` (schema, axioms only), `Obsidian Vault-Grounded` (design notes, councils, ideas), or `LLM Parametric Baseline` (model priors only, vault cut off). |
| **C. Guiding perspective** | No | Discipline, tradition or analytical lens. Default: stated as assumed in the frontmatter block. |
| **D. Conceptual scope** | No | Thematic boundary. Default: inferred from A, flagged as assumed. |
| **E. Rigor and depth** | No | Granularity and formalization. Default: moderate. |
| **F. Temporal horizon** | No | Historical framing. Default: not constrained. |
| **G. Deliverable goal** | No | Where the output lands. Default: a session note in `00_Admin_and_Decisions/Admin/Sessions/`. |

## Procedure

1. **Confirm inputs A and B before writing anything.** If either is unstated or ambiguous, stop and ask. Do not carry inputs over from a previous inquiry or a previous session; each run states its own.
2. **Populate every optional input, tagged.** Each of C–G appears in the run's frontmatter block as `[Explicitly Provided by User]` or `[Assumed by Skill]`.
3. **Open with the frontmatter block, not with prose.** Every delivered section starts with `Inputs & Provenance Frontmatter`: the inputs, their tags, and the grounding mode. No preamble, no heading before it.
4. **Deliver exactly one section per turn**, numbered hierarchically with two digits per segment: `1.00`, `2.00` for macro-sections, `3.01`, `3.10` for sub-levels, `3.01.02` below that.
5. **Treat any proposed outline as a roadmap, not a boundary.** Reaching the end of a proposed list never triggers a silent jump to the next macro-section. Continue the numbering (`7.04`) or ask which the asker wants.
6. **Close each turn with the metacognitive block and the six options.** Saturation, marginal returns, convergence, utility, then a recommendation; then offer Expand, Drill Deeper, Continue Sequentially, Step Up / Return to Level, Integrate & Branch, Halt & Synthesize.
7. **Integrate side material only on instruction, and only after asking where it goes.** New material harvested from a tangent is placed at a position the asker names — never assumed.
8. **Synthesize only on `Halt & Synthesize`,** or when saturation is reported as high and the asker agrees.

## Outputs

- A run record — normally a session note under `00_Admin_and_Decisions/Admin/Sessions/` — holding each delivered section with its frontmatter block, in order, plus the metacognitive assessments.
- Where the inquiry produces a durable artifact (a design note, a gap assessment, a chapter argument), that artifact is a separate note citing the run and the grounding mode, as in [[design-note-harm-ontology-v0.03.01-structured-inquiry-synthesis]].

## Pass criteria

- Every section delivered carried a frontmatter block naming inputs and grounding mode; the first tokens of each turn were that block.
- One section, not a batch, per turn — checkable by counting sections against turns.
- Every optional input is tagged as provided or assumed. No input is silently inherited from an earlier run.
- The recorded numbering is continuous: no skipped numbers, no renumbering of delivered sections later.
- Under `Ontology-Only`, no claim in the run rests on a discursive vault note or a model prior; under `LLM Parametric Baseline`, none rests on the vault.

## Failure modes

- **Bulk dump** — the whole outline arrives in one turn → the asker cannot steer, and the grounding of later sections goes unexamined. Remedy: stop, restate the current level, continue one section at a time.
- **Silent input inheritance** — a run reuses the previous run's question, perspective or grounding mode because it was "obviously the same" → the provenance block certifies something the asker never chose. Remedy: re-prompt for A and B at the start of every run.
- **Grounding leak** — a vault-grounded claim appears inside an Ontology-Only run, or a model prior is dressed as schema → the most damaging failure, because the output looks more authoritative than its evidence. Remedy: re-check each citation against the frozen ontology archive before delivery.
- **Prose preamble** — an introduction before the frontmatter block → the block stops being the first thing the reader sees, and reasonable reviewers stop trusting it. Remedy: reissue the turn, block first.
- **Closure by exhaustion** — the inquiry stops because the list ran out, not because the territory was mapped. Remedy: report saturation honestly and offer continuation.

## Provenance

- **Derived from:** the vault skill `structured-inquiry-epistemic-unfolder`, metadata `version: "1.0"`, migrated to `copilot/skills` on 2026-12-03 — [[copilot/skills/structured-inquiry-epistemic-unfolder/SKILL.md|structured-inquiry-epistemic-unfolder SKILL]]; human-readable view at [[View Skill - Structured Inquiry]].
- **Attribution:** the skill's own frontmatter records no author, so its authorship is not asserted here. This method note was drafted by Claude: Big Pickle (opencode), 2026-12-06, from that skill's text; the skill itself is the source of the procedure.

### Original wording

> "This skill systematically investigates a complex conceptual territory or philosophical domain by generating a comprehensive, sequentially expanding top-level outline (one section at a time). It avoids hidden assumptions by requiring explicit user inputs and appending a strictly separated frontmatter block (exposing all inputs and their provenance tags) alongside a metacognitive assessment block dedicated solely to the four closure criteria."

> "Deliver **strictly one conceptual section per turn**, using two-digit decimal hierarchical numbering."

> "**Strict Anti-Drift Rule:** The model must **never** automatically invoke skill formatting, frontmatter blocks, or macro-section numbering simply because a user mentions "ontology," "structural decision," "commitment," or "synthesis" in normal conversation."

- **Attribution:** Claude — the skill file as it stands in the vault; the frontmatter names no model or version.
- **Source:** [[copilot/skills/structured-inquiry-epistemic-unfolder/SKILL.md]] (skill file, migrated 2026-12-03).
- **External references:** none asserted. The four closure criteria (saturation, marginal returns, convergence, utility) are the skill's own framing, not a cited published standard.

## Related

- [[_Method Bookmark Index]] — the method index this note is proposed for, as `ME-010` (entry not yet added).
- [[ME-000 Method Root]] — what a method is, and why it is kept apart from its findings.
- [[ME-003 Diagnostic Model of Harm Assessment]] — the other method that decides what a case shows; this one decides what an inquiry shows.
- [[ME-005 Ignorance, Blind Spots and the Naive Perspective]] — the blind-spot register this method's input tagging is meant to feed.
- [[design-note-harm-ontology-v0.03.01-structured-inquiry-synthesis]] — a finished artifact produced by this procedure.
