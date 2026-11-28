---
type: design-note
status: draft
tags: [harm-ontology, design-note, perspectives, agency]
---

# Design Note: Perspectives, Disciplines, Traditions and Agency (open)

Status: **Draft.** Nothing in this note is a settled decision unless it links to an entry in [[Decisions_Log]]. Items marked *Proposal* are candidates from discussion and have not been logged. Items marked *Open* are unresolved. This note collects them in one place so that later work can resolve them without re-reading earlier chats.

Related notes: [[Proposed Class Tree and DUL Alignment]], [[Harm Ontology v3.1 - Skeleton Schema (proposed)]], [[Harm Ontology v3.1 — Feature Roadmap and Change Ledger]], [[Classes and Concepts - How Elements Are Represented]].

## 1. Glossary (working meanings)

- **Tradition**: a holder that contains perspectives over time, and passes them on (lineage, transmission). Not an individual of `PerspectiveType` (2026-11-17, revised 2026-11-26).
- **PerspectiveType** (also "lens"): a frame of standards, scope and defaults. First-class, whether or not anyone holds it (2026-11-17).
- **PerspectiveSpecification**: the snapshot of a PerspectiveType used in one assessment (2026-11-17).
- **Council**: a set of founders or key thinkers whose views define one version of a perspective. Councils are provenance and version markers, not the perspectives themselves (2026-11-17, Proposed Class Tree).
- **Discipline**: a field of knowledge and practice. In the vocabulary layer it is a concept scheme. In the model it is an open question (S21, S22). Its status as a social agent is proposed in section 4.
- **Agent**: an agentive object, physical or social (DUL). Agency is a status that can be contested and assessed (Proposed Class Tree).

## 2. Settled decisions this note depends on

| Decision | Date | Log entry | Effect here |
|---|---|---|---|
| Perspective split into PerspectiveType and PerspectiveSpecification | 2026-11-17 | [[Decisions_Log]] | Perspectives are individuals; traditions are not |
| Tradition holds perspectives over time via optional relations | 2026-11-17 (revised 2026-11-26) | [[Decisions_Log]] | Basis for the tradition relations in section 3 |
| Vocabulary and concept schemes are not DUL classes; catalogs are per source perspective | 2026-11-21 and 2026-11-26 | [[Decisions_Log]]; [[Classes and Concepts - How Elements Are Represented]] | The seven council schemes do not depend on the discipline question |
| `PerspectivalHarmCategory` is the category class (name corrected 2026-11-28) | 2026-11-28 | Proposed Class Tree | Categories are concepts held through a perspective |
| `PerspectiveType usesHarmCategory PerspectivalHarmCategory` | 2026-11-28 | [[Decisions_Log]] | The only perspective-to-category link; domain is always the perspective |
| Object property names must show their direction | 2026-11-28 | [[Decisions_Log]] | Applies to every relation in this note |
| `assessedFromPerspective` links each assessment to its perspective specification | 2026-11-28 | [[Decisions_Log]] | Any assessment, including adjudication, is tied to a lens |
| Procedure ownership: `issuedBy`, `hasEnforcementAuthority`, optional `adoptedBy`; procedures are not linked to a PerspectiveType | 2026-11-28 | [[Decisions_Log]] | Discipline codes attach through their issuer, not their lens |
| `Regulator` is a role; `RegulatoryInstitution` is the class; named bodies are instances | 2026-11-25 | [[Decisions_Log]] | Basis for discipline-created regulators |
| Shallow agency tree; collectiveness is an open property `unitySource`; holder is `unityLocus` | 2026-11-25 | [[Decisions_Log]] | Basis for collective agency |
| DUL is referenced by IRI for testing only | 2026-11-25 | [[Decisions_Log]] | `SocialAgent`, `Agent` and `Norm` alignments are provisional |

## 3. Perspectives, traditions and agents (Proposal)

Three statements from discussion, with candidate relations. None is logged.

1. **A tradition holds multiple related but diverging perspectives over time.**
   - *Proposal:* `Tradition hasPerspective PerspectiveType`, time-indexed.
   - *Open:* divergence between sibling perspectives of one tradition may be a relation between PerspectiveType individuals (for example `divergesFrom`), or a Council-based version. Not decided.
