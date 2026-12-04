---
name: idea-harvester
description: Harvests candidate ideas, design ideas, core compass notes and inquiry stubs from a Copilot transcript (archived or live), an attached transcript file, or a braindump, and proposes stubs for approval. Creates notes only in the intake folder; filing is done by bookmark-index-maintainer. Use when the user says "harvest", "braindump", or asks what is new in a conversation.
metadata:
  version: "0.4-draft"
  status: draft, migrated to copilot/skills 2026-12-03
---

# Idea Harvester

This skill is the only place where harvesting is defined. This skill only creates notes, and every note it creates goes to the inbox. Filing, routing, IDs, folder moves and index entries belong to `bookmark-index-maintainer`. This skill never chooses a folder or index, and does not repeat filing rules.

## Purpose and intent

Two modes share a back end but differ in intent:

- **Mode T (Transcript):** "What is new in this conversation?" The input is already structured by timestamp. Most items are found, not grouped.
- **Mode B (Braindump):** "Structure this raw material." The input is unstructured. A grouping pass is always required.

## Artifact types

| Type | Fileclass / template | Created when |
|---|---|---|
| Idea | `Idea` | A coherent topic that could stand alone. |
| Design idea | `DesignIdea` / `Design Idea` template | A choice between options about the ontology's structure or governance. |
| Core compass | `CoreCompass` | A vision, principle, value or framing. |
| Inquiry | `Inquiry` | A branch point: a place where a conversation diverged and the divergence is worth returning to. |
| Braindump | `Braindump` | Mode B only: the raw source kept in `03_Ideas_and_Inquiries/Braindumps/`. |

Every candidate is proposed as a full stub in its template. Sections the harvester cannot justify from the source are left blank and marked `> [!todo] needs author review`. This applies to all types, not only core compass.

## Status values

- Idea: `seed → developing → stable → archived`
- Inquiry: `seed → developing → stable → archived`. An inquiry is `explored` in the sense that a child note exists. Set `status: stable` and link the child in `Notes`.
- CoreCompass: `evolving → active → ratified → archived`
- DesignIdea: `seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded`. One `status` field. `decided` is set only after the Decisions_Log row exists, then frozen, with `decision_ref` linking to it.

There is no `stub` status. A new page starts at `seed`.

## Input resolution

### Triggers

| User says | Context | Behaviour |
|---|---|---|
| "harvest" (or "harvester", "run the harvester") | No file, no paste, no note name | **Hard stop: show the menu below and wait. Do not choose a mode.** |
| "harvest" | File attached or named | Mode T on that file. |
| "harvest" | Text pasted | Mode B, capture first. |
| "harvest [name]" | Name given | Fuzzy file match (see below). |
| "braindump" | Any | Mode B. |
| "classify inbox", "classify unfiled", "propose kinds" | Any | Classify mode over `_Unfiled Ideas` (see below). Not a harvest. |
| "classify [note name]" | Note named | Classify mode on that one note. |
| "harvest" + "braindump" | Any | Mode B. |
| Called by bookmark skill | Source known | Skip resolution. Run the mode given. |

### Bare invocation: required menu

When the user invokes the harvester with nothing else (no file, no paste, no note name), do not guess a mode and do not run anything. Reply with exactly this menu, then stop and wait for a choice:

> The harvester can do four things. Which do you want? (Reply with a number, or the example in brackets.)
>
> 1. **Harvest a live chat**: pick up new ideas from this conversation. (e.g. "1" or "harvest this chat")
> 2. **Harvest a transcript file**: pick up ideas from a saved chat file in the vault. (e.g. "2 copilot/copilot-conversations/…" or name the file)
> 3. **Braindump**: structure a raw paste you give me into topic groups. (e.g. "3" then paste the text)
> 4. **Classify inbox**: propose a `kind` for unclassified notes in `_Unfiled Ideas`. Nothing is written until you approve the table. (e.g. "4" or "classify inbox")
>
> Also available: **classify [note name]** to classify one named note. (e.g. "classify Ecospiritualism")

