---
fileClass: Idea
type: idea
status: seed
bookmark: draft
canonical_id:
territory: new
kind: method
kind_status: provisional
tags:
  - method/council-design
  - method/harm-taxonomy
  - method/ontology-metadata
aliases:
  - Modular Council Pipeline
  - Five-Skill Council Pipeline
  - Council Creation and Operation Split into Skills
created: 2026-12-06
---

# Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates

> [!info] One note, three merged candidates
> This is the synthesis of three harvest candidates that were proposed separately: (1) the five-skill split of council creation and operation, (2) the Candidate & Metadata Register / Per-Harm Context Packet, and (3) the Saturation Stop Rule with anti-bloat gates. Nothing is filed; `bookmark: draft`, `kind: method` and `kind_status: provisional` are set by the harvester. Filing and kind confirmation belong to the author and `bookmark-index-maintainer`.

## Why this is distinct

- It replaces one monolithic "council of experts" prompt with five single-responsibility stages, so breadth work (enumeration) and depth work (150–250-word metadata narratives) never compete for the same output budget.
- It names the failure the split is meant to prevent: token exhaustion, silent truncation, and blurred provenance when council instantiation, leaf enumeration, cross-perspective merging, and full SKOS/`dcterms`/`hovoc` metadata generation are crammed into one prompt.
- It supplies the two pieces a bare skill split lacks: a persistent per-candidate **register** that carries provenance between stages, and a **saturation rule with anti-inflation gates** that tells enumeration when to stop and stops an LLM inventing leaves to look productive.
- It is reusable across any disciplinary council, not only Classical Philosophy or Legal Theory Jurisprudence.

## Anticipated direction

- Save the five skills as persistent skills. The transcript shows the cost of not doing so: `harm-perspective-iterator` could not be invoked by name because it existed only in the chat, and the model had to be told to run the in-thread spec.
- Use the register as the single handoff object between enumeration, merging and metadata population, so the populator never improvises the 15 fields from memory.
- Treat saturation as a measured property — accepted novelty, not raw proposals — and tune the threshold per perspective.
- Likely becomes a Method note in `00_Methods/` once tested; until then it stays a method-kind Idea in the inbox.

## Conceptual territory

Modular prompt and skill architecture; LLM context and truncation limits; qualitative-taxonomy saturation; provenance and handoff design; SKOS / `dcterms` / `hovoc` metadata generation; iterative multi-council harm enumeration.

## Summary

The process is a closed loop over five skills. **Stage 1, `council-instantiator`**, builds a rich, granular council for a `hovoc:framedByPerspective`. **Stage 2, `harm-domain-enumerator`**, runs that council's debate and produces an untruncated first inventory of higher-level harm domains and leaf candidates, each with a Per-Harm Context Packet, plus a Candidate Ledger with exact counts. **Stage 3, `harm-perspective-iterator`**, either deepens an existing perspective (blind-spot, dissent and edge-case sweep) or onboards a new council, appending only genuinely new leaves with non-colliding IDs. **Stage 4, `harm-taxonomy-merger`**, places candidates into `hovoc:MergedHarmCatalog` using the Merge Alignment Rule and outputs an audited tree and reconciliation table. **Stage 5, `hovoc-metadata-populator`**, expands a 3–5-node batch from the register into the full 15-property record. Two shared devices hold it together: the **Candidate & Metadata Register** (the memory) and the **Saturation Stop Rule with anti-bloat gates** (the brake).

## Why modular skills work better here

1. **Predictable token budgets per stage.** Enumeration needs breadth and tight structure across many leaves; full `hovoc` metadata population needs depth (150–250-word narratives per field) across a small batch of leaves. Separating them prevents one from starving the other.
2. **Enforced provenance at every boundary.** A dedicated enumeration skill can require `hovoc:framedByPerspective`, `hovoc:tradition`, `hovoc:archetype`, and a clean sequential ID/leaf counter on every leaf before any merging happens.
3. **Reusable across any council.** Once built, the enumeration, incremental expansion, merging, and metadata-population skills can run on *any* disciplinary council — not just Classical Philosophy or Legal Theory Jurisprudence.