2. **A discipline is a body of practitioners with subdisciplines aligned to one or more perspectives.**
   - *Proposal:* `Discipline subdisciplineOf Discipline`; `Discipline alignedWith PerspectiveType`. The skeleton already has `characteristicPerspective` (Discipline → PerspectiveType). Reuse or rename is open.
   - *Open:* whether `alignedWith` and `characteristicPerspective` are the same relation.
3. **An agent may hold several perspectives, from any of several traditions it belongs to.**
   - *Proposal:* `Agent memberOf Tradition` (or `memberOf Discipline`), with the agent's perspectives derived through `hasPerspective`, not asserted directly.
   - *Consequence:* an assessment by such an agent must say which perspective applies. `assessedFromPerspective` already requires this.
   - *Open:* whether `heldBy` is needed for individuals at all once `memberOf` and `hasPerspective` exist.

## 4. Disciplines as agents (Proposal)

Disciplines may act as agents: they create regulatory bodies for themselves and for their practice, certify member agents, and adjudicate whether practitioners conform to their codes, training requirements and guidelines.

- *Proposal:* `Discipline establishes RegulatoryInstitution`. Institutions are instances or subclasses of `RegulatoryInstitution` (2026-11-25).
- *Proposal:* `RegulatoryInstitution grantsCertification Certification`, with `Certification` as its own object (identity, scope, validity dates, possible revocation). This follows the object-or-data rule (2026-11-28). `Certification certifiesAgent Agent` (the names are proposals, not decided).
- *Proposal:* codes, guidelines and training requirements are `Norm`s (DUL) and are carried by an `AssessmentProcedure`, with `issuedBy` the discipline or its institution, and `hasEnforcementAuthority` the body that can act on a breach.
- *Proposal:* an adjudication of a practitioner is an `Assessment` under that procedure, linked by `assessedFromPerspective` to the perspective applied, and by the procedure to the code applied.
- *Open:* whether a discipline is a `SocialAgent`, an `Institution`, or a `CollectiveAgent`. Whether its unity has `unitySource` values such as norms and commandAndControl. Whether `Discipline` is an individual or a class.
- *Open:* **self-regulation.** One discipline can be both regulator and regulated. The model allows this, since Regulator is a role. The conflict of interest should be an assessable feature, not hidden. Not decided.
- *Open:* **code and lens can differ.** A discipline's code (its `AssessmentProcedure`) and the perspective its members use are separate links. A case where they diverge should be tested, not assumed away.

## 5. Open items and their blockers (from the ledger)

| Item | Question | Blocked by | Note |
|---|---|---|---|
| S15 `heldBy` | Who holds a perspective: discipline, collective agent, or individual? | S22, S25 | Section 3 proposes `memberOf` and `hasPerspective` as an alternative for individuals |
| S16 `usedBy` vs `practisedIn` | One relation or two? | S9 | `practisedIn` has a Discipline domain, so it depends on disciplines being represented |
| S21 Scope | Are disciplines and traditions things in the model? | none | Deferred 2026-11-26. Catalogs do not depend on it |
| S22 | Do disciplines or communities of practitioners hold perspectives? | none | Section 4 partly answers it: disciplines act through institutions and procedures |
| S25 | Overlap and naming test in Protégé | none | Not run. Needed before logging S8 to S20 |
| S9 | `fieldOfApplication` gets a target class | S25 | Blocks S16 |
| S1 (CP-01) | Discipline-enabled assessments | S26 (now settled, S28 logging pending) | Shows where a discipline's assessments attach |

## 6. Domains and ranges as currently written (conflicting)

The skeleton schema gives `heldBy` three different domains. These must be reconciled before S15 can be settled.

- `PerspectiveType heldBy Discipline` (PerspectiveType branch)
- `Discipline heldBy Agent` (community of practitioners, Discipline branch)
- Open 2: `CollectiveAgent` linked to a PerspectiveType as holder

The 2026-11-17 decision runs the other way: the tradition holds the perspective, through `hasPerspective`. The domain of each relation needs to be fixed first.

`usedBy` is written as `PerspectiveType usedBy Agent`. Under the directional commitment the domain is correct but the name does not show it. An active form may be needed if S16 chooses it.

## 7. Points to test, not assume

- Self-regulation as a recorded conflict (section 4).
- A discipline's code diverging from the perspective its members apply (section 4).
- Agents belonging to several traditions, and which perspective applies to an assessment (section 3).
- Collective agency: unity, locus and whether a discipline's unity comes from norms, command, or both.
- Whether disciplines should be modelled as individuals or classes (S21).
- Whether Council versions can express divergence within a tradition without a separate relation.

