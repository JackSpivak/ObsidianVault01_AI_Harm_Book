---
fields:
  - name: type
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": method
      restrictValuesList: true
    path: ""
    id: mthType
  - name: status
    type: Select
    options:
      sourceType: ValuesList
      valuesList:
        "1": draft
        "2": tested
        "3": adopted
        "4": superseded
      restrictValuesList: true
    path: ""
    id: mthStat
  - name: method_version
    type: Input
    options: {}
    path: ""
    id: mthVers
  - name: supersedes
    type: File
    options: {}
    path: ""
    id: mthSupr
---

# Method (fileClass)

This is the **single source of allowed property values for method notes**. A method is a repeatable procedure: it states steps, inputs, outputs and pass criteria. It lives in `00_Methods/` at the vault root, outside every release and outside both hemispheres, and is not an idea, a session or a result.

- `type`: method. A method never takes `type: idea`, `type: inquiry` or `type: design-idea`.
- `status`: draft → tested → adopted → superseded
  - **draft** — steps written, not yet run.
  - **tested** — has at least one run whose result is recorded, but is still open to change.
  - **adopted** — in use; the text is frozen except for wording fixes.
  - **superseded** — replaced by a later edition, linked through `supersedes` on the new note.
- `method_version`: the edition a run cites. Starts at `1.0`. A material change (steps, inputs, outputs, pass criteria) creates a new note with the next edition and `supersedes`; wording fixes edit in place and do not change it. Keep it quoted, e.g. `"1.0"`, so YAML does not read it as a number.
- `supersedes`: link to the earlier method note this edition replaces. Empty on a first edition.

Rules:
- The reverse direction is not stored. A method note has no `used_in` field; sessions and results link to the method, and backlinks carry the rest.
- A method note has no folder-derived properties: its location is `00_Methods/`, and filing is not part of its lifecycle. It may still carry a `bookmark` ID and an entry in the [[_Method Bookmark Index]] so the folder is fully indexed; that ID is navigation, not a harvest or filing state, and a method note still takes no `kind` or `kind_status`.
- A method note is not a record of one run. The run goes in a session note (or result note), which pins `method: [[<method note>]]` and `method_version:`.

To add or rename a field, edit it here (or through Metadata Menu's fileClass view).