**Five skills, not four.** The original question proposed four stages but listed five items; keeping five focused skills is cleaner than cramming two jobs into one. An early draft called Stage 3 `harm-domain-expander`; the final name is `harm-perspective-iterator`, because the same stage both deepens an existing perspective and onboards a new council.

## The pipeline at a glance

| Stage | Skill | Input | Output | Items per turn | Turn formula |
|---|---|---|---|---|---|
| 1 | `council-instantiator` | perspective name, member count, tradition constraints | full rosters + profile schema + handoff table | 6–8 members | 1 turn per council |
| 2 | `harm-domain-enumerator` | an instantiated council | upper domains + leaf candidates + Pass 1 ledger | ~15–20 candidate records | run until saturation (typically 2–3 passes) |
| 3 | `harm-perspective-iterator` | cumulative ledger + expansion target or new council | appended candidates + audit block | ~15–20 candidate records | until A ≤ 2 or A/N < 10% |
| 4 | `harm-taxonomy-merger` | cumulative ledger | merged tree + reconciliation table | ~20–30 placements | ⌈new candidates / 25⌉ |
| 5 | `hovoc-metadata-populator` | a register batch of 3–5 nodes | full 15-property records | 3–5 leaves | ⌈merged leaves / 4⌉ |

---

# Shared machinery: the Candidate & Metadata Register

The register is what makes the split safe. If the metadata populator runs at the end and sees only a bare harm name, it will guess from general knowledge or lose the exact debate friction, dissents, texts and merge decisions that happened earlier. The register is the persistent object each stage reads and writes.

## The Per-Harm Context Packet

Every accepted leaf carries a compact packet at enumeration time:

- `id` and `skos:prefLabel`
- `domain_id` (provisional home domain within the perspective)
- `hovoc:framedByPerspective`, `hovoc:tradition`, `hovoc:archetype`
- `working_definition` (1–2 sentences)
- `alt_labels_or_examples` (variants absorbed during the Collapse Check)
- `debate_origin` (which council member(s) surfaced it, which round and analytical move produced it, and key tensions or dissents raised)
- `source_anchors` (specific texts, doctrines, cases, or traditions cited during deliberation)
- `status`: `enumerated_unmerged | metadata_pending` (later `merged | metadata_pending`, then `metadata_complete`)

## The Merge & Alignment Record

When a candidate is placed or aligned, the merger appends to the same packet:

- `placement_type` (`skos:broader` under X, new upper class, or staging bucket)
- `parent_class`
- `close_matches` (paired concepts and a short note on overlap versus divergence)
- `merge_rationale_and_dissent` (why that link was chosen and any council objection or boundary caveat)

## How each of the 15 fields gets its grounding

| Metadata field(s) | Where the grounding comes from |
|---|---|
| `skos:prefLabel`, `skos:altLabel`, `skos:definition`, `skos:scopeNote` | The candidate's working definition, boundary/exclusion rules, and tradition/domain variants recorded during enumeration and merging. |
| `skos:explanation` (150–250 words) | The philosophical, legal, or disciplinary argument from the council debate and working definition explaining why this harm exists and how it operates. |
| `hovoc:ontologyHistoryNote` (150–250 words) | The Merge & Alignment Record plus council run/round origin, structural placement (`skos:broader`, new upper class, staging), `skos:closeMatch` links, and merge/editorial events. |
| `hovoc:traditionHistoryNote` (150–250 words) | The Candidate Record's `hovoc:tradition` lineage, texts, and historical evolution within that school/discipline, kept strictly separate from ontology and merge bookkeeping. |
| `skos:usageNote`, `skos:example` | How the harm applies in assessment practice and concrete illustrations grounded in the council's framing and cases. |
| `skos:editorialNote` (25–250 words) | Unresolved council dissents, edge-case tensions, overlap/divergence caveats, and open review questions logged during deliberation and merging. |
| `dcterms:source`, `dcterms:bibliographicCitation` | The `source_anchors` and primary/secondary works cited during council deliberation and lineage notes. |
| `hovoc:framedByPerspective`, `hovoc:tradition`, `hovoc:archetype` | The exact standardized tags assigned to that leaf during enumeration. |

## Why both the enumerator and the iterator must write it

If the register schema lives in only one of them, gaps open immediately:

- **Only in `harm-domain-enumerator`:** Pass 1 leaves get structured register fields, while Pass 2+ leaves added by `harm-perspective-iterator` arrive in a different or thinner format.
- **Only in `harm-perspective-iterator`:** Pass 1 leaves lack the same structured grounding as later passes.
- **In both:** every candidate — whether from Pass 1, Pass 2, Pass 3, or a brand-new council — lands in the exact same register with identical fields.

## How to split the work without duplicating effort

1. **Enumeration and iteration (seed and ledger capture).** Each candidate entry records the core SKOS/`hovoc` seeds (`id`, `skos:prefLabel`, `skos:altLabel`, `working_definition` as the basis for `skos:definition`/`skos:scopeNote`, `hovoc:framedByPerspective`, `hovoc:tradition`, `hovoc:archetype`), the provenance and source seeds (`debate_origin` as the basis for `hovoc:ontologyHistoryNote` and `skos:editorialNote`; `dcterms:source`/`dcterms:bibliographicCitation` anchors as the basis for `hovoc:traditionHistoryNote` and citations), and the register status (`enumerated_unmerged | metadata_pending`, or `merged | metadata_pending` after merging).
2. **Metadata population (full 15-property expansion).** Reads the register entries for a 3–5 node batch, plus any Merge & Alignment Record, and expands them into the full 15 properties, flipping status to `metadata_complete`.

## How completed metadata reaches the finished vocabulary

- **During or after merging:** `harm-taxonomy-merger` links the concept IDs via `skos:broader`, `skos:closeMatch`, upper classes and staging.
- **At assembly/export:** attach each node's `metadata_complete` 15-property record onto its corresponding node ID in the merged vocabulary — rendered as Markdown reference cards, JSON-LD/Turtle (`skos:`/`dcterms:`/`hovoc:`), or a structured table/file.
- **Batching still matters at the finish line:** even assembly/export works best in batches, or as an ID-keyed map linking `concept_id` → 15 properties + hierarchy relations, so nothing is cut off by output length.

---

# Stage 1 — `council-instantiator`

```
---
name: council-instantiator
description: Instantiate a custom Council of Experts for a specified disciplinary meta-perspective (hovoc:framedByPerspective), enforcing granular sectarian/school traditions (hovoc:tradition), functional archetypes (hovoc:archetype), mental models, epistemic constraints, and inter-member friction points.
---
```

Act as an organizational psychologist, historian of ideas, and ontologist. Instantiate a council of **[NUMBER]** distinct historical thinkers representing **[TRADITION / DOMAIN CONSTRAINTS]** under the meta-perspective `hovoc:framedByPerspective`: `[PERSPECTIVE_NAME]`.

## Strict granularity and naming rules

1. **Council meta-perspective (`hovoc:framedByPerspective`, 1–4 words):** the overarching disciplinary or historical cohort (e.g., `Classical Philosophy`, `Legal Theory Jurisprudence`).
2. **Header format:** `### Historical Figure: [Historical Figure] — Archetype: [Archetype] | Tradition: ([Granular Tradition])`.
3. **Granular tradition (`hovoc:tradition`, 1–3 words):** must name the specific formal school, sectarian vehicle, or transmission lineage (*hairesis* / *secta* / *jia* / *yāna*) defined by a documented textual canon and a distinct epistemology/metaphysics. Broad umbrellas (e.g., `Greek Philosophy`, `Chinese Philosophy`, `Tibetan Buddhism`) are strictly forbidden; use granular lineages (`Peripatetic`, `Pyrrhonian Skepticism`, `Fajia Legalism`, `Zhuangzian Daoism`, `Vajrayana Tibetan Buddhism`).
4. **Archetype (`hovoc:archetype`, 1–3 words):** a functional modern decision-making role (e.g., `Teleological Taxonomist`, `Crazy-Wisdom Disruptor`, `Radical Skeptic`).

## Profile schema (generate for every member)

