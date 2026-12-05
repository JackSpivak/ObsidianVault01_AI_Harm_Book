---
name: bookmark-index-maintainer
description: >-
  Maintains and extends a numbered "bookmark" taxonomy index (e.g. 001, 002, lettered a/b sub-framings, tiered I/II/III structures, standalone -premise tags) tracking branches of an ongoing exploration. Use whenever a new tension, question or subtopic arises that may not fit the existing index; when asked to bookmark, track, extend, reorganize or revisit part of a conversation; or to check whether the taxonomy still holds. Trigger even without the word "bookmark" — "this feels like its own thing", "where does this fit", "should we track this separately" — and proactively when a new branch emerges. Also use to file notes into an index or move them to a better-fitting one ("file this note", "sweep unfiled notes", "file uncategorized", "process the inbox", "this belongs elsewhere"), or for session-start reminders about _Unfiled Ideas.
metadata:
  version: "1.6"
  status: migrated to copilot/skills 2026-12-03
---

# Bookmark Index Maintainer

A skill for proposing, placing, and maintaining a numbered reference taxonomy across a long-running, multi-session exploration — without letting the taxonomy calcify into something that constrains new findings rather than describing them.

## Core principle

**The index describes what's been found. It does not gate what's allowed to be found next.**

If a new direction doesn't cleanly fit an existing bookmark, that's a signal the taxonomy needs to flex — not that the finding should be bent to fit. Hold every placement as provisional, and periodically ask, unprompted, whether the existing structure still carves the territory at its real joints.

## When to act

Don't file a new direction into the index silently, and don't ignore it either. When something that might be bookmark-worthy comes up:

1. **Flag it explicitly** in your reply — name what seems new or distinct.
2. **Propose a placement** using the conventions below.
3. **Ask for confirmation** before touching the actual index artifact. Placement is a judgment call; let the user veto or adjust it.
4. Once confirmed, **update the canonical index document** (the actual doc/artifact — not just memory). Memory should track *how to behave*, not serve as the archive of record; the doc is the one source of truth for the structure itself.

## When NOT to act

Noticing a possible new branch or tension is a normal part of following the conversation and costs nothing extra — keep doing that freely and unprompted, as above. This section is specifically about when to spend an actual **resolution step** (a lookup, a grep, a re-read of the canonical document) versus when not to — that step has a real cost, and an unwarranted one is pure overhead, not caution:

- **Don't re-resolve identity to discuss or reference content already in hand within the current task**, where nothing could plausibly have changed it since it was last read.
- **Do re-resolve across a session or meaningful time gap, or in any environment where something other than this exact conversation could have changed the document** — a different session, a different account, a direct edit to the vault, another tool. "Already read it earlier" is not the same guarantee as "still current"; the risk here is staleness from an external change, not merely whether a read has happened. When in doubt whether time or another actor could have intervened, resolve again — it's cheap insurance against the more expensive failure of silently working from a stale copy.
- **Don't trigger the full resolution procedure on a casual mention** of a related word ("harm," "index," "bookmark") that isn't actually about extending, modifying, or verifying the taxonomy.
- **Always resolve before any write** to what might be the canonical document, with no exceptions — an unnecessary read-check only wastes some effort; a write to the wrong file is a real, possibly silent, error.

## Creating or recreating the canonical index

When creating this index for the first time, or recreating it from scratch, in a claude.ai environment: always create it as a plain published artifact (a markdown or HTML file), never as a Claude Doc. A Doc's content is stored as a structured object, not a portable file — it only produces a flat file on export, not at rest — which undermines the cross-environment, cross-account portability this system depends on. This is not a hypothetical concern: an early version of this project's index was created as a Doc, and a third-party import tool later silently failed to find it among otherwise-portable files — the gap surfaced only once something external actually depended on portability, not during normal use. In a filesystem context (e.g. Obsidian), this specific choice doesn't arise — every note is inherently a plain file — but the underlying principle still applies: don't let canonical content live only in a format that requires an explicit export step to become portable.

## Idea and topic pages

### Creating a bookmark: the stub page

Every confirmed bookmark gets a page immediately — never left page-less, and never left as a placeholder whose content has to be invented later. The required content is already produced by the placement step itself: a bookmark can't legitimately be proposed without already being able to say why it's distinct and where it's headed, so writing the stub is recording that justification, not inventing new content on top of it.

