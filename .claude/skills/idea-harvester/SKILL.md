---
name: idea-harvester
metadata:
  version: "1.0"
  description: >-
    Harvests ideas, design decisions, and core compass notes from transcripts (live or archived) or raw braindumps, ensuring verbatim preservation, exact/semantic dedup, grouping, and structured filing via the bookmark-index-maintainer skill.
---

# Idea Harvester

A unified harvesting skill supporting two primary modes of input: transcripts (Mode T) and braindumps (Mode B).

## Modes and Triggers

- **Mode T (Transcript):** triggered by "harvest" with an archived transcript file/path, or in an active chat session.
- **Mode B (Braindump):** triggered by "braindump", pasted raw text, or a Braindump resource note.

When the user says "harvest" alone without context, present the three options (live chat, archived transcript, braindump) with a context-suggested tag.

## Core Pipeline

1. **Capture & Source Resolution:** resolve path, check if already harvested (via `harvested_through` or `harvested_to`). If already harvested, refuse and ask for confirmation to re-run.
2. **Grouping & Type Tagging:** group raw text or transcript blocks into topics. Tag each as idea, design decision, core compass, or not-a-topic.
3. **Dedup & Validation:** 
   - Exact match on `canonical_id` and title. Refinements extend existing notes.
   - Semantic pass flags near-duplicates for user decision. Never auto-merges.
4. **Plan & Confirmation:** present grouped items, dedup results, and proposed note stubs in one confirmation message.
5. **Stub Creation & Filing:** create stubs in `_Unfiled Ideas/` with `bookmark: draft` using the correct template (`Idea`, `DesignDecision`, or `CoreCompass`), then invoke `bookmark-index-maintainer` to file and index.
6. **Watermark Update:** update `harvested_through` timestamp (Mode T) or `harvested_to` list (Mode B).