Each option maps to one mode above. Once a number is chosen, run only that mode and follow its rules. A reply that is not a number or a clear option name is not a choice: show the menu again.

Fuzzy match: search by filename only, not semantically. One close match: suggest it and wait. Several: list them. None: ask for a path. Nothing is read until the user confirms.

### Path 1: archived transcript (Mode T)

1. Read the transcript's last `[Timestamp: …]` line.
2. Find the session note whose `source` cites this transcript and read `harvested_through`.
3. `harvested_through` at or after the last timestamp → **already harvested.** Refuse, report the date, and ask before re-running.
4. Watermark earlier than the last timestamp → harvest only the tail.
5. No session note → harvest everything, create the session note, set the watermark.
6. **No `[Timestamp: …]` anywhere** (a pasted or exported transcript, not a Copilot archive) → harvest the whole file, create no session note, and write no watermark. Cite the transcript file itself as the source. Note in the report that the file is unwatermarked, so a re-run would duplicate unless the authored notes are checked first.

### Path 2: live chat (Mode T)

1. Find the session note for this conversation and read `harvested_through`.
2. Watermark present → harvest from it to now.
3. No watermark → harvest everything so far and create the session note.
4. Set the watermark to the timestamp of the last message included.

### Path 3: braindump (Mode B)

1. Pasted text → ask for the provenance (see below), then capture: create a `Braindump` note in `03_Ideas_and_Inquiries/Braindumps/` from the Braindump template with the paste in the Verbatim zone, unchanged. Status `raw`.
2. Existing Braindump note → read it.
3. Every group already in `harvested_to` → already harvested. Refuse and ask before re-running.
4. Otherwise run the grouping pass on the unharvested groups.

#### Recording provenance (Mode B capture)

The template leaves `source:` empty, and no template variable can supply it. So it is asked, never guessed.

1. Before writing a new Braindump note, ask one question: *"Where did this dictation come from?"* Accept an application and note title, "this chat", or "not preserved".
2. Record the answer in `source`. Never invent a value.
3. If the value can only be inferred from context, prefix it exactly `[inferred] ` — for example `"[inferred] Copilot chat session, 2026-12-02"`. An inference is never presented as a known fact.
4. `source` is never left blank. Use the answer, the inferred form, or "not preserved".

## Grouping pass

- **Mode B:** always. Split the verbatim text into groups of one coherent topic each. Tag each group: idea, design idea, core compass, inquiry, or not-a-topic. Tag core compass when the CICQ draft gives at least one strong Yes (see Creating stubs). Not-a-topic items are routed as the bookmark skill's routing section describes (process insight or housekeeping). Quote the group's verbatim text in the classification zone.
- **Mode T:** only when the new segment covers several unrelated topics. Otherwise treat each substantive exchange as one candidate.

Grouping never paraphrases. Each group names its verbatim source (line range or timestamp).

## Dedup

1. **Exact:** match on `canonical_id` and distinctive title. A match becomes a *refinement*: append the new verbatim quote to `Original wording` of the existing note. Do not create a second note.
2. **Semantic (flag only):** search for notes covering the same ground from a different angle. Flags are listed for the user. Never auto-merge. Recommend `revisits` or a new note linked to the existing one.
3. **No match:** a new candidate.
4. **Part check:** if the source is titled as one part of a multi-part transcript, or ends mid-conversation, look for a complete copy before filing. If one exists, harvest from the complete copy and treat the part as an excerpt; file nothing that the complete copy supersedes. Say which file you used.

Semantic search is used here only for relevance, as the bookmark skill permits. Identity is always exact.

## Confirmation

Present one plan:

- Groups, with type, verbatim source, and dedup result.
- New candidates, with proposed name and template.
- Refinements to existing notes.
- Semantic flags needing a decision.
- Inquiry stubs proposed (see below).

