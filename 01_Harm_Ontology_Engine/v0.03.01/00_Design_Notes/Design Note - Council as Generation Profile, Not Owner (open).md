---
fileClass: DesignIdea
type: design-idea
status: developing
# seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded
# "decided" is set only after the Decisions_Log row exists, then frozen.
decision_ref:
# [[Decisions_Log|<date> <short title>]], filled only when status is decided
bookmark: draft
canonical_id: ho-di-council-generation-profile-not-owner
territory: new
revisits:
tags: [harm-ontology, design-idea, hub-and-spoke, council, provenance, perspective, vocabulary]
aliases: [Council Generation Profile, Council Not Owner]
created: 2026-12-14
---

# Design Note: Council as Generation Profile, Not Owner (open)

## Why this is distinct
- [[Handoff - Hub and Spoke Tradition Vocabulary]] states "Council = producer; `PerspectiveType` = holder" and lists "Answer the council question in one line for the ledger" as pending work, but does not record the full argument.
- [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]] defines the council/pipeline method, but not the ontology boundary (what a council may/may not be in the model).
- [[HO-II.d.3 Hub and Spoke Pattern]] and catalog notes discuss hubs/spokes/catalogs but not the authority/provenance mistake of making a fictional council an owner.

This note harvests the argument from [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701|agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701]] (2026-12-07).

## Anticipated direction
- Do not model a `Council` as owner/holder/asserter of a harm-category catalog. Anchor catalog home to `PerspectiveType` (see [[Design Note - Catalog Attachment and Category Identity - Origin Home Use (open)]]).
- Treat the council as a named generation procedure/profile (perspective principles + stylistic rules + roster + round/saturation structure) used in provenance, not as an ontological subject that owns vocabulary.
- Record generation provenance with real agents and real artifacts: who ran it (author/model), when, what profile was used, what sources were cited, and what saturation/review state was reached.
- Prevent "unmarked fiction in a position reserved for real agents" by SHACL/range constraints and by provenance conventions.

## Conceptual territory
- `Council` is currently typed as `dul:Collection` ("a collection of founders or key thinkers") in [[Harm Ontology v0.03.01 Draft Model]]; it is not in the Agent branch. A collection does not act.
- The councils in this project are generative fictional devices/procedures used to produce perspective-consistent, evidence-grounded, comprehensive candidate catalogs. They are useful as method, dangerous as unmarked authority.
- Existing warning sign (from the conversation): `assertedBy` in [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] mixes `Legal Council` and `Claude Opus 5.5 (this session)` in one field — a method profile and a real model agent treated as interchangeable. The note itself discounts the resulting convergence evidence.
- The 2026-11-18 toy-case work shows fiction can be used safely when marked; the failure mode is unmarked fiction carrying evidential/ownership roles.

## The choice
<!-- the open question, in plain words -->
When a fictional council is used to generate a perspective vocabulary, what is the council in the ontology/provenance model: an owner, an agent, or a generation profile?

## Options considered
1. **Council owns/produces the catalog** (`Council producesVocabulary Scheme`, or council as holder/asserter). Rejected: category error (collection, not agent), collapses fiction into authority, and makes evidence chains terminate in a non-existent body.
2. **Council = perspective (collapse).** Rejected: true of rule content, false of mode of existence. Ownership/holding follows existence/body, not content. Collapsing them would blur `PerspectiveType` (intersubjective frame) with a prompt-time fictional device and would reintroduce holder/identity confusion.
3. **Council = named generation profile (recommended).** Council names a reproducible generation procedure (perspective principles + stylistic rules + roster + round structure). The catalog is *for* a `PerspectiveType`; generation is *by* real agents using that profile; evidence terminates in cited documents.