Stub structure: use the single idea template, `00_Admin_and_Decisions/Templates/Idea.md` — there is no separate stub template. A new page starts at `status: seed`; the `stub` status was retired on 2026-12-01 (see `Decisions_Log.md`). Maturity lives in `status`, never in a different template or `type`. Fill in:

- Frontmatter: `fileClass: Idea`, `type: idea`, `status: seed`, (allowed values for every field: `00_Admin_and_Decisions/FileClasses/Idea.md`, the single source), `bookmark: <e.g. CG-002>`, `canonical_id: <unique slug>`, `territory: new | revisited`, plus `revisits: [[<page>]]` only if revisited.
- **Why this is distinct** (1–2 sentences), **Anticipated direction**, **Conceptual territory** (new ground, or previously-entered territory approached differently — and how).
- **Summary** and **Original wording**, as required by the note creation rules in `CLAUDE.md`: verbatim quotes, each with its own attribution, plus source and external references. If the exact wording can't be located, say so in the section rather than reconstructing it.
- Leave the remaining sections empty; they fill in as the idea develops.

Status moves from `stub` toward more developed values (`seed → developing → stable`) as the page grows, tracked only in the page's own frontmatter — never duplicated as a second field in the index. A hand-maintained copy of a fact that already lives on the page it describes is the same two-copies-drift problem this whole pattern exists to avoid. If the index should show status at a glance, that's a live query (an Obsidian Bases view) over each page's frontmatter, not a second, separately-maintained source of truth.

### Dedup before creating

Before creating a new idea or topic page, check whether one already exists for the same concept — same discipline as locating the index itself: exact match on `canonical_id` or a sufficiently distinctive title, never semantic/similarity search for this purpose, ask on ambiguity rather than guessing or silently duplicating. If an existing page covers the same ground from a different angle, prefer linking to it via `revisits` over creating a near-duplicate.

### Filing an existing note (the inverse process)

A note written by hand or created by Claude or Copilot from conversation — from the `Idea` template, at any status (a bare seed or a fully developed idea), in `03_Ideas_and_Inquiries/_Unfiled Ideas/` — goes through the same pipeline in reverse: note first, then bookmark. The end state must be indistinguishable from a skill-created stub.

**The inbox and the completion marker:**
- `_Unfiled Ideas/` is the inbox: *where* waiting notes live. Filing moves them out; an empty folder means everything is filed.
- The `bookmark` field says *whether* a note is done: `draft` (still being written — never file it) → `ready` (author marked it finished — file it). The author flips it; never flip it yourself.
- A note anywhere in the vault marked `ready` (or the legacy value `unfiled`) also counts, so a stub created outside the inbox isn't lost.

**Triggers** (match by meaning, not exact words):
- One note — "file this note" with the note attached or named. File it even if it's `draft` when the user explicitly asks, but mention that it was still marked draft.
- Sweep — "sweep unfiled notes", "file notes", "file uncategorized", etc.: every `ready` note. List `draft` notes in the inbox by name only ("2 drafts left untouched").
- Session-start reminder — if a hook reports ready notes at the start of a session, mention the count once and offer a sweep; don't start filing unprompted.

1. **Read the note.** If it lacks the routing sections (Why this is distinct / Anticipated direction / Conceptual territory), draft them from the note's own content and show them — don't invent beyond what the note supports. Never remove or shrink a developed note's other sections. Older notes in either legacy format (stub-only, or "The idea - Summary" headings) are valid; treat missing sections as not yet written, not as errors.
2. **Dedup.** Exact check by `canonical_id` and distinctive title (see "Dedup before creating"). If the idea already has a page, propose linking or merging instead of filing.
3. **Rank relevance.** Read the master index for each index's scope, then use semantic search to find the closest existing bookmarks. Semantic search is correct *here* — this is a relevance question. Resolving which file is canonical stays exact-match.
4. **Route** using the Routing section:
   - Fits one or more indices → propose ID, parent, and any "(also under …)" placements.
   - Worthy, no index fits → the note becomes `<PREFIX>-000`, the root stub of a new index; propose the prefix and register the index in the master index.
   - Not a topic idea → case 4a/4b; don't bookmark.
5. **One confirmation covers everything.** Present the full plan in one message — ID, new file name, destination folder, index entries, master-index change, links to be rewritten. Approval of that plan *is* approval of the rename and move; don't ask again per step. Never execute without it.
6. **Execute** (see "Rename and move mechanics" below): set `bookmark`, `canonical_id`, and `status: seed` only if the note has no status yet (never downgrade an existing status); rename to the index's naming convention (`<ID> <Title>.md`); move into the index's folder; add to the index; update the master index if needed. **If the note was confirmed by a classify table** (`confirmation_source: CT-…`), copy its current filename into `confirmation_row` before the rename: the artifact's roster keys on that name, and the rename would otherwise sever the link the validator checks.