Wait for the user's answer. Accept "yes", "adjust" or "cancel". Do not write before approval.

## Creating stubs

- Create every approved candidate from its template in `03_Ideas_and_Inquiries/_Unfiled Ideas/`, with `bookmark: draft`. (The folder gains its final name, `Unfiled Ideas`, without the underscore, when the architecture migration reaches it; until then use the existing folder so drafts sit with the other drafts.) Idea and inquiry notes follow `CLAUDE.md`'s source and external-references rules.
- Fill the routing sections (Why this is distinct, Anticipated direction, Conceptual territory) from the source. Leave the rest empty, and mark judgment calls with `> [!todo]`.
- Core compass: fill the CICQ table's harvester columns. For each of the five criteria (Generative Power, Generative Illumination, Boundary & Definition, Anchor & Compass, Cross-Domain Resonance), record Yes, No or Unclear, plus a rationale quoted from the source. A Yes must name a concrete, checkable consequence (for example, a schema, note, task or design choice that would change). A Yes without one is recorded as Unclear. Leave the author columns (Pass/Fail and author rationale) blank. Set `cicq_status: untested`.
- Kind marker: for every candidate, propose a `kind` (`ontology`, `book`, `core-compass` or `method`) from the source, and set `kind_status: provisional`. The harvester never sets `kind_status: confirmed`; only the author does, after review. If the source does not support a kind, leave `kind` empty and mark it with `> [!todo] needs kind`. The filer ignores notes that are not `confirmed`.
- Candidate rule: any single strong Yes makes the group a core compass candidate. The verdict (Include / Reject) is always the author's. The harvester never sets it.
- Design idea: `Design Idea` template and `DesignIdea` fileclass. Never `type: idea`. Decisions are logged only in `Decisions_Log`.
- Every type (idea, design idea, core compass, inquiry) goes to the inbox with `bookmark: draft`. Braindump notes are the exception: they stay in `03_Ideas_and_Inquiries/Braindumps/`.
- Do not file the notes. They are filed later by `bookmark-index-maintainer`, after the author marks them `ready`. The harvest plan's single confirmation covers creating the notes, not filing them.

## Classify mode (existing notes, not sources)

This mode is the only one that edits notes which already exist. It does not create notes, it does not file them, and it does not change any property except `kind`, `kind_status`, and the `> [!todo] needs kind` marker.

**Trigger:** "classify inbox", "classify unfiled", or "propose kinds". Also "classify [note name]" for one named note.

**Scope:**
- Default: every note in `03_Ideas_and_Inquiries/_Unfiled Ideas/` whose `kind` is missing or empty, or whose `kind_status` is `provisional`.
- A note whose `kind_status` is `confirmed` is never touched, regardless of its `kind`. A confirmed value is the author's decision.
- Manually created notes outside the inbox are out of scope unless the user names them.

**Procedure:**
1. List the in-scope notes. Report the count and the skipped count (confirmed notes), so the scope is visible before any proposal.
2. For each note, read its title, `Summary`, and `Original wording`. Propose one `kind` from the four allowed values, using only what the note says. Do not infer from the filename alone.
3. Give a one-line reason per proposal, quoting the phrase from the note that supports it.
4. If the note does not support any kind, propose nothing: leave `kind` empty and add `> [!todo] needs kind`.
5. Write the table as an artifact before showing it: `00_Admin_and_Decisions/Classify_Tables/CT-<YYYY-MM-DD>-<n>.md`, `status: proposed`, with the row table, a canonical roster block and its hash (format in § Table confirmation). `<n>` is the next free number for that date. Excluded notes are listed in an `excluded` block, never silently dropped.
6. Present the table with its ID, and wait. Accept "yes", "adjust" or "cancel", and per-row changes.