## Summary
- The council's content may encode a perspective, but content identity does not grant ownership. Ownership/agency is an existence relation.
- Making a fictional council an owner/asserter creates three integrity failures:
  1. **Holder confusion** — queries for who held/asserted return a fiction beside real agents.
  2. **Evidence laundering** — citations appear to be warranted by a body that does not exist.
  3. **Version opacity** — a dated generated artifact is attributed to a timeless perspective, erasing the generation/specification context.
- The catalog needs (a) a frame it is for (`PerspectiveType`), (b) an evidence chain ending in documents, and (c) generation provenance (real agent(s), method/profile, time/saturation). A fiction can appear only as (c)'s profile, visibly marked.

## Original wording
- **Full source text (verbatim):** [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701|Copilot agent conversation, 2026-12-07 13:47:01]] (`copilot/copilot-conversations/agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701.md`, sessionId `ses_daea5d488ffemcw4rgQ6CS1i2d`). The note above is a harvest/summary; the conversation file is the preserved verbatim record.

Selected verbatim excerpts (from source):
- Author (2026-12-07): "so here is a tension in my view of the world that possibly breaks the integrity of the ontology itself.
the councils are all fictitious. they are generative fictional devices used procedurally to artificially operate from a set of perspectival principles and stylistic rules to generate a
0. classified catalog of harm types that would be
1. consistent with the membership, tradition and literature of the \"council's\" perspectival focus
2. historically and academically grounded in cited evidence
3. comprehensive - iteratively assembled with a residual sequential value added endpoint"
- Author (2026-12-07): "any claim that a council owns or produces a catalog of harms would be identical with saying that a perspective owns or produces the catalog because the fictitious council is simply a name for the perspectival and stylistic rules around which it is constructed"

## Real-world examples
- Legal council vocabulary run: the "Legal Council" names a procedure for generating legal-perspective harm categories; the real attributable actors are the human author and the model run(s), while the legal tradition is the perspective frame and cited legal sources are the evidence base.
- Vocabulary crosswalk `assertedBy` field currently mixes a fictional/method label (`Legal Council`) with a real agent (`Claude Opus 5.5 (this session)`) — illustrating the holder/agent confusion.

## Why it matters to the book
- The book relies on multi-perspectival harm catalogs as evidence-bearing artifacts. If fictional generation devices are modeled as owners or authorities, the project undermines its own evidential posture: readers cannot tell which claims come from cited traditions/sources and which are procedural fictions.

## Open questions
- **Ledger decision.** Log the one-line rule: "Council is a generation profile, never an owner/holder/asserter."
- **Provenance shape.** Represent generation as `prov:wasGeneratedBy` activity with `prov:wasAttributedTo` real agent(s), `prov:used` source documents, and a `usedProfile`/method link to the council profile record.
- **Where the profile lives.** Method note in `00_Methods/`, pipeline artifacts, and/or a lightweight ontology class for generation profiles? (Do not place it in Agent ranges.)
- **Range constraints.** Exclude `Council` from holder/agent/assertion ranges (`heldBy`, `assertedBy`, etc.); require real agents for attribution.
- **Naming hygiene.** Replace mixed `assertedBy` values with separate fields (e.g., method/profile vs attributable agent vs source).

## Implementation
<!-- build state and what is pending; leave empty until decided -->
- 

## Development notes
<!-- dated entries appended over time; earlier entries are not edited -->
### 2026-12-14 — Harvested from 2026-12-07 conversation (Copilot, opencode/big-pickle)
- Created by harvesting [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701|agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701]]. The argument is condensed; original wording preserved.
- The session note [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]] had already flagged this as a candidate for its own idea/method note ("generation profile" and "three edges of basis").
- No decision logged here; this remains open until a `Decisions_Log` row is added.

## Follow-on notes
- 

## Related
- [[Design Note - Catalog Attachment and Category Identity - Origin Home Use (open)]]
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]]
- [[Harm Ontology v0.03.01 Draft Model]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]]
- [[HO-II.d.3 Hub and Spoke Pattern]]
- [[Decisions_Log]]
- [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701]]