## 8. Next steps (not yet agreed)

1. Confirm the directional names in sections 3 and 4, then log them as decisions one by one.
2. Resolve the `heldBy` domain conflict (section 6) before S15.
3. Run the S25 naming test before logging S8 to S20.
4. Decide S21 when a case requires disciplines or traditions as things in the model.

## 9. Build and staleness check: design (Draft)

Governed by the 2026-11-28 decision on the single membership record in [[Decisions_Log]]. This section is design only. It says what the build should do. Nothing here is built yet.

### 9.1 Single record and generated view
- **Source (stored):** `PerspectiveType usesHarmCategory PerspectivalHarmCategory`, in the ontology file.
- **Derived (generated):** `<category> skos:inScheme <scheme>`, one triple for each usage, where the scheme is the perspective's vocabulary scheme (for example `hovoc:EthicsPerspectiveVocab`).
- Derived triples are never edited by hand. Each generated file starts with a header saying so, and the build overwrites it.

### 9.2 File layout (proposed)
| Path (under `04_Ideas Topics Concepts/Harm Ontology/ontology/`) | Role | Hand-edited? |
|---|---|---|
| `Interdisciplinary Harm Ontology v1.ttl` and later ontology files | Source, including `usesHarmCategory` | Yes |
| `generated/inscheme.ttl` | Derived `skos:inScheme` triples | No, generated |
| `profiles/membership-shapes.ttl` | SHACL shapes for the staleness check (profiles layer, `hosh:`) | Yes |
| `scripts/build_inscheme.py` | Generator | Yes |
| `scripts/check_membership.py` | Runs the check and returns a status code | Yes |
| `tests/membership/` | Fixtures, including deliberate mismatches | Yes |

The file names are proposals. The only fixed point is that generated output sits apart from the source and is never edited.

### 9.3 Generator
- Reads the source file with rdflib.
- Walks each `usesHarmCategory` triple and writes one `skos:inScheme` triple for the scheme of that perspective.
- Writes the output in a fixed order, so that a clean rebuild gives a byte-identical file. This makes a change in the file a real change, not noise.
- Fails if a perspective has no vocabulary scheme, rather than skipping it silently.

### 9.4 Staleness check
- A SHACL shape loaded from `membership-shapes.ttl`, with a SPARQL constraint (core SHACL cannot compare two properties across nodes).
- Runs over one graph containing the source and the generated file.
- Reports two kinds of mismatch, each with the category and scheme named:
  - **Stale:** a usage with no matching `skos:inScheme`.
  - **Orphan:** a `skos:inScheme` with no matching usage.
- Exit status is non-zero on any mismatch.

### 9.5 Build order
1. Run the generator, which writes `generated/inscheme.ttl`.
2. Load the source and the generated file into one graph.
3. Run the membership check and the existing triple validation (`validate_ttl.py`).
4. Stop on the first failure. Nothing downstream is regenerated from a failed build.

### 9.6 Failure handling
- A mismatch is repaired by rerunning the build, not by editing the generated file.
- The check does not repair. If the check fails after a clean build, the generator itself has a bug, and that is the thing to fix.

## 10. Building and testing: open items (not started)

Writing the design does not build anything. Two separate open items follow.

- **Build:** write `build_inscheme.py`, `check_membership.py` and `membership-shapes.ttl`. Requires a decision on the file layout in 9.2, which is proposed here but not logged.
- **Test in practice:** a test is an open item in its own right, not part of the build. The test should show that the check catches each failure mode, and nothing else. Minimum cases:
  1. A clean build passes.
  2. A category added to `usesHarmCategory` with no regeneration fails as **stale**.
  3. A `usesHarmCategory` link removed with no regeneration fails as **orphan**.
  4. A regeneration after either change makes the check pass.
  5. Rebuilding twice without changes gives a byte-identical generated file.
  6. A perspective with no vocabulary scheme makes the generator fail.

  Fixtures for these cases belong in `ontology/tests/membership/`, next to the existing `tests/three_layer_mini/`. Each case should be a small, hand-made file, so that a failure points to one cause.

Status: design drafted (Draft). Build open. Test open. Neither is logged as settled.