**Writing:**
- Only after approval, set `kind` to the approved value and `kind_status: provisional`. This holds whether the value is the harvester's proposal or one the user typed in.
- Classify mode writes `provisional` only. It never writes `confirmed`, and never sets `confirmation_source`. Confirmation is a separate action (see "Confirm mode"), so classify cannot reach it, even by misreading this procedure. If the table artifact's row set or any `kind` changes after the artifact was issued, issue a new artifact with a new ID; the old one covers nothing.
- Re-running on a note that is `provisional` re-proposes it. Its previous proposal is replaced, not kept as a second value.

**Report:** notes classified, notes left as `needs kind`, notes skipped as confirmed, the table artifact's ID, and that nothing is filed. Filing remains the bookmark skill's job, and the filer routes only `confirmed` notes.

## Confirm mode (separate from classify)

Confirmation is the only action that sets `kind_status: confirmed`. It is deliberately a different procedure from classify, so a classify run cannot confirm anything.

Two routes exist, and only two. Both are the author's act; the harvester records it and never supplies it. Neither route lets the model decide a kind.

### Route 1: per-note

**Trigger:** an instruction that names the note and restates the kind, for example "confirm [note name] as ontology".

1. Name the note and the `kind` being confirmed, and wait for the user to restate it.
2. Only then set `kind_status: confirmed` and `confirmation_source: per-note` on that one note.
3. Record the instruction verbatim in the note's `Confirmation` section.

An instruction that does not name the note is not a trigger: ask for the note to be named.

### Route 2: classify table

**Trigger:** an instruction that names a table ID, for example "confirm CT-2026-12-03-1", **or** a set of author ticks inside exactly one `proposed` artifact. Ticking the rows is enough; the author does not also have to type the ID. A bare "yes", "looks good" or "confirm all" is still not a trigger, even directly under a table: ask for the ID or for the ticks.

Resolving without an ID: when the instruction names no ID but ticks are present, take the only artifact at `status: proposed`. None → refuse. More than one → stop and ask which, naming them: ticks cannot disambiguate two tables.

**Default ID:** every table gets `CT-<YYYY-MM-DD>-<n>` when it is issued, where `<n>` is the lowest free positive integer for that date. The ID is the filename stem, the H1, and `table_id`, and it is stated in the message that presents the table, so the author always has one to name. A table reissued after a hash mismatch takes the next `<n>`; an ID is never reused.

1. Resolve `00_Admin_and_Decisions/Classify_Tables/<table_id>.md`. Missing → refuse. `status:` not `proposed` → refuse and report its state (already `confirmed`, or `superseded`).
2. Recompute the hash from the roster block and compare it with `hash:`. On a mismatch, refuse, report which lines drifted, and reissue as a new ID. Never repair silently, and never confirm around a bad hash.
3. For every roster row whose note is still `provisional` and whose `kind` matches the roster line, set `kind_status: confirmed` and `confirmation_source: <table_id>`.
4. List any note whose current `kind` differs from its roster line. It is not confirmed; the author confirms it separately.
5. Append one dated entry to the artifact's Attestation block: the author's exact words, `status: confirmed`, the number of rows confirmed, and the evidence (`attestation`, or `ticks <n> of <m>`).
6. Record in every confirmed note: the author's exact words, attributed to the table and its row number, and marked as not an individual review.

### Table confirmation: artifact format

The artifact is the reason a single act can be honest. It is written by classify mode and frozen before the author sees it. Frontmatter: `type: classify-table`, `table_id`, `status: proposed → confirmed → superseded`, `rows`, `excluded`, `hash`, `created`.

Two blocks carry the scope, and only these two are hashed:

- An `excluded` fenced block listing notes deliberately outside the table (already confirmed), so a reader can see what one "yes" does not cover.
- A `roster` fenced block, one line per row, `exact note filename|kind`, in the order written and kept alphabetical. The hash is SHA-256 over those lines exactly as written, joined with a single newline and no trailing newline, UTF-8, first 12 hex characters, written as `sha256:<12 hex>`. Display titles and reasons are excluded on purpose: fixing prose must not invalidate a confirmation, but changing a kind or the row set must. The hash is taken over the block, never over the whole file, so later attestation notes cannot disturb it. The roster is keyed on each note's **filename at confirmation time**; filing renames the file, so the filer copies that name into the note's `confirmation_row` field before moving it, and the validator resolves the row through that field, then the basename, then any alias. Never rewrite a roster line to follow a rename.

