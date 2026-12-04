---
fileClass: DesignIdea
type: design-idea
status: decided
# seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded
decision_ref: "[[Decisions_Log]] 2026-12-03 — Kind confirmation has two routes: a per-note instruction, or a named classify table"
bookmark: draft
canonical_id: design-table-scoped-kind-confirmation
territory: new
tags: [admin, filing, harvester, confirmation]
aliases:
  - Table-scoped kind confirmation
  - Batch kind confirmation
created: 2026-12-03
---

# Design Idea - Confirming a Reviewed Classify Table

*Draft for review. No skill, fileClass, template or log change is made until the author decides.*

## Why this is distinct
- The existing rule confirms `kind` one note at a time, by an instruction that names the note and restates the kind. This design asks whether a reviewed classify table can be confirmed as a *table*, so one author act confirms many rows without inventing per-row review that never happened.
- It is not a relaxation of "the model never confirms." It adds a second *route* to the author's act, and makes that route machine-checkable where the current per-note quote is not.

## Anticipated direction
- A classify pass ends by materialising its table as a durable artifact with an ID and a hash. Confirmation is an instruction that names that ID. Each confirmed note records the table as its confirmation source, not a fabricated per-note sentence.

## Conceptual territory
- Revisited territory: extends [[Proposal - Kind Marker for Harvester and Filer]] (which created `kind` and `kind_status` and made the author the confirmer). New ground: binding a batch approval to a specific, hashed artifact so the approval's scope is checkable after the fact.

## The choice

Does confirming a reviewed classify table count as confirming its rows, and if so what must be recorded so the record stays true?

The constraint that decides it: a confirmation record must be traceable to something the author actually did, and its **scope must be checkable later**. A quote is only honest if what it covered is fixed at the moment it was given. A table approval covers whatever rows the reader believes were on the table, so unless the table is frozen and identified, the quote silently grows to cover rows added after it.

## Options considered

### 1. Status quo — per-note confirmation only
The author types one instruction per note. 44 provisional notes cost 44 decisions.

- **For:** nothing is ever inferred; each record names its own note.
- **Against:** the cost scales with backlog, and the inbox is already growing faster than it drains. In practice this produces a backlog that is never confirmed, which is a worse failure than a checked batch: unconfirmed notes cannot be filed at all, so the work stalls silently.

### 2. Table-scoped confirmation with a hashed artifact (recommended)
A classify pass writes its table to `00_Admin_and_Decisions/Classify_Tables/CT-<date>-<n>.md`, carrying:

- `table_id: CT-2026-12-03-1`
- `rows: 44`, `excluded: 3 (already confirmed)`
- `hash: sha256:<12 hex>` computed over the sorted canonical row lines `filename|kind`
- the full table, including each row's supporting phrase
- `status: proposed → confirmed → superseded`

The author confirms by naming the table: *"confirm CT-2026-12-03-1"*. Then, per row:

```yaml
kind_status: confirmed
confirmation_source: CT-2026-12-03-1
```

and the note's Confirmation section records:

- **Kind:** <kind>
- **kind_status:** confirmed
- **Author's words:** "<the exact words that named the table>" — the same quote in every row, because it was one act
- **Attributed to:** classify table CT-2026-12-03-1, row <n> of 44 — explicitly *not* an individual review
- **Date confirmed:** <date>

**Refusals that stay:** "yes", "looks good" or "confirm all" with no table ID are refused. A table that has not been shown is refused. A table whose recomputed hash no longer matches the notes is refused, and reissued with a new ID. A plan approved *before* the table exists still writes `provisional` only.

**Withdrawal:** "revert <note> to provisional" clears `kind_status` and `confirmation_source`, with a dated entry appended to the note and to the artifact's log. Append-only.

- **For:** one act, N records; the scope is fixed by the hash, so the quote cannot be read as covering anything added later; and the record becomes verifiable rather than merely plausible.
- **Against:** the model decides what is on the table. Mitigated by requiring the table to list every in-scope note and report the exclusion count.

