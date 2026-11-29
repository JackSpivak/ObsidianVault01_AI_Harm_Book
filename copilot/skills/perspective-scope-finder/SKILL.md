---
name: perspective-scope-finder
description: Drafts the scope of a new perspective (council) for the harm ontology as four dimensions (objects, roles, practices, exclusions) from a named domain and the member thinkers' Perspective lines. Links each required item to those lines, runs each pass as separate generations, and tiers the links by stability. Use when a perspective needs a scope draft before it is compared with harm categories.
---

# Perspective scope finder

## Purpose

Find what a perspective covers, in specific terms, and show how strongly its own member lines support each item. The output is a generated draft for author review. It is not evidence that a perspective recognises any harm, and it writes no `usesHarmCategory` link. Membership waits for HD30 (vetting of category definitions).

## Rationale: what "scope" means here

A perspective's scope is what it examines, who acts within it, what it does, and what it leaves out. Four distinct things need discovering, each answering a different question:

1. **Objects:** what does this perspective examine? The things it treats as subject matter (rules, decisions, mechanisms, minds).
2. **Roles:** who acts within it? The people or parties who do the work (advocates, judges, designers, observers).
3. **Practices:** what does the perspective do to those objects and roles? Verbs applied to an object or role.
4. **Exclusions:** what does it not examine? Named boundaries, so the scope has an edge.

Why four and not fewer:
- **Objects alone** gave abstract scopes ("rules, institutions and decisions") and missed the people who do the work. Advocacy, defence, prosecution and legal opinion were absent from the Legal scope until roles became a separate dimension.
- **Practices** need objects and roles, because a practice needs something to act on. Early practices drifted into thinker methods ("Outcome prediction (Holmes)") when the Perspective lines were in the same prompt. So practices are generated after objects and roles, from the domain description alone.
- **Exclusions** give the scope an edge. Without them every perspective recognises almost everything. They are fixed where possible, so results compare across runs.

Why harm-type language is banned in scope: scope describes what a perspective examines, not which harms it names. Harm types belong to the category vocabulary and are tested against scope later.

## Inputs

**Required**
1. **Perspective name.**
2. **Domain name and definition:** the conceptual domain to harvest scope from, in one or two sentences, written by the author. It names the domain as a practice, the people in it and what they do, with no thinker named.
3. **Members:** at least two. For each, the thinker's name, a short label, and a Perspective line copied verbatim, with its source (for example, `Claude_philosophers.md`, Council 2). A perspective that is not in `Claude_philosophers.md` can be used if the author supplies the lines and their source.

**Optional**
4. **Approved required lists** (objects, roles, excluded items). If absent, Step 1 proposes them for author review before any run.
5. **Domain-specific required practices** (for example, advocacy or defence work for a legal domain). Stated by the author; not assumed.
6. **Run count** (default 3).

Every run must receive the same inputs, stated explicitly. The skill carries no context between runs.

## Intake

The author copies the blank template `intakes/_TEMPLATE.md` (in this skill folder), fills it in for one perspective, and saves the filled copy as `intakes/<perspective>.md`. The skill reads that intake and nothing else from the vault.

## Invocation

Say: **"Run perspective-scope-finder on the intake below."** Then paste the filled template. If a required field is missing, the skill stops and asks for it rather than guessing.

## Procedure

Each pass and each run is a **separate generation**. In an environment that supports it, each run is a separate subagent with the same inputs. If a single session must be used, the report must say so, and the stability figures are labelled "internal consistency, not independent replication".

**Step 0. Check inputs.** Stop if the domain definition names a thinker, or if any member line is missing its source.

**Step 1. Required lists.** If the author has not approved lists, propose required objects (6 to 8), roles (4 to 6) and excluded items (3) from the member lines and general knowledge. Each item has a one-line reason tied to a line. Mark them "proposed". Stop for author approval before Step 2.

**Step 2. Pass 1 (generation).** From the domain definition and the approved lists only. No member lines in the input.
- Total objects = the number of required objects plus 1, and never fewer than 10. Each is marked central or supporting. (Legal has 11 required objects, so its total is 12.)
- Exactly the required roles, each marked central or supporting, plus any author-stated practice roles.
- Exactly 6 practices, each "Verb [object or role]", with IDs. Include any author-stated required practice types.
- Excluded items copied exactly from the approved list.
- No person, school or council names. No harm or harm-type descriptions.

**Step 3. Pass 2 (linking).** Required objects and roles only, linked to the member lines verbatim. For each item: the line(s) it extends (ID and member name), a quoted phrase under 15 words, and a strength.
- **Direct:** the line names the object or role, or its act, in its own words.
- **Indirect:** the line's principle bears on it without naming it.
- **None:** no line bears on it.

Additional objects from Step 2 are also linked, and tiered in the same way, so that nothing generated is left without a status. They are marked "additional" in the table. Practices are linked in a separate table, with the same strength rule, so their verb variation does not hide the object-level result.

**Step 4. Stability.** Keep a link only if it appears in at least two of the runs. Report each item's stability as x/N. A required item missing from any run of Step 2 is flagged, not dropped.

**Step 5. Tiers.**
- **Core:** a stable direct link from one line, plus a stable indirect link from a different line.
- **Single-line direct:** a stable direct link from one line only.
- **Supporting:** stable indirect links only.
- **Unsupported:** no stable link in two or more runs. Kept in scope and flagged as a gap: the member lines do not reach the item. This does not mean the item is outside the domain.

Required items stay in scope in every tier.

## Output

Report in this order, in markdown, nothing else:

**A. Summary.** Perspective, domain, number of members, runs and how they were generated (separate subagents, or a single session with the caveat).

**B. Pass 1 stability.** Each required object and role, and how many runs contained it (x/N). Any missing required item.

**C. Pass 2 object and role table.** Columns: item, dimension (object, role, or additional), linked line(s) with member names, quoted phrase, strength, stability (x/N), tier.

**D. Pass 2 practice table.** Same columns. Practices are tiered, but with a note that verb variation makes practice-level tiers less reliable.

**E. Gaps.** Unsupported items listed with the reason (no stable link, and which runs lacked one).

**F. Run notes.** Anything in the skill that did not fit this domain, and the independence caveat if one applies.

Every item is marked "generated". Nothing is written to the vault unless the author asks for a draft file.

## What the tiers show and do not show

Both the scope items and the links come from the same model. A tier shows how consistently the model connects its own items to the member lines. It is not independent evidence that the perspective recognises the item, and it is not expert judgment. The review-text check and HD30 are separate steps that come later.

## Guardrails

- No harm or harm-type language in any scope item.
- No thinker names inside scope items. Names appear only in the link column.
- Every item marked "generated" until the author reviews it.
- Required lists are proposals until the author approves them.
- No `usesHarmCategory` link is written. HD30 applies.
- Do not read or edit vault files during a run, except the skill file itself.

## Changes in this revision (for the record)

- Independence: runs are separate generations, or the caveat is stated.
- Practices: reported in their own table, with the tier rule and a reliability note.
- Additional objects: linked and tiered, not dropped.
- Practice requirements: domain-specific, supplied by the author, not assumed as general rules.

## Worked example

Legal Theory and Jurisprudence. Without a roles dimension, advocacy, defence, prosecution and legal opinion were missing from every run. With roles as a fourth dimension and the required list, all of them appeared in every run.