### Refusals (all routes)

- Approval of a classify plan, before an artifact exists. That is a `provisional` write, nothing more.
- "Yes", "confirm all", "looks good", or any approval that names neither the note, the table ID, nor the ticked rows.
- A table that has not been shown to the author.
- A hash mismatch, or rows added after the hash was taken.
- Any instruction that asks the harvester to decide the kinds, sample them, or confirm its own confidence.
- Never tick a checkbox in the artifact. Ticks are the author's; the harvester reads them.

### The tick variant

Ticks are both a way to review a contentious batch and, on their own, a Route 2 trigger. The author may tick the row boxes in the artifact instead of naming the table or relying on one attestation for the whole table.

- Ticks are read as evidence per row: only ticked rows are confirmed, the evidence line reads `ticks <n> of <m>`, and unticked rows stay `provisional`.
- The attestation sentence still supplies the quote, because a tick is evidence of per-row review, not words.
- A tick outside the roster, or a ticked row whose `kind` no longer matches, is refused.
- The model never ticks a box, and never confirms from ticks it wrote.

### Withdrawal

"Revert [note] to provisional": set `kind_status: provisional`, clear `confirmation_source`, append a dated entry to the note and to the artifact. Append-only; nothing is deleted, and the artifact is never reverted to `proposed`.

**Confirmation record:** each confirmed note carries a `Confirmation` section with the confirmed `kind`, `kind_status`, the **Source** (`per-note` or the table ID with its row number), the author's words verbatim, and the date. The CLAUDE.md quote rule applies unchanged: never reconstructed, always attributed. A table-sourced record must say it was one row of a reviewed table, not an individual review. A `confirmed` note with no such record is a defect; `.claude/hooks/unfiled-check.ps1` reports it at session start, including a `confirmation_source` that does not resolve or no longer matches.

## Inquiry stubs

An inquiry is a bookmark on a branch point, usually made during a live chat ("let's come back to this"). It is a record of divergence, not a finished concept.

Template sections: Topic / question, Statement of intent, Why this diverges, Anticipated direction, Conceptual territory, Lineage, Notes.

- `status: seed`, `spawned_by` links to the conversation or source.
- During a harvest, propose an inquiry only when the source explicitly marks a branch or defers a topic. Flag it as a judgment call. Do not create one on inference alone.
- When the author explores an inquiry, create the new note from its content, set the inquiry to `stable`, and link the child in `Notes`.

## Writing the watermark

- **Mode T:** update `harvested_through` in the session note to the last timestamp included, after the notes are created in the inbox. If the transcript has no timestamps, there is no watermark to write.
- **Mode B:** set `status: harvested` on the braindump and append each created or refined note to `harvested_to`. Set `status: classified` after grouping and before approval.

Write the watermark only after the notes exist. A failed run must not move it.

## Report

After creating the notes, list: notes created (with inbox paths), notes refined, flags left open, and the watermark or status change. Note that nothing is filed yet; the next step is a sweep by the bookmark skill.

## Open items (not approved)

1. Done: `DesignIdea` fileclass and `Design Idea` template replace DesignDecision (logged 2026-12-01).
2. Done: design-idea status set approved and logged.
3. Decide whether Inquiry types `consideration` and `question` stay (currently in the fileclass).
4. Decide the skill home: `.claude/skills` (old) or `copilot/skills` (current, working copy). Logged as open; the Copilot copy is now authoritative because Copilot only scans `copilot/skills`.
5. Test on `structured-inquiry-book-notes` (Mode B) and one transcript (Mode T).