### 3. Table approval counts, no artifact
Approving the classify table confirms all rows, quoting the approval.

- **Rejected:** without a frozen artifact the quote no longer says what it covered. A later re-run's "yes" could be read as covering new rows. Undocumented scope is exactly the failure the per-note rule exists to prevent.

### 4. Author ticks rows in the artifact
The artifact holds one checkbox per row; the author ticks and the model only reads. One act per row, but a click rather than a typed sentence.

- **For:** the author's act *is* the record, row by row; nothing is inferred.
- **Against:** still N acts, so it does not fix the backlog; and a tick provides no words, which the current quote rule requires.
- **Composes with 2:** ticks become the per-row evidence, one attestation sentence supplies the quote, and the hash binds the ticks. Worth keeping as the high-assurance variant for a contentious batch.

### 5. Model confirms its own high-confidence rows
- **Rejected outright.** The model confirming its own proposal is the single thing the current rule forbids, and the reason it forbids it. Not available in any variant.

## Summary
- Recommended: option 2, with option 4 available as a variant for a batch that needs row-level evidence.
- The invariant is preserved: every `confirmed` value traces to an author act that is recorded verbatim. What changes is that the act's *scope* becomes a hashed artifact instead of a sentence, which makes it checkable.
- The honest cost: the model chooses the table's contents. That risk is handled by mandatory full scope and reported exclusions, not by per-note typing.

## Original wording
> "can you do the kind confirmation?"
> "i would like a design feature to confirm a reviewed classifiy table"
- **Attribution:** Author
- **Source:** Obsidian Copilot chat, 2026-12-03 (braindump session) — [[agent__braindump@20261203_160707]]
- **External references:** none. The prior design this extends is [[Proposal - Kind Marker for Harvester and Filer]].

## Real-world examples
- Clinical audit and sign-off: a reviewer signs a manifest, and the audit replays the manifest against the records rather than trusting that each record was read.
- Code review approvals bound to a commit SHA: the approval covers that exact diff, not the branch as it later stands.
- Batch payment approvals: the approver authorises a batch total and item count; the system verifies the batch has not changed since.

## Why it matters to the book
- Nothing directly. It is corpus governance: it keeps the idea pipeline from stalling, which indirectly keeps the book's raw material flowing.

## Open questions
- Should the table ID carry the row count (`CT-2026-12-03-44r-1`) so a scope change is visible without recomputing the hash? The hash already covers it; the ID would make it obvious to a reader.
- Do artifacts live in `00_Admin_and_Decisions/Classify_Tables/` (proposed: a permanent governance record) or beside the inbox they describe (transient, but self-locating)?
- Are artifacts permanent? Proposed yes, never deleted, `superseded` when reissued.
- Does a table attestation cover mixed kinds in one act (ontology, book, method, core-compass together)? Proposed yes: scope is rows, not kind. Confirming a method row that cannot yet be filed is still useful.
- The validator referenced in `idea-harvester` ("a `confirmed` note with no such record is a defect, and the validator reports it") was said here to not exist. **Correction:** it does, at `.claude/hooks/unfiled-check.ps1`. The earlier search covered `copilot/skills` and `00_Methods` only. It checked section presence and allowed kinds, but not the quote, the source or any hash, so it needed extending rather than writing.
- Does confirming 44 of 44 rows in one act change how the author reviews? A table that is cheap to approve invites less reading. The supporting-phrase column is the only defence, and it should be required per row.

## Implementation
<!-- build state and what is pending; leave empty until decided -->
- **Done 2026-12-03** (option 2 + tick variant):
  - `FileClasses/Idea.md`: `confirmation_source` field added; both routes and the refusal list stated.
  - `Templates/Idea.md`: Confirmation section carries a **Source** line.
  - `copilot/skills/idea-harvester/SKILL.md` (v0.4-draft): classify writes the artifact and shows its ID; Confirm mode is restructured into Route 1, Route 2, artifact format, refusals, tick variant, withdrawal.
  - `.claude/hooks/unfiled-check.ps1`: resolves `confirmation_source`, recomputes the roster hash, checks row presence and kind drift, requires a non-empty quote.
  - `Decisions_Log.md`: row logged; this note set to `decided` and frozen.
  - First artifact issued: [[CT-2026-12-03-1]] (44 rows, `proposed`).
