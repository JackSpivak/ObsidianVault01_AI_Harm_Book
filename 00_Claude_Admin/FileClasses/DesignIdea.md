---
fields:
  - name: type
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": design-idea
      restrictValuesList: true
    path: ""
    id: dIType1
  - name: status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": seed
        "2": developing
        "3": mature/open
        "4": settled (untested)
        "5": settled (verified)
        "6": decided
        "7": pending implementation
        "8": implemented
        "9": superseded
      restrictValuesList: true
    path: ""
    id: dIStat2
  - name: decision_ref
    type: Input
    options: {}
    path: ""
    id: dIDref3
  - name: bookmark
    type: Input
    options: {}
    path: ""
    id: dIBkm4
  - name: canonical_id
    type: Input
    options: {}
    path: ""
    id: dICan5
  - name: territory
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": new
        "2": revisited
    path: ""
    id: dITer6
  - name: revisits
    type: File
    options: {}
    path: ""
    id: dIRev7
---

# DesignIdea (fileClass)

This is the **single source of allowed property values for design idea notes**. A design idea is a choice about the structure or governance of a project (for example, a naming rule, a class design, or a commitment) that moves through a decision lifecycle. It replaces the former DesignDecision fileClass.

- `type`: design-idea. A design idea never takes `type: idea`, and an idea never takes `type: design-idea`.
- `status`: seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded
  - **decided** is set only after the decision is logged in `Decisions_Log`. It is then frozen. If the decision changes, the note becomes `superseded` and a new design idea is created.
- `decision_ref`: link to the `Decisions_Log` entry. Filled only when the status is `decided`.
- `bookmark`: `draft`, or the ID of the index the note is filed under once confirmed.
- `canonical_id`, `territory`, `revisits`: as for the Idea fileClass.

Rules:
- Decisions are logged only in `Decisions_Log`. A design idea does not hold a decision record of its own.
- Original wording is required, as for every note created from conversation content.