### Incremental harvest from a conversation

When harvesting idea material from a conversation:
1. Find the session note whose `source` cites the conversation's transcript (`copilot/copilot-conversations/…`). Read its `harvested_through` timestamp.
2. Read the transcript **only after** that timestamp, matching its `[Timestamp: …]` lines. If there's no session note or no watermark, harvest the whole transcript and create the watermark.
3. Check each new item against existing notes: exact match on `canonical_id` and title (as in "Dedup before creating"), **and** the relevant index, for material that *refines* an already filed concept. Refinements extend the existing note (or add a revision callout); they don't create a near-duplicate.
4. File new ideas as usual (one confirmation covers the whole plan).
5. After filing, update `harvested_through` in the session note to the last message harvested. The watermark lives only there, never in memory or a second file.

Inside a live conversation this mainly prevents re-processing. The token savings come in a fresh session that reads only the transcript's tail.

### Moving a filed note to another index

When a filed note turns out to fit best elsewhere — noticed by the user, or flagged by the skill during routing or the anti-lock-in check:

1. **Propose the move** in one message: old ID → new ID, old → new file name and folder, entries to remove/add in each index, cross-references affected, links to be rewritten. Same single-confirmation rule as filing.
2. **On approval, execute:**
   - Assign the new ID in the destination index's convention; set `bookmark:` to it.
   - Add `moved_from: <old ID>` and the date to frontmatter; add the old ID and old file name to `aliases` so old links and old references still resolve.
   - **Keep `canonical_id` unchanged** — identity is stable across moves; only the bookmark ID and location change.
   - Remove the entry from the old index; add it to the new one. If anything in the old index depended on it, replace with a cross-reference to the new location rather than silently dropping it.
   - Renumbering: never renumber the *other* bookmarks in the old index. Leave the gap; a gap is honest, renumbering breaks every reference to the later items.
   - If the note had children (sub-items), move them with it and propose new IDs for them in the same plan.
3. Apply the rename and move mechanics below.

### Rename and move mechanics

Renames and moves done on disk bypass Obsidian's automatic link updating, so the skill must do that work itself:

1. Rename/move the file with a filesystem move (no copy-and-delete).
2. Find every link to the old name across the vault: `[[Old Name]]`, `[[Old Name|…]]`, `[[Old Name#…]]`. Rewrite them to the new name, preserving display text and heading anchors.
3. **Exclude historical records from rewriting:** conversation transcripts (e.g. `copilot/copilot-conversations/`) and imported archives (e.g. `Nexus Attachment Imports/`). They record what was true at the time; the alias added to the note keeps their links resolving.
4. Keep the old file name as an alias (filing and moving alike) as a safety net for links outside the vault.
5. Verify: re-resolve the note by `canonical_id` (exactly one match), and grep for any remaining links to the old name outside the excluded folders. Report the list of files changed.

## Locating the canonical index

This skill is written to be portable across accounts, so it deliberately does not hard-code a document path, URL, or folder location. Baking in a specific address would defeat portability and recreate the exact lock-in problem the index itself is meant to avoid: the moment the document moves, gets renamed, gets recreated, or ends up in a different project, a hardcoded reference breaks silently and nobody notices until it's wrong.

Instead, find it each time by a **recognizable identifying pattern**, not a fixed address:

1. **On claude.ai:** use the Artifact tool's list action and match by title (e.g., containing "Bookmark Index," or whatever name the user has established in this context).
2. **In a filesystem context (an Obsidian vault via Copilot or Claude Code):** the canonical document carries a unique marker in its own YAML frontmatter — a block of `key: value` pairs between two `---` lines at the very top of the file, e.g. `canonical_id: <a unique slug or generated id>`. Find it with an **exact** search (e.g. `grep -rl "canonical_id: <value>"`), not a title search and not a semantic/vector-similarity search, even if one is available in the environment. A semantic or vector-search tool answers "what content is relevant to this topic" with ranked, probabilistic matches — useful for searching across a large body of content, but not a reliable way to resolve the identity of one specific canonical document, where an exact, deterministic match is required. Keep these two jobs separate even when one tool happens to be capable of both.
3. Exactly one match → use it.
4. No match, or more than one plausible match (e.g., an old version alongside a newer one, or a missing/duplicated marker) → say so explicitly and ask the user which is canonical. Don't guess silently.
5. When creating a new canonical marker, choose a sufficiently distinctive value (not a generic word like "index") — the multiple-match check above is a safety net for collisions, not a substitute for a reasonably unique value in the first place.
6. Don't cache the resolved location in a separate memory system. The frontmatter marker (or, on claude.ai, the artifact itself) is the single source of truth; a second stored copy of the same pointer is itself a thing that can drift out of sync and shouldn't exist. Re-resolve each time the skill triggers — it's cheap, and it's what keeps the skill genuinely location-agnostic.

