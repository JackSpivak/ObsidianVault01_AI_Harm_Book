---
name: perspective-scope-finder
description: Generates the scope of a perspective (council) for the harm ontology from a named domain and the member thinkers' Perspective lines. The domain generates a base scope from a general six-part frame; each member then contributes additions and sharpenings to every dimension (objects, roles, practices, departures). Exclusions come only from the domain's boundaries. Produces five scope dimensions, runs each pass as separate generations, and reports how many members contributed to each item. Use when a perspective needs a scope draft before it is compared with harm categories.
---

# Perspective scope finder

## Purpose

Find what a perspective covers, in specific terms, from two sources: the domain itself and the member thinkers. The output is a generated draft for author review. It is not evidence that a perspective recognises any harm, and it writes no `usesHarmCategory` link. Membership waits for HD30 (vetting of category definitions).

## Rationale: a general frame, with members as contributors

**The frame.** Every domain has six parts, and the scope should cover all of them:
1. **Subjects:** what the domain examines.
2. **Actors:** who acts in the domain.
3. **Operations:** what is done to the subjects.
4. **Outputs:** what the domain produces (verdicts, fixes, predictions, remedies).
5. **Departures:** what the domain itself treats as a breach, failure or error from its normal case, in its own terms.
6. **Boundaries:** what the domain excludes.

Parts 1 to 4 become objects, roles and practices. Part 5 becomes departures, the dimension that was missing before. Part 6 becomes exclusions.

**The domain generates the base.** The domain definition, applied through the frame, produces the first scope. Nothing about a member is needed to get a domain's base scope.

**The members contribute.** Each member's Perspective line is a source of content, not a test. A member can:
- **add** an item to any dimension that the domain generation missed, if its line implies one for this domain;
- **sharpen** an existing item, by naming a kind within it or distinguishing it from a neighbour.

A member cannot remove an item, and cannot put an item outside scope. Members may leave a dimension alone if their line has nothing to add there. Silence from a member is not evidence against an item.

**Why members contribute in separate generations.** Each member's contribution is generated separately, so no member's wording shapes another's. A single generation over all members lets the strongest voice dominate.

**Why exclusions come only from the domain.** A member's line is not a boundary of the domain. Exclusions are the domain's own boundaries, from frame part 6.

## Inputs

**Required**
1. **Perspective name.**
2. **Domain name and definition:** one or two sentences, written by the author. It names the domain as a practice, with the people in it and what they do. It describes the normal case. It does not list departures; the frame asks for those.
3. **Members:** at least two. For each, the thinker's name, a short label, and a Perspective line copied verbatim, with its source.

**Optional**
4. **Run count** (default 3).

Every run gets the same inputs, stated explicitly. The skill carries no context between runs.

## Intake

Copy the blank template `intakes/_TEMPLATE.md` (in this skill folder), fill it in for one perspective, and save it as `intakes/<perspective>.md`. The skill reads that intake and nothing else from the vault.

## Invocation

Say: **"Run perspective-scope-finder on the intake below."** Then paste the filled template, or name the intake file. If a required field is missing, the skill stops and asks for it.

## Procedure

Each pass and each contribution is a **separate generation**. Where the environment allows, each is a separate subagent with the same inputs.

**Step 0. Check inputs.** Stop if the domain definition names a thinker, or if any member line is missing its source.

**Step 1. Frame answers.** From the domain definition alone, answer the six frame questions in the domain's own terms, and record them.

**Step 2. Domain base scope (pass 1).** From the domain definition and the frame answers only. No member lines in the input.
- Objects: 10 or more, each central or supporting.
- Roles: each central or supporting.
- Practices: exactly 6, each "Verb [object, role or departure]".
- Departures: the general departures from frame part 5, and one level down (sub-departures), each with a one-line definition in the domain's vocabulary.
- Exclusions: from frame part 6.
- No person, school or council names. No v1 harm category names.

Run the domain base scope `run count` times. Merge the runs (Step 3).

**Step 3. Merge (domain runs).** Items from the separate domain runs that mean the same thing are merged into one item, with variant names kept as aliases. Merge by meaning. Record each merge. Items that appear in only one run are kept and marked "single-run". No item is dropped here.

