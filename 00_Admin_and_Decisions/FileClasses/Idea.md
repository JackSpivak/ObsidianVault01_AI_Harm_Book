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
---

# Idea (fileClass)

This is the **single source of allowed property values for idea notes**. Metadata Menu reads it to show dropdowns. The rules, the skill and the Base all point here, so don't keep a second copy of these lists elsewhere.

- `type`: idea
- `status`: seed → developing → stable → archived
- `bookmark`: free text, but it must be `draft`, `ready`, or an index ID like `GSH-003`. It can't be a fixed dropdown because index IDs keep growing. The "Problems" view in [[GSH Status.base|GSH Status]] checks it.
- `territory`: new | revisited
- `revisits`: link to the page being revisited (only when `territory: revisited`)
- `kind`: ontology | book | core-compass | method. Routes the note to its bookmark index. Set by the harvester as a guess, then confirmed by the author.
- `kind_status`: provisional | confirmed. The harvester sets `provisional` and never sets `confirmed`; only the author does. The filer routes only on `confirmed`. To confirm: the author says "Confirm 'provisional'", kind_status moves to `confirmed`, and the author's exact words go in the note's `## Confirmation` section.

To add or rename a field, edit it here (or through Metadata Menu's fileClass view). To rename a property across all notes, use Obsidian's **All properties** view, then update the name here too.
