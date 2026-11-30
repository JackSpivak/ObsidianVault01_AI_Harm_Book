---
fields:
  - name: type
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": inquiry
        "2": consideration
        "3": question
    path: ""
    id: inqTyp3
  - name: status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": stub
        "2": evolving
        "3": active
        "4": stable
        "5": archived
    path: ""
    id: inqStt4
  - name: bookmark
    type: Input
    options: {}
    path: ""
    id: inqBkmK
  - name: source_idea
    type: File
    options: {}
    path: ""
    id: inqSrcI
  - name: related_ideas
    type: File
    options: {}
    path: ""
    id: inqRelI
---

# Inquiry / Consideration (fileClass)

This is the **single source of allowed property values for inquiry and consideration notes**. Metadata Menu reads it to show dropdowns. The rules, the skill and the Base all point here, so don't keep a second copy of these lists elsewhere.
Metadata Menu reads it to show dropdowns and manage fields for notes exploring core compass, questions, frameworks, or legal/ethical precedents.

- `type`: `inquiry`, `consideration`, or `question`
- `status`: `stub` → `evolving` → `active` → `stable` → `archived`
- `bookmark`: free text / index ID if part of a tracking base or index.
- `source_idea`: link to the originating or parent idea note.
- `related_ideas`: link(s) to related ideas or conceptual roots.

To add or rename a field, edit it here or through Metadata Menu's fileClass view.