**Step 4. Member contributions.** For each member, one separate generation, given the merged domain base scope and that member's line only. The member:
- **adds** items to any dimension, if its line implies one for this domain, with the quoted phrase that supports it;
- **sharpens** items from the base, naming the kind or distinction it adds, with the quoted phrase;
- **leaves a dimension alone** if its line has nothing to add there.

Members do not remove items and do not set exclusions. Each contribution names the member, the dimension, and the phrase.

**Step 5. Merge contributions.** All additions and sharpenings are unioned into the scope. An addition that duplicates a base item is merged into it, and the merge is recorded. Nothing is dropped.

**Step 6. Contribution count.** For each item, count:
- the number of members who contributed to it (0 to the member total);
- whether the contribution recurred when the member's generation was run again (run the contribution step `run count` times for each member if the environment allows it).

**Step 6a. Scope line (generated from the lists, never by hand).** After the lists are final, a separate generation writes the scope line from the final lists only. It is given the lists and nothing else.
- It must cover every dimension: subjects (objects), actors (roles), operations (practices), departures (general departures and their named sub-departures, such as offence, felony and misdemeanour), and exclusions.
- Length: no fixed limit. The line is a readable index over the lists and must not drop any item to save length. It may be one paragraph per dimension, and should be as long as coverage requires.
- Grouping is allowed: an item may be covered by a group label (for example "wrongs of commission and omission") provided the group label is listed with the IDs it covers.
- The line is a draft. The author may edit it, and the edit is recorded.

**Step 6b. Scope line check (ID-based).** Every item ID in the lists must appear in the line, either named or under a group label that covers it. Any ID not covered is reported as a coverage failure, and Step 6a is repeated for that dimension. General departures and exclusions are checked the same way. Grouping is never a failure in itself; only a missing ID is.

## Status (replaces the earlier tiers)

- **Domain-only:** the item came from the domain base scope and no member contributed to it. It stays in scope.
- **Member-supported:** one or more members contributed to it.
- **Multi-member:** two or more members contributed to it.
- **Stable:** a member contribution recurred across runs.
- **Single-run:** the item appeared in only one run of any step. It stays in scope and is flagged.

No item is removed for having no member contribution. Status shows how well-supported an item is across members, not whether it is in scope.

## What the status does and does not show

Both the domain base scope and the member contributions come from the same model. Member support shows that a member's line, read by the model, implies an item. It is not independent evidence that the perspective recognises the item, and it is not expert judgment. The review-text check and HD30 come later.

## Output

Report in this order, in markdown:

**A. Scope line (generated).** One sentence drawing on the lists.

**B. Frame answers (Step 1).**

**C. Scope lists.** Five lists, each with IDs and weights:
- Objects (subjects).
- Roles (actors).
- Practices, with a note on stability.
- Departures, with sub-departures under each general departure and a definition in the domain's terms.
- Exclusions (from the domain's boundaries only).

Each item shows its source: domain, or the member(s) who contributed, with the quoted phrase.

**D. Merge log.** Each merge decision in one line.

**E. Status.** For each item: domain-only, member-supported or multi-member; stable or single-run.

**F. Run notes.** Anything that did not fit, and the independence caveat if one applies.

Every item is marked "generated". Nothing is written to the vault unless the author asks for an output file.

## Output location

Save each run's output to `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Perspective_Scopes/<perspective> scope (run YYYY-MM-DD).md`, with the intake's path in the front matter.

## Guardrails

- No v1 harm category names in any scope item.
- No thinker names inside scope items. Names appear only as contribution sources.
- Members add and sharpen; they never remove items or set exclusions.
- Every item marked "generated" until the author reviews it.
- No `usesHarmCategory` link is written. HD30 applies.
- Do not read or edit vault files during a run, except the skill file and the intake.

## Changes in this revision

- Members moved from a test (pass 2 filter) to a content source (Step 4 contributions).
- Items with no member support stay in scope, marked domain-only.
- Exclusions come from the domain's boundaries only.
- Status replaces the earlier tiers: domain-only, member-supported, multi-member, stable, single-run.
