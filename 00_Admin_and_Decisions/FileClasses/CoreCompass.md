---
fields:
  - name: type
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": framing
        "2": inquiry
        "3": question
        "4": principle
        "5": commitment
        "6": value
        "7": vision
      restrictValuesList: true
    path: ""
    id: ccType1
  - name: status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": evolving
        "2": active
        "3": ratified
        "4": archived
      restrictValuesList: true
    path: ""
    id: ccStat1
  - name: bookmark
    type: Input
    options: {}
    path: ""
    id: ccBkm1
  - name: cicq_status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": untested
        "2": passed
        "3": needs-revision
      restrictValuesList: true
    path: ""
    id: ccCicq1
---

# CoreCompass (fileClass)

Single source of allowed property values for core compass, vision, principle, and framing notes in [[02_Book_Development/Outlines_and_Structure/Core_Compass/]]. Metadata Menu reads this to power form selections and validate note types against the Core Idea Competency Questions (CICQ) framework.
