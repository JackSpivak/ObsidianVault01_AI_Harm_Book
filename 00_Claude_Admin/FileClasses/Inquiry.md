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
        "1": seed
        "2": developing
        "3": stable
        "4": archived
    path: ""
    id: inqStt4
  - name: bookmark
    type: Input
    options: {}
    path: ""
    id: inqBkmK
  - name: spawned_by
    type: File
    options: {}
    path: ""
    id: inqSpwn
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
- `status`: `seed` → `developing` → `stable` → `archived`. An inquiry starts at `seed`, the same as an idea. There is no `stub`.
- `bookmark`: free text / index ID if part of a tracking base or index.
- `spawned_by`: link to the conversation, session or note where the branch point was noticed.
- `source_idea`: link to the originating or parent idea note, if there is one.
- `related_ideas`: link(s) to related ideas or conceptual roots.

To add or rename a field, edit it here or through Metadata Menu's fileClass view.
