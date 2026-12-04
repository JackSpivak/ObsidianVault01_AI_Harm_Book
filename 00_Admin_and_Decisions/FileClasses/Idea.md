---
fields:
  - name: type
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": idea
    path: ""
    id: tYp3ID
  - name: status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": stub
        "2": seed
        "3": developing
        "4": stable
        "5": archived
    path: ""
    id: sTat5A
  - name: bookmark
    type: Input
    options: {}
    path: ""
    id: bKm4rK
  - name: canonical_id
    type: Input
    options: {}
    path: ""
    id: cAn0iD
  - name: territory
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": new
        "2": revisited
    path: ""
    id: tErr1T
  - name: revisits
    type: File
    options: {}
    path: ""
    id: rEv1sT
  - name: kind
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": ontology
        "2": book
        "3": core-compass
        "4": method
    path: ""
    id: kInd01
  - name: kind_status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": provisional
        "2": confirmed
    path: ""
    id: kStat1
  - name: confirmation_source
    type: Input
    options: {}
    path: ""
    id: cSrc2
  - name: confirmation_row
    type: Input
    options: {}
    path: ""
    id: cRow3
---

# Idea (fileClass)

This is the **single source of allowed property values for idea notes**. Metadata Menu reads it to show dropdowns. The rules, the skill and the Base all point here, so don't keep a second copy of these lists elsewhere.

- `type`: idea
- `status`: seed → developing → stable → archived
- `bookmark`: free text, but it must be `draft`, `ready`, or an index ID like `GSH-003`. It can't be a fixed dropdown because index IDs keep growing. The "Problems" view in [[GSH Status.base|GSH Status]] checks it.
- `territory`: new | revisited
- `revisits`: link to the page being revisited (only when `territory: revisited`)
- `kind`: ontology | book | core-compass | method. Routes the note to its bookmark index. Set by the harvester as a guess, then confirmed by the author.
- `kind_status`: provisional | confirmed. The harvester sets `provisional` and never sets `confirmed`; only the author does. The filer routes only on `confirmed`.
- `confirmation_source`: which author act confirmed the kind. Two routes, and only two:
  1. `per-note` — the author's instruction names this note and restates the kind. Recorded as `per-note`; the note's `Confirmation` section carries that instruction verbatim.
  2. `CT-<date>-<n>` — the author named a classify table, e.g. `CT-2026-12-03-1`. The table is a frozen artifact in `00_Admin_and_Decisions/Classify_Tables/`; the note's `Confirmation` section records the table's words, attributed to the table and to the row, never as an individual review.
  - Empty while `provisional`. A table confirmation covers only the rows hashed into that artifact; if the note's `kind` later changes, the confirmation is stale and the note reverts to `provisional`.
  - To confirm: the author says "Confirm '[note]' as [kind]" (route 1) or "confirm CT-[date]-[n]" (route 2). On route 2, ticks inside the one `proposed` table are also a trigger: the author need not type the ID when exactly one table is proposed. A bare "yes", "confirm all" or plan approval is neither, and writes `provisional` only.
  - The author's exact words go in the note's `## Confirmation` section under every route. A `confirmed` note with no such record is a defect; the session-start validator (`.claude/hooks/unfiled-check.ps1`) reports it.
- `confirmation_row`: the note's filename at the moment a classify table confirmed it, taken verbatim from the left side of its roster line. A roster keys on filenames and filing renames the file, so the filer copies the name here **before** the rename. The validator resolves a table confirmation through this field first, then the current basename, then any alias. Empty on per-note confirmations, and on table confirmations made before the field existed. Never satisfy it by editing the roster: the roster is frozen at issue.

To add or rename a field, edit it here (or through Metadata Menu's fileClass view). To rename a property across all notes, use Obsidian's **All properties** view, then update the name here too.
