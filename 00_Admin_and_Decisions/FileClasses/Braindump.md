---
fields:
  - name: type
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": braindump
      restrictValuesList: true
    path: ""
    id: bdTyp1
  - name: status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": raw
        "2": classified
        "3": harvested
      restrictValuesList: true
    path: ""
    id: bdStat2
  - name: captured
    type: Input
    options: {}
    path: ""
    id: bdCap3
  - name: source
    type: Input
    options: {}
    path: ""
    id: bdSrc4
  - name: verbatim
    type: Checkbox
    options: {}
    path: ""
    id: bdVrb5
  - name: harvested_to
    type: MultiFile
    options: {}
    path: ""
    id: bdHrv6
---

# Braindump (fileClass)

This is the **single source of allowed property values for braindump notes**. A braindump is a raw dictation or pasted text, kept in [[03_Ideas_and_Inquiries/Braindumps/]] as a resource. The verbatim zone is never edited. Ideas, design ideas and core compass notes are harvested from it through the [[copilot/skills/idea-harvester/SKILL]].

- `type`: braindump
- `status`: raw → classified → harvested
  - **raw:** verbatim captured, no grouping yet.
  - **classified:** grouping pass done, awaiting approval.
  - **harvested:** every approved group has a note; `harvested_to` lists them.
- `captured`: date of the dictation (YYYY-MM-DD).
- `source`: where the original dictation lives (for example, Google Keep and the note title). Say "not preserved" if the original is gone. Ask the author at capture; never invent a value. If it can only be inferred, prefix it `[inferred] `. Never leave it blank.
- `verbatim`: true only when the verbatim zone is the author's own words. Set false for summaries.
- `harvested_to`: links to the notes created or refined from this braindump.

Rule: the verbatim zone is never edited. Corrections go in the classification zone under "Transcription notes".