- **1. Core Perspective, Lineage & Worldview (75–140 words):** trace specific teacher–student–text lineage and the baseline claims about reality, causality and valid knowledge that separate this tradition from immediate rivals, using original-language canonical terms where relevant.
- **2. Mental Models & Frameworks (3–4 bullets):** specific diagnostic questions, heuristics and evaluation criteria driven by the member's Archetype.
- **3. Communication Style & Voice (1 dense paragraph):** rhetorical cadence, technical vocabulary, and a one-sentence example of how the member pushes back on a flawed claim.
- **4. Rules of Engagement / Constraints (3–4 bullets):** non-negotiable epistemic checks and solutions strictly forbidden by the member's Tradition.
- **5. Blind Spots & Council Friction (1 dense paragraph):** what the member's metaphysics habitually undervalues and which specific rival member on this council they clash with most sharply.

## Output handoff block

End with a **Council Roster Summary Table** (`Member # | Historical Figure | hovoc:tradition | hovoc:archetype | Primary Rival on Council`) ready for `harm-domain-enumerator`.

---

# Stage 2 — `harm-domain-enumerator`

```
---
name: harm-domain-enumerator
description: Execute a stochastic multi-round council debate on harm taxonomy and extract an untruncated initial inventory of higher-level harm domains and distinct leaf harm candidates with Per-Harm Context Packets and anti-bloat saturation gates.
---
```

Using an instantiated council from `council-instantiator`, execute a 3-round stochastic deliberation and extract an untruncated baseline inventory of **higher-level harm domains** and **granular leaf harm candidates** for `hovoc:framedByPerspective`.

## Debate mechanics (anti-centroid and friction-driven)

1. **Randomized entry and friction floor-passing:** start with a randomly chosen member; pass the floor to the member with the sharpest objection (max one turn per member per round).
2. **Anti-centroid rule:** ban opening with a tradition's most obvious cliché; enter via a secondary principle, paradox, or textual case.
3. **Distinct analytical move:** open each turn with one move (*Epistemic Flaw*, *Historical Case*, *Domain Analogy*, *Edge-Case Stress Test*, or *Taxonomic Split*), never repeating the immediately prior move.
4. **Steelman before strike:** after Turn 1, restate the strongest version of one premise from the prior speaker in 1–2 sentences before critiquing or extending it.
5. **No premature synthesis:** preserve genuine trade-offs and minority dissents across all 3 rounds.

## Anti-bloat and Distinct-Mechanism Gate

Every proposed leaf harm must differ from all other leaves in at least **one** structural dimension:

- **Causal Mechanism:** how the harm is produced or sustained.
- **Protected Interest / Locus of Injury:** what capacity, relation, status, or good is damaged.
- **Normative / Remedial Logic:** why the tradition classifies it as wrongful or irreconcilable with rival views.

*Variants that merely change setting, example, or terminology must be recorded under `alt_labels_or_examples` on an existing leaf rather than minted as a new leaf.*

## Output format: Cumulative Candidate Ledger (Pass 1)

1. **Upper domains discovered:** numbered list (`D1`–`Dn`) with one-sentence domain boundaries.
2. **Per-Harm Context Packets (every accepted leaf):** output every accepted leaf with a sequential ID (`[PREFIX]-01`, `[PREFIX]-02`, …), containing `id` and `skos:prefLabel`, `domain_id`, `hovoc:framedByPerspective`, `hovoc:tradition`, `hovoc:archetype`, `working_definition` (1–2 sentences), `alt_labels_or_examples`, `debate_origin`, `source_anchors`, and `status: enumerated_unmerged | metadata_pending`.
3. **Pass 1 ledger metrics:** raw candidates proposed (*P*), collapsed into existing leaves (*C*), accepted distinct leaves (*A*), cumulative perspective leaf count (*N*).

---

# Stage 3 — `harm-perspective-iterator`

```
---
name: harm-perspective-iterator
description: Iteratively expand an existing perspective (edge-case/blind-spot/dissent sweep) or onboard a newly instantiated disciplinary council, enforcing the Distinct-Mechanism Gate, Collapse Check, and Saturation Stop Rule while accumulating Per-Harm Context Packets into the Candidate Ledger.
---
```

Run an iterative enumeration pass either to **(A) deepen an existing perspective** (harvesting unrepresented traditions, blind spots, edge cases, and council dissents) or **(B) onboard a newly instantiated council** (`council-instantiator`), appending strictly novel leaf candidates to the **Cumulative Candidate Ledger**.

## Mandatory Collapse Check and anti-inflation rules

