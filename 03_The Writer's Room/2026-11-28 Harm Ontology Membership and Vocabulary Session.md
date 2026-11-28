---
type: session
date: 2026-11-28
tags: [harm-ontology, session, vocabulary, membership]
---

# 2026-11-28 Harm Ontology Membership and Vocabulary Session

Session note. Decisions are in [[Decisions_Log]] and are not repeated in full here. Open work is in [[Harm Ontology v0.03.1 Draft Model]], [[Design Note - Perspectives, Disciplines, Traditions and Agency (open)]] and the ledger [[Harm Ontology v3.1 — Feature Roadmap and Change Ledger]].

## Decided this session (logged, 2026-11-28)

- **Directional object property names.** Object property names must show their direction. `usesHarmCategory` (PerspectiveType → PerspectivalHarmCategory) replaces the direction-agnostic `usesCategory` and `hasCategory`.
- **Single membership record.** `usesHarmCategory` is the only stored membership. `skos:inScheme` is generated from it and never hand-edited. A SHACL check fails validation on any mismatch in either direction (stale or orphan). The check reports; rebuilding repairs.
- **Naming corrections.** The category class is `PerspectivalHarmCategory`, not `PerspectiveHarmCategory`, corrected across the draft model.
- **Placement and procedure decisions** (S26 and S28), from earlier in the session. See the log.

## Settled in principle, build still open

- Build design for the generator and staleness check is drafted in section 9 of the design note. Building it and testing it in practice are separate open items (section 10).

## Not decided

- Whether `hasHarmCategory` should exist as an alias of `usesHarmCategory`.
- Whether an `owl:inverseOf` property is wanted for the reverse direction.
- The per-scheme wording problem: one concept can carry one `skos:prefLabel` per language, so a category seen differently by two councils needs a shared concept with per-perspective notes, or a hub with spokes.
- `heldBy` (S15), `usedBy` against `practisedIn` (S16), S21, S22 and S25. The domains and ranges of these relations conflict in the skeleton schema.

## Vocabulary work: step 3 (restart)

- The earlier partition of the 31 v1 categories was assigned from labels and council rosters, not from the reviews. It is not evidence. Its experiential row was revised after checking the Classical review (`effectOnHolder`, criterion of truth); the Legal review does not support an experiential category.
- Step 3 restarts with multi-membership: one category may sit in several schemes, each with an evidence level. The method is in the handoff for the next session: read each of the seven reviews in full, extract harm-relevant concepts, match by definition rather than name, then build a 31 × 7 matrix before proposing any links.
- Matching levels: direct, partial, none. Concepts in the reviews that match no v1 category are candidate gaps.

## Rename

- The draft tree note is being renamed to **Harm Ontology v0.03.1 Draft Model** (author, in Obsidian). Links are updated by Obsidian. Old chat logs keep the old name as a historical record.

## Next session

1. Read the handoff in full, then the files it lists.
2. Restart step 3 with the multi-membership matrix, using subagents for the reviews if cost matters.
3. Confirm each proposed `usesHarmCategory` link before writing it.
4. Only then run the gap analysis skill again, with all three inputs stated explicitly.