- **Pending:** the 3 pre-existing confirmed notes need a real Confirmation record or a revert to `provisional`.

### 2026-12-03 — Route 2 exercised (tick variant)
- [[CT-2026-12-03-1]] confirmed: author ticked all 44 rows, then said "ticked rows confirmed". Hash re-verified as `f0479b1a9012` before any write. 44 notes set to `confirmed` with `confirmation_source: CT-2026-12-03-1`; validator then reported only the 3 old defects, so every new record resolves.
- **Deviation to decide:** the trigger rule says Route 2 requires the table ID to be named. Here the author named the tick evidence instead. I accepted it because 44 author-written ticks are stronger per-row evidence than an ID, and they resolve to exactly one `proposed` artifact. The words are recorded as typed. Two options: amend the trigger so tick evidence is an explicit accepted trigger, or keep the ID requirement and treat this as a one-off. Not yet decided; nothing in `SKILL.md` was changed.
- **Gap found at filing — the roster key is a filename.** All 44 notes were filed and renamed in the same pass, so every confirmation briefly read as "row absent from roster": the roster keys on the name at confirmation time, and filing changes that name. Fixed without touching the frozen artifact by adding a `confirmation_row` frontmatter field that holds the original roster key, copied before the rename. The validator resolves a table confirmation through `confirmation_row` first, then the basename, then any alias, so records made before the field still resolve. Written into `FileClasses/Idea.md`, both skills and the artifact's Notes. General lesson: a roster is an identity key, so anything that renames a note has to preserve the key it was confirmed under.

## Development notes
### 2026-12-03 — drafted
- Written after the classify pass of 2026-12-03 (44 provisional notes, 3 already confirmed) showed the per-note rule costs 44 author decisions for one reviewed table.
- The auditability argument is the load-bearing one: per-note confirmation quotes are free prose that nothing checks; a hash-bound attestation is rejected automatically when the notes drift.

### 2026-12-03 — decided and implemented
- Author chose option 2 plus the tick-box variant: "option 2 plus the tick-box variant for contentious batches".
- Implementation as listed above. Two implementation details differed from the draft and are recorded here rather than silently changed:
  1. The hash is taken over the roster **as written**, not over a re-sorted copy. A culture-sensitive and an ordinal sort disagreed on this vault's filenames, so sorting was removed rather than specified. The roster is kept alphabetical by convention instead.
  2. The artifact lives in `00_Admin_and_Decisions/Classify_Tables/`, not beside the inbox: it is a permanent governance record, and the inbox is transient by design.
- Route 2 has not been exercised yet; the first real test is confirming [[CT-2026-12-03-1]].

## Follow-on notes
- The validator gap is closed as a route check, but it cannot judge whether the author truly read a row. No mechanism can; the tick variant is the closest available evidence.
- The three pre-existing confirmed notes (Actor Typology; Advantages of a Harm Ontology vs Strict LLM Training; Architecture Elements of Capability) carry "this is confirmed kind status" in place of a quote. They are reported by the extended validator, never repaired by the model.
- Incidental findings from the same pass, not part of this design: two notes still carry the retired `status: stub`; three cite a moved braindump path.

## Related
- [[Proposal - Kind Marker for Harvester and Filer]]
- [[copilot/skills/idea-harvester/SKILL.md|idea-harvester skill]] (classify mode, confirm mode)
- [[00_Admin_and_Decisions/FileClasses/Idea.md|Idea fileClass]]
- [[00_Admin_and_Decisions/Templates/Idea.md|Idea template]]
- [[Decisions_Log]]