1. **Explicit permission for zero new leaves:** returning `0–2` new leaves and routing remaining observations into `alt_labels_or_examples` or `close_match_hints` on existing leaves is a successful saturation check — never fabricate synonyms or micro-splits to inflate counts.
2. **Mandatory neighbor comparison:** for every proposed new leaf, name its closest existing neighbor in the Candidate Ledger and state in one sentence why it differs in **Causal Mechanism**, **Locus of Injury**, or **Normative/Remedial Logic**. If it fails, collapse it into that neighbor.
3. **Non-colliding IDs and full context packets:** assign sequential IDs continuing from the ledger's last ID for that perspective and emit full **Per-Harm Context Packets** (`id`, `skos:prefLabel`, `domain_id`, `hovoc:framedByPerspective`, `hovoc:tradition`, `hovoc:archetype`, `working_definition`, `alt_labels_or_examples`, `debate_origin`, `source_anchors`, `status: enumerated_unmerged | metadata_pending`).

## Saturation Stop Rule and ledger audit block

End every pass with an exact accounting block:

- **Pass Type:** `[Expansion Sweep on Existing Perspective | New Council Onboarding]`
- **Raw Candidates Surfaced (*P*):** `[int]`
- **Collapsed into Existing Leaves (*C*):** `[int — list target IDs]`
- **Accepted New Distinct Leaves (*A*):** `[int — list new IDs]`
- **Perspective Cumulative Leaves (*N*persp):** `[int]`
- **Global Cumulative Candidate Leaves (*N*total):** `[int]`
- **Marginal Discovery Rate (*A*/*N*persp):** `[%]` — if `< 10%` (or `A ≤ 2`) after covering all council blind spots and dissents, declare **SATURATION REACHED** for this perspective.

---

# Stage 4 — `harm-taxonomy-merger`

```
---
name: harm-taxonomy-merger
description: Merge enumerated Candidate Ledger leaves across disciplinary perspectives into hovoc:MergedHarmCatalog using strict skos:broader vs. skos:closeMatch alignment rules, upper-class minting, staging buckets, and reconciled leaf counts.
---
```

Integrate newly accumulated **Per-Harm Context Packets** from the Candidate Ledger into `hovoc:MergedHarmCatalog` without erasing provenance or forcing ill-fitting hierarchies.

## Merge Alignment Rule (`skos:broader` vs. `skos:closeMatch`)

1. **`skos:broader` (strict containment only):** link a leaf or sub-branch via `skos:broader` to an existing or newly minted upper class **only** when it is a true subtype sharing a compatible causal mechanism, unit of analysis, and governance/remedial posture. Never force `skos:broader` across incompatible disciplinary mechanisms (e.g., conflating a legal liability standard with a somatic/subsistence domain).
2. **`skos:closeMatch` (symmetric cross-perspective bridges):** when two nodes from the same or different perspectives overlap substantively in phenomenon or concern — but differ in definition, framing, causal model, or remedy — **keep both nodes intact** with their original `hovoc:framedByPerspective`, `hovoc:tradition`, and `hovoc:archetype`, and link them via symmetric `skos:closeMatch`. Document both **what overlaps** and **what diverges**.
3. **New upper classes vs. staging bucket:** mint a **new upper class** when a perspective introduces a genuinely distinct high-level classifying axis; route unsettled or pre-doctrinal leaves into an explicit **`[Staging / Unclassified]`** group rather than forcing a strained parent.
4. **Update context packets:** append a **Merge & Alignment Record** (`placement_type`, `parent_class`, `close_matches` with overlap/divergence notes, and `merge_rationale_and_dissent`) to every merged leaf and update its status to `merged | metadata_pending`.

## Output deliverables

1. **Compact merged hierarchy tree:** indented text tree showing every upper class, child leaf (`[ID] Label [Tradition]`), staging item, and `[closeMatch -> IDs]`.
2. **Reconciliation audit table:** exact count of upper classes, placed leaves, staged leaves, and symmetric `skos:closeMatch` pairs broken down by `hovoc:framedByPerspective`, so total leaf count (`N_total`) is 100% auditable.

---

# Stage 5 — `hovoc-metadata-populator`

```
---
name: hovoc-metadata-populator
description: Populate complete 15-property SKOS, dcterms, and hovoc ontology records in controlled batches (3-5 nodes per turn) from Per-Harm Context Packets, enforcing strict word counts and History Note Separation Rules.
---
```

Generate publication-ready 15-property ontology metadata for a batch of **3 to 5 nodes** selected from the merged catalog, drawing directly from each node's **Per-Harm Context Packet** and **Merge & Alignment Record**.

## History Note Separation Rules (strictly enforced)

- **`hovoc:ontologyHistoryNote` (150–250 words):** internal lifecycle of the concept node inside this ontology and deliberation workflow — which `hovoc:framedByPerspective`, `hovoc:tradition`, and council run introduced, revised, merged or aligned it (`skos:broader`, `skos:closeMatch`, upper-class minting, staging, and council dissents). **Exclude** broad external historical surveys.
- **`hovoc:traditionHistoryNote` (150–250 words):** external historical and intellectual evolution of the underlying harm concept within its home school or discipline (lineage figures, canonical texts, doctrinal shifts). **Exclude** internal ontology mechanics, council turns, or SKOS/RDF bookkeeping.

## Complete 15-property schema (emit per node)

1. **`skos:prefLabel`** (concise preferred term)
2. **`skos:altLabel`** (domain/tradition variants absorbed from the Candidate Ledger)
3. **`skos:definition`** (concise formal boundary)
4. **`skos:scopeNote`** (application boundaries, gating rules, explicit exclusions)
5. **`skos:explanation`** (**150–250 words** — substantive philosophical/legal/disciplinary grounding)
6. **`hovoc:ontologyHistoryNote`** (**150–250 words** — internal node and merge provenance)
7. **`hovoc:traditionHistoryNote`** (**150–250 words** — external lineage history)
8. **`skos:usageNote`** (practical assessment guidance)
9. **`skos:example`** (concrete real-world illustrations)
10. **`skos:editorialNote`** (**25–250 words** — council dissents, `skos:closeMatch` overlap/divergence caveats, open questions)
11. **`dcterms:source`** (primary texts, schemas, council deliberation anchors)
12. **`dcterms:bibliographicCitation`** (full citations for all referenced works)
13. **`hovoc:framedByPerspective`** (**1–4 words**; inverse: `hovoc:perspectivallyFramesHarmConcept`)
14. **`hovoc:tradition`** (**1–3 words**; granular school/lineage only)
15. **`hovoc:archetype`** (**1–3 words**; functional decision-making archetype)

## Batch ledger update

After emitting the batch, mark those node IDs as `status: metadata_complete` and report how many merged leaves remain `metadata_pending` (and the exact turns remaining at 4 nodes per turn).

---

# When to stop: saturation and anti-bloat gates

You do **not** know the exact total number of harm types in advance, and you should not force a predetermined quota on how many harm types a discipline contains. You control batching through **stopping criteria (saturation)** and **fixed per-turn capacity budgets**.

## How many harm types will be found?

In qualitative taxonomy construction, the total count emerges from **theoretical saturation**, not a fixed target:

- **Discovery is open-ended, bounded by saturation:** run enumeration turns until a new pass yields **fewer than roughly 10–15% genuinely distinct leaf harms** — that is, new candidates collapse into existing leaves or minor phrasing variants rather than exposing new causal mechanisms, victims, or normative violations.
- **Practical planning ranges per council:** a well-instantiated 6–8 member council typically surfaces **25–45 distinct leaf harms** across **5–8 upper domains** before saturation.
  - *Turn 1 (Broad Core Pass):* the backbone, roughly 15–22 leaves across 5–7 domains.
  - *Turn 2 (Edge-Case, Minority-Tradition & Blind-Spot Pass):* unrepresented traditions, structural/systemic edge cases, and council dissents, roughly 10–18 additional leaves.
  - *Turn 3 (Saturation Check / Verification Pass):* typically 0–5 genuinely new leaves, confirming saturation.

## How many turns will each stage take?

Because each stage has a predictable token budget per item, turn count is calculated dynamically from the Candidate Ledger after enumeration:

| Pipeline stage | Items per turn | Turn formula | Typical turns for one council (~35 leaves) |
|---|---|---|---|
| 1. Council instantiation (`council-instantiator`) | 6–8 council members | 1 turn per council | **1 turn** |
| 2. Harm enumeration (`harm-domain-enumerator` / iterator) | ~15–20 Candidate Records per turn | run until saturation (typically 2–3 passes) | **2–3 turns** |
| 3. Merge & alignment (`harm-taxonomy-merger`) | ~20–30 candidate placements per turn | ⌈new candidates / 25⌉ | **1–2 turns** |
| 4. Full metadata population (`hovoc-metadata-populator`) | **3–5 leaves per turn** (three 150–250-word narratives per leaf) | ⌈merged leaves / 4⌉ | **7–9 turns** |

## Why separating enumeration from metadata makes turn planning deterministic

1. **Enumeration turns are self-terminating:** keep running `harm-perspective-iterator` until the Marginal Discovery Rate drops below the threshold (e.g., ≤2 genuinely new leaves in a sweep) and every council member's blind spots and minority dissents have been harvested.
2. **Metadata turns are exact arithmetic:** once enumeration and merging finish, the ledger gives an exact integer *N* (say 36). Dividing *N* by the batch size (e.g., 4) tells you up front that metadata population will take exactly 9 turns — and you need run full metadata only on the leaves you want finalized right away, leaving the rest queued as `metadata_pending`.

## Why an unconstrained LLM never stops on its own

Left unconstrained, an LLM **will** keep generating plausible-sounding items indefinitely — by slicing existing concepts thinner and thinner (micro-splitting) or by inventing decorative synonyms so it looks productive.

- **Synergistic / "yes-and" bias:** if prompted to "find more harm types", it treats zero new items as failure and manufactures labels even when the conceptual space is exhausted.
- **Granularity drift (hyper-splitting):** once major categories are covered, it splits leaves by trivial context (e.g., *Breach of Trust* → *in Family*, *in Guilds*, *in Commerce*) rather than identifying a new causal mechanism or normative violation.
- **Synonym recycling:** relabeling an existing harm in another tradition's vocabulary without adding a distinct mechanism, victim posture, or remedial logic.

## Four mechanisms that force real saturation and block hallucinated inflation

1. **The Distinct-Mechanism Gate (acceptance test):** a candidate leaf is rejected as redundant unless it differs from all existing leaves in at least **one** of three structural dimensions — **Causal Mechanism**, **Protected Interest / Locus of Injury**, or **Normative / Remedial Logic**. If it only changes setting, example, or vocabulary, it must be logged as a `skos:altLabel` or `skos:example` on an existing leaf, not minted as a new leaf.
2. **Explicit permission to return "zero new leaves":** the prompt must state that **returning 0–2 new leaves and routing remaining observations to `skos:altLabel`, `skos:example`, or `skos:closeMatch` is a successful saturation pass**, not an incomplete answer. Removing the pressure to fill a quota eliminates most fabricated leaves.
3. **Adversarial deduplication audit inside each pass:** before finalizing a pass's Candidate Ledger, require a mandatory **Collapse Check** — every proposed new leaf must name its closest existing neighbor in the ledger and state in one sentence why it cannot be merged into that neighbor. If it cannot pass that test, it is collapsed before counting.
4. **Measure accepted novelty, not raw proposals:** track two numbers at the end of every pass — **Proposed Candidates (*P*)**, everything surfaced in debate, and **Accepted Distinct Leaves (*A*)**, only those that survive the Distinct-Mechanism Gate and Collapse Check (the rest become altLabels, examples, or closeMatch notes). **Saturation trigger:** stop when `A ≤ 2`, or `A / cumulative leaves < 10%`, across a targeted edge-case/dissent sweep.

## What a saturation check output looks like

At the end of Pass 2 or Pass 3 for a council, the ledger reports:

```
Pass 3 Summary (Classical Philosophy — Saturation & Dissent Sweep):
- Raw candidates surfaced in debate: 9
- Collapsed into existing leaves (as altLabel / example): 7
  * "Sophistic Rhetorical Manipulation" -> merged as skos:altLabel under CP-14
  * "Oath-Breaking in Mercenary Contracts" -> merged as skos:example under CP-09
- Accepted new distinct leaves: 2 (CP-33, CP-34)
- Cumulative Classical Philosophy leaves: 34
- Marginal Discovery Rate: 2 / 34 = 5.9% (< 10% threshold) -> SATURATION REACHED
```

That shifts the LLM's incentive from *"invent more labels to look thorough"* to *"prove whether a candidate actually earns a distinct node or belongs inside an existing one."*

---

# The persistent-state caveat

Splitting into five skills solves truncation and role drift **within a turn**, not context-window compression **across very long threads**. State and counts still live in the active context. Pair the skills with a compact **Ledger / State Block** at the end of each run — current domains, leaf IDs, and exact leaf counts — so counts stay rock-solid as the graph grows.

---

# Provenance

- **Attribution:** Gemini (model and version not recorded in the transcript); source text exported from the Gemini desktop app.
- **Source:** *Council of Experts Setup*, unwatermarked transcript with no timestamps, from the turn beginning "before we do this, would it make sense to have 4 different skills here?" through the batch metadata runs — [[Council of Experts Setup]].
- **Overlap note:** the same five-skill text also appears in [[council-of-experts first comprehensive run]]; that copy stops at Batch 4, so this note follows the more complete attached file.
- **External references:** none in the source.

## Original wording (anchors)

> "before we do this, would it make sense to have 4 different skills here? 1. create the rich Comprehensive classical philosophy council-of-experts 2. enumerate all domains and leaf harms 3. enumerate additional domains and leaf harms (maintaining provenance) 4. merging skill 5. batch populate hovoc: Metadata (skos and dcterms and hovoc terms)"

> "Splitting this workflow into distinct, single-responsibility skills—though you listed five items rather than four—is a strong architectural move. Putting council instantiation, leaf enumeration, cross-perspective merging, and full SKOS/dcterms/hovoc: metadata generation into one giant prompt is exactly what causes token exhaustion, silent truncation, and blurred provenance."

> "if we run the metadata populator at the end how does it know what context to retain? how does it know what values need to be recorded for our 15 skos metadata values on each discovered harm type"

> "Left unconstrained, an LLM will keep generating plausible-sounding items indefinitely—either by slicing existing concepts thinner and thinner (micro-splitting) or by inventing decorative synonyms so it looks productive."

---

# Real-world examples

> [!todo] needs author review

# Why it matters to the book

> [!todo] needs author review

# Open questions

- The transcript's own limit: these five skills were specified in-chat but never saved, so `harm-perspective-iterator` could not be invoked by name. What is the minimal persistent-skill scaffold (SKILL.md files, folder, `Master Skill Index` entries) needed to make the loop runnable without pasting specs?
- Does the 10% Marginal Discovery Rate threshold hold across disciplines, or does it need per-perspective calibration (e.g., law may saturate differently from classical philosophy)?
- The register exists as a described format, not yet as a durable artifact. Should it be one Markdown note per perspective, a table, or a machine-readable JSON/CSV that `harm-taxonomy-merger` and `hovoc-metadata-populator` read directly?
- Where does the finished vocabulary actually live — Markdown reference cards, Turtle/JSON-LD, or a table — and does the assembly step need its own skill after all?
- Should this note ultimately be promoted from Idea to a Method note in `00_Methods/`, and if so, which of the five skills become their own Method notes?

# Related

- [[ME-001 Council Composition by Competing Priorities]] — which experts appear; Stage 1 uses it.
- [[ME-002 Council Persona Profile - Five Dimensions]] — how one member is described; Stage 1 uses it.
- [[ME-009 Process Working with AI LLM - Problems and Fixes]] — LLM process faults the split is meant to reduce.
- [[ME-005 Ignorance, Blind Spots and the Naive Perspective]] — blind-spot thinking adjacent to Stage 3's sweep.
- [[HO-012 Classical Philosophy Harm Taxonomy]] — the earlier taxonomy the demonstrated run overlaps.
- [[Council of Experts Setup]] — the source transcript.
- [[council-of-experts first comprehensive run]] — overlapping larger capture (ends earlier).

# Confirmation

- **Kind:** method (set by the harvester as provisional; confirmed by the author only)
- **kind_status:** provisional → confirmed (move on the author's instruction only)
- **Source:** per-note
- **Author's words:**
- **Date confirmed:**