### Multiple indices: folder scope

More than one project/book folder may each have its own index, maintained by this same skill — not a separate skill per folder. Scope resolution to the relevant folder first (the folder does most of the disambiguation on its own), then apply identity-marker resolution within that scope, so a same-named index in a different folder is never mistaken for the one in play.

### Master index (index of indices)

Keep one master index that lists every bookmark index, identified by `canonical_id: master-bookmark-index`. It holds, for each index: a wikilink, its `canonical_id`, its ID prefix (e.g. `GSH-`), a one-line scope, and its status (live / import-only / planned). It is the lookup table the routing check uses to find "a different existing index."

- Resolve it like any canonical document: exact `canonical_id` match, ask on zero or multiple matches.
- When a new index is created, offer to register it in the master index in the same step.
- The master index lists indices only — never individual bookmarks. Each index remains the single source of truth for its own entries.

### Wikilinks and re-verification

Link to pages with real `[[wikilinks]]`, not descriptive text alone. Obsidian updates wikilinks automatically when a file is renamed from inside the app — but a rename or move performed directly on disk (e.g. by Claude Code) bypasses that mechanism, and links can go stale silently. Treat a linked page the same way the index itself is treated: re-resolve by its `canonical_id` rather than trusting a stored link blindly, especially after anything outside Obsidian's own UI has touched the file.

## Placement conventions

Decide which shape a new item takes by asking what its relationship is to what already exists:

- **New top-level number** (e.g. 003) — when a genuinely new root-level question emerges that isn't a direct descendant of an existing bookmark. It stands on its own, the way 001 (existential safety) and 002 (scalability of oversight) are independent of each other.

- **Lettered a/b sub-framing** — when two (or more) framings of the *same* question are in real tension, each a coherent alternative to the other, with neither clearly subordinate.
  *Worked example:* 001a (foundational-tradeoff framing) and 001b (extinction-level framing) are peers — both legitimate readings of "what does existential mean here," genuinely in tension, neither upstream of the other.

- **Tiered I/II/III (with a/b within each tier)** — when a bookmark's subtopics are *not* peers: some are upstream and would make the others moot if severe, some are operationally live regardless of how the upstream ones resolve, and some are institutional/meta (governance of the governance layer). Flat lettering would lose that upstream/downstream relationship, so use tiers instead.
  *Worked example:* 002 uses 002.I (structural defeaters — would make the rest "damage control, not solution" if severe), 002.II (operational gaps — live regardless), 002.III (institutional/meta — one level removed), each with internal a/b items.

- **Standalone "-premise" tag** — when there's a testable, load-bearing assumption that multiple sub-items quietly depend on. Keep it visible as its own tag rather than burying it as just another numbered item, specifically because its truth or falsity would change how much weight the dependent items deserve.
  *Worked example:* 002-premise — "verification is easier than generation" — several of 002's tiers depend on this holding, and it's periodically worth re-checking rather than assuming.

- **Deeper levels** — when a tier item itself branches, extend the same pattern one level down with numbers: `002.I.a.1`, `002.I.a.2`. Apply the same test at every level (peers in tension → letters; upstream/downstream → tiers; independent → numbers). If an item needs more than four levels, that's a signal it may deserve its own top-level bookmark or its own index — raise it rather than nesting further.

- **Not bookmark-worthy** — a clarifying question, a request for an example, or a tangent that resolves within a few exchanges usually doesn't need a number. Use judgment; not everything needs to be filed. Before deciding, run the routing check below — "not here" is not the same as "nowhere."

## Routing: right idea, wrong index

### Step 0: kind gate (applies to every note in the inbox)

Before any routing, read the note's frontmatter:

- **`kind_status` is not `confirmed`** (missing, `provisional`, or `kind` empty): do not file. Leave the note in `_Unfiled Ideas` and list it in the report as "awaiting kind confirmation". Never file a provisional note on a guess.
- **`kind_status: confirmed`**: route by `kind` using the table below. Only then apply the subject and routing steps that follow.

| `kind` | Destination index | Status |
|---|---|---|
| `ontology` | `_Harm Ontology Bookmark Index` — the **topic** index, which owns `HO-*` numbering across all releases | Exists: `01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md`. Pages live in `01_Harm_Ontology_Engine/Ontology Ideas/`. The `v0.03.01` index is an **iteration** index and is not a destination for new topic notes. |
| `book` | `_Book Development Bookmark Index` | Exists: `02_Book_Development/Book Ideas/` |
| `core-compass` | `_Core Compass Bookmark Index` | Exists: `00_Core_Compass/` at the vault root (promoted out of `02_Book_Development/Outlines_and_Structure/` on 2026-12-05). Prefix `CC-`, root page `CC-000 Core Compass Root`, 14 entries. |
| `method` | `_Method Bookmark Index` | Exists but empty: `00_Methods/`. Prefix unset — propose one with the first entry. |

A note whose kind has no index at all stays in `_Unfiled Ideas` and is reported as "waiting for index". It is not forced into a nearby index. An index that exists but has no prefix yet is usable: propose the prefix and the first entries together, and register the prefix in the master index in the same step.

Before placing a possible branch, ask *which* index it belongs to, not just *where* in the current one. Classify by **where the idea should end up**, not by what it's about:

1. **Fits the current index** — place it here per the conventions above.
2. **Fits a different existing index** — say so briefly, name that index (resolved via the master index and its `canonical_id`), and offer to add a stub there with `originated_in:` pointing back to the source conversation. Don't add a branch here.
3. **Worthy, but no index fits** — propose a new conversation and a new index, with this idea as its first entry, and offer to register it in the master index.
4. **Not a topic idea** — don't bookmark it in any index, even if it uses bookmark/index vocabulary. Then ask whether it changes *how we work*:
   - **a. Yes — a process or rule insight** (e.g. "why did you miss this?" yielding a better research rule): offer to record it where it governs behavior — `CLAUDE.md` / `.claude/rules/`, the relevant skill file, `Decisions_Log.md`, or memory.
   - **b. No — housekeeping or a quick clarification**: no record needed.

In every case, ask before writing to any index or rule file — especially one outside the current conversation. Keep the routing note to one short line per idea; don't repeat it.

## Index format (filesystem / Obsidian)

**File naming:** every index file — including the master index — starts with an underscore, `_<Name> Bookmark Index.md` (e.g. `_GSH Bookmark Index.md`, `_Master Bookmark Index.md`), so it sorts to the top of its folder in Obsidian's file explorer. Bookmark pages do not get the underscore; they keep the `<ID> <Title>.md` convention. When creating an index, add the name without the underscore as an alias so plain-name links still resolve.

Render the hierarchy so it's collapsible and every entry is a clickable `[[wikilink]]`:

- **Headings (H2/H3)** for major sections of the index (e.g. bookmarks, premises, cross-references).
- **Nested bullet lists** for the bookmark hierarchy itself — one indent level per taxonomy level. Each item: `[[page|ID — short title]]` followed by a one-line description. Obsidian folds nested list items natively, so each branch can be opened or closed.
- An item may appear under more than one parent when it genuinely depends on both (e.g. a case under two domains) — mark the secondary appearance with "(also under …)" so the duplication is visibly deliberate.
- **Do not use callouts or HTML `<details>`** for the hierarchy. Callouts nest poorly and reset their fold state; wikilinks inside HTML blocks generally don't render as links in Obsidian.

## The anti-lock-in check

Periodically — not on every turn, but when it's been a while or when a placement feels forced — ask explicitly whether the existing structure still holds, rather than waiting to be asked. This is the same correlated-error concern the taxonomy itself may be tracking (self-evaluation sharing structure with what it evaluates) applied reflexively to the indexing process: a taxonomy that only ever gets added to, never questioned, risks the same kind of quiet bias it may have been built to study.

## Cross-referencing

When a new or existing item has a real dependency on another (e.g., "if X turns out to be severe, it's a plausible path into the failure Y is concerned with"), say so explicitly in the index rather than leaving bookmarks as isolated silos. Connections between branches are often as important as the branches themselves.
