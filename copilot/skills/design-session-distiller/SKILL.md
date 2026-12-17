---
name: design-session-distiller
description: Distills a design session or source note into a sequenced Design Notes artifact (Part N) using the four-framing + Discussion format. Use when the user asks to distill, synthesize, or harvest a design session into design notes, or to create the next Part in a design-notes sequence. Previews applicability signals first and asks before writing.
metadata:
  version: "0.1-draft"
  status: draft
---

# Design Session Distiller

This skill produces a **design-notes distillation**: a consolidated record of realizations from a session or source note. It is distinct from `idea-harvester`. The harvester captures/routs discrete inbox stubs. This skill synthesizes a connected thread of design realizations into one durable Design Notes artifact.

## When to use

- The user asks to "distill" a session/source into design notes, or to create the next Part in an existing design-notes sequence.
- The user asks to "harvest" a session *into the Part 1/Part 2 design-notes format* (treat as distillation, not idea-harvester).
- Do not use for ordinary idea capture, braindumps, or independent topics; use `idea-harvester` for those.

## Step 0 — Applicability preview (required)

Before writing anything, read/scan the source and report an applicability preview. Do not produce the note until the user confirms.

Check these signals (realization density):

1. **Distinction/resolution units.** The source yields distinctions, structural resolutions, or realizations (not just tasks, facts, or independent ideas).
2. **Extends prior commitments.** Moves can be described as extending, correcting, splitting, or sharpening something already in view.
3. **Representational consequence.** A move changes what the model/method can represent, or prevents a harmful conflation.
4. **Examples do work.** Concrete examples expose the flaw or prove the distinction (not just illustration after the fact).
5. **Connected thread.** Items depend on each other; splitting into unrelated inbox stubs would lose the chain.
6. **Live reframing/correction.** The conversation shows correction, renaming, or tightened wording that matters.
7. **Pre-decision / open commitments.** Material is still realization/design-note level (may later yield decisions), not already logged as settled.

Report:
- Signal count / strength (strong / borderline / weak), with 1-2 sentences of evidence.
- Estimated number of entries (if borderline/weak, say so).
- Recommendation: **Distill** or **Do not distill** (suggest idea-harvester / plain design-idea note instead).
- Ask: "Continue with distillation?" Accept yes/adjust/cancel. Stop on cancel.

Rule of thumb: if you can only produce 2-3 entries without padding, or entries would be conclusions without representational consequences or concrete pressure-tests, it is borderline; prefer a normal note unless the user confirms.

## Step 1 — Resolve the target

- Identify the source (conversation transcript, session note, or source note). Cite it.
- Identify the design-notes sequence. Look for existing `Harm Ontology v0.03.01 Design Notes - Part N - ...` (or the current series) in the target folder.
- **Title pattern:** `Harm Ontology <design-level> Design Notes - Part <N> - <Subtitle>`.
  - Use the current design level from the existing sequence (e.g. `v0.03.01`) unless the user specifies another.
  - Use the next Part number unless the user specifies one.
  - Subtitle should name the realization thread (short, concrete).
- Place the note alongside the existing notes in the same design-notes sequence. If unclear, ask.

## Step 2 — Produce the note

### Frontmatter (required)

Use this shape (adjust values):

```yaml
---
fileClass: Idea
type: note
status: developing
bookmark: draft
canonical_id: ho-v3-design-notes-<slug>
tags: [ontology/harm, design-notes, <topic tags>]
aliases: [<short alias>, <full title>]
created: YYYY-MM-DD
updated: YYYY-MM-DD
---
```

### Provenance record (required)

Immediately after the H1 title, include a provenance/format statement in italics. It must state:
- what the note is a record of (realizations/insights/distinctions/structural resolutions) and the source/session;
- that each entry gives source/session wording quoted with cuts marked `…`;
- the four framings: what it **extended**, what it **accomplished**, what it **enabled the model to represent**, and what was **distinctive**;
- that a **Discussion** follows each entry;
- that nothing is logged in [[Decisions_Log]] yet (unless the user says otherwise);
- source link(s) and related Part links.

Use "Session wording" when quoting a chat/session transcript. Use "Source wording" when quoting a non-transcript source note/content extract. Be honest; do not present reconstructed paraphrase as a transcript quote.

### Entry format (replicate)

For each realization:

```markdown
## N. <Short realization title>

**Session wording (author|assistant|Copilot):** "<quoted wording, cuts marked …>"

- **Extended:** ...
- **Accomplished:** ...
- **Enabled the model to represent:** ...
- **Distinctive:** ...

**Discussion.** ...
```

Rules:
- **Required (verbatim dialog):** For every captured insight, idea, design decision, implementation decision, and implementation execution documented in the note, extract and record the original verbatim dialog from both the user and the assistant that carries it. Include both sides where relevant (user prompt/request/correction and assistant response/analysis/implementation). Mark cuts with `…`. Do not replace this dialog with paraphrase; paraphrase may appear only in Discussion/framing, not as the dialog record.
- Quotes are verbatim or near-verbatim where possible. Mark cuts with `…`. Do not invent quotes.
- If wording is reconstructed from chat replies rather than checked against a saved transcript, say so in the provenance statement.
- Keep all four framings. If one is genuinely thin, make it precise rather than padded; do not drop the frame.
- Discussion draws out examples, intent, and why the distinction matters (concrete, not generic). Prefer the source's own examples.
- **Preserve structure from the source.** When the source uses bulleted lists, numbered steps, tables, diagrams, or other visual/structural devices for clarity or grouping, preserve them in the note (in the relevant entry or in a clearly labeled section). Do not flatten structured source material into prose.

### Ending (required)

- Add `## Open items arising from these notes` with concrete unresolved items.
- Add a crosswalk/table/appendix only when the source contains one or when it materially clarifies the entries; preserve its structure.

## Step 3 — Quality checks

Before presenting/writing:
- Title follows the sequence pattern and includes the current design level.
- Frontmatter present (`fileClass: Idea`, `type: note`).
- Provenance statement present and honest about quote reconstruction.
- Every captured insight, idea, design decision, implementation decision, and implementation execution has original verbatim dialog extracted/recorded from both user and assistant (both sides where relevant).
- Every entry has the four framings + Discussion.
- Bullets/tables/structural devices from the source are preserved where they carried meaning.
- No Decisions_Log claim unless actually logged.
- Open items listed.

## Boundaries

- Do not file/bookmark-index the note; filing is a separate step.
- Do not turn this into idea-harvester stubs unless the user asks.
- Do not log decisions in [[Decisions_Log]].
- If the source is too thin (Step 0 borderline/weak) and the user still wants output, label the note as a small specimen/draft and keep entries few.