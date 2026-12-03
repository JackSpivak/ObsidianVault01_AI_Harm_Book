---
fileClass: DesignIdea
type: design-idea
status: developing
bookmark: draft
created: 2026-12-03
tags: [admin, filing, harvester]
aliases: [Kind Marker Proposal]
---

# Proposal: Kind marker for the harvester and filer

*Draft for review. Nothing here is implemented. No skill, note or index changes until approved.*

## Problem

The bookmark filer decides the destination index by subject. It has no rule that separates four kinds of note: ontology, book, core compass and method. The kinds blur, so a note can look like several of them and the filer has no basis to choose.

## Proposal

### 1. One marker: `kind`
Four allowed values, defined once in the `Idea` fileClass (`00_Admin_and_Decisions/FileClasses/Idea.md`), the same single-source rule used for every other property:

| `kind` | Meaning | Destination index |
|---|---|---|
| `ontology` | Harm ontology model, design, schema, test | Harm Ontology bookmark index, under the matching version (`v0.03.01`) |
| `book` | Book-level idea: structure, chapter, character, scenario | `_Book Development Bookmark Index` |
| `core-compass` | Core Compass framing, principle, competency question | New index in `02_Book_Development/Outlines_and_Structure/Core_Compass/` (none exists yet) |
| `method` | Repeatable procedure with steps and pass criteria | New index in `00_Methods/` (none exists yet) |

### 2. A separate status: `kind_status`
- `provisional`: set by the harvester when it creates the note. It is a guess and is labelled as one.
- `confirmed`: set only after the author confirms or changes the kind.

A separate property, not a suffix on `kind`, so the filer can check it directly.

### 3. Who does what
- **Harvester:** proposes `kind` and sets `kind_status: provisional`. It never sets `confirmed`.
- **Author:** confirms or changes the kind.
- **Filer:** routes only on `kind_status: confirmed`. A provisional note stays in `_Unfiled Ideas` and is reported, never filed on a guess.

This follows CLAUDE.md's rule that provenance is asked, not guessed.

### 4. Open points for the design (not decided here)
- Whether a note can have two kinds. Not addressed yet; default is one kind, primary only.
- Whether the new `core-compass` and `method` indices follow the existing index format (`_<Name> Bookmark Index.md`, with a `canonical_id` alias).

## Changes required when approved
1. `FileClasses/Idea.md`: add `kind` and `kind_status` with their allowed values.
2. `copilot/skills/idea-harvester/SKILL.md`: harvester sets `kind` + `kind_status: provisional`.
3. `copilot/skills/bookmark-index-maintainer/SKILL.md`: filer routes on `kind` and skips non-`confirmed` notes; adds the four routing rows.
4. Create the two new indices (`core-compass`, `method`) and register both in `_Master Bookmark Index`.
5. `CLAUDE.md`: one line on the kind marker in note creation rules.

## Decision needed
Approve the design above, or change it, before any of the five changes are made.
