---
epoch: 1796143787789
mode: agent
backendId: opencode
sessionId: "ses_dcda2b654ffeRmIcTKrn69SgfH"
model: '{"baseModelId":"anthropic/claude-sonnet-5-5","effort":"low"}'
tags:
  - copilot-conversation
topic: "Note frontmatter and template placement"
usage: '{"usedTokens":19247,"contextWindow":1000000,"updatedAt":1796143801293}'
---

**user**: the note above has no frontmater and especially no fileclass or template
where does it belong?  what frontmatter is needed
[Timestamp: 2026/12/01 09:49:47]

**ai**: This note is a collection of frameworks and prompts for developing the book. It isn't a single idea, so it doesn't fit the Idea template well. I found three templates in the vault: `Idea` and `Research Source` (in `00_Claude_Admin/Templates`) and `Template - Core Compass Idea` (in `01_Core Compass…/Templates`).

**Where it belongs**

It can stay in `08_Resources/`, where its two sibling notes already live. The folder fits because the note is reference material rather than a finished idea.

The alternative is to split it. Several sections are core framings: Vision/Purpose/Mission, the Wisdom Pyramid, the Stakes, and Care/Suffering. Each could become its own `Idea` or `Core Compass Idea` note in `01_Core Compass…`, with this note kept as the source. Your Core Compass template says it is for exactly this kind of high-level framing.

**Frontmatter I'd add**

I'm following the pattern of the design notes next to it in `08_Resources`, with `fileClass` added because you asked for it. I haven't seen a Research Source or Resource fileClass definition, so check the field names against it.

```yaml
---
fileClass: Research Source
title: Structured Inquiry & Book Development Notes
type: resource
status: seed
bookmark: draft
canonical_id:
tags:
  - meta/resource
  - structured-inquiry
aliases: []
created: 2026-12-01
---
```

- **`fileClass`:** `Research Source` is the closest existing template. Use `Idea` instead if you plan to treat the note as a seed for one concept.
- **`type`, `status`:** these should match the fileClass. For example, `Idea` uses `type: idea` and `status: seed`.
- **`created`:** use the note's real creation date if you know it.

Do you want me to add this frontmatter to the note? I can first open `Research Source.md` and copy its exact fields, or draft the split into separate Core Compass notes.
<!-- copilot-message {"tools":["read (read): 08_Resources/structured-inquiry-book-notes.md","glob (search)","read (read): 01_Core Compass - Vision, Questions, Frameworks/Templates/Template - Core Compass Idea.md","read (read): 00_Claude_Admin/Templates/Idea.md","read (read): 08_Resources/design-note-harm-ontology-v0.03.01-structured-inquiry-synthesis.md"]} -->
[Timestamp: 2026/12/01 09:49:47]