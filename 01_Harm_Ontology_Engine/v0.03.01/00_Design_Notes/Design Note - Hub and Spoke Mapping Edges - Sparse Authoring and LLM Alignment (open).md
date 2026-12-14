---
fileClass: DesignIdea
type: design-idea
status: seed
# seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded
# "decided" is set only after the Decisions_Log row exists, then frozen.
decision_ref:
# [[Decisions_Log|<date> <short title>]], filled only when status is decided
bookmark: draft
canonical_id: ho-di-hub-spoke-mapping-edges-llm-alignment
territory: new
revisits:
tags: [harm-ontology, design-idea, hub-and-spoke, skos, mapping, alignment, llm]
aliases: []
created: 2026-12-14
---

# Design Note: Hub and Spoke Mapping Edges — Sparse Authoring and LLM Alignment (open)

## Why this is distinct
- [[HO-II.d.3 Hub and Spoke Pattern]] explains what a hub and a spoke are and how a spoke names its mapping grade. It does not say how mapping edges are authored at scale, when a leaf needs its own edge, or whether an LLM may propose them.
- [[Handoff - Hub and Spoke Tradition Vocabulary]] and [[Handoff - Catalog Partitioning and Run Outputs]] settle where mapping grades live and what the catalog boundary means. They do not define an alignment pass.
- This note is about the mapping-edge layer: sparse authoring (branch vs leaf), the predicate rubric, provenance, and verification. It is not a proposal to change the hub/spoke split itself.

## Anticipated direction
- Decide the closure rule for sparse authoring (inherit by query convention, or materialise derived edges at export) and record it as a rule the exporter can enforce.
- If adopted, place the alignment work as a named pipeline stage or a named phase, with its ledger fields declared in schema + exporter allowlist + module in one edit (per [[Decisions_Log]] 2026-12-12, "A new ledger field lands in the schema...").
- When the Design Guide is rewritten, fold the settled parts into a new numbered section after §2 (*Mapping between layers: hub, spoke, and the alignment pass*), not by appending into the 2026-11-24 §2 list. See §9 of this note's development entry.

## Conceptual territory
- HO-II.d.3 split rule: anything true of the idea as a whole goes to the hub; anything about one discipline's wording, source or scope goes to its spoke. Mapping edges are spoke-side assertions that point at a hub.
- Settled mapping invariants ([[Decisions_Log]] 2026-12-07, amended 2026-12-10): one home per category (`PerspectiveType hasVocabulary skos:ConceptScheme`); `skos:broader` never crosses a catalog; `exactMatch` never inside one catalog; `closeMatch` may be inside or across; cross-catalog parents use `broadMatch`/`narrowMatch` and the entailed `skos:broader` is accepted. At most one relation per ordered pair (2026-12-10).
- Missingness is first-class ([[HO-II.e Missingness Statuses and Domain Profiles]]). A "no match" is a finding, not silence.
- Exporter discipline (2026-12-09, 2026-12-10): deterministic script, fixed order, no clock, no randomness; emits only predicates declared in `ho-def.ttl` or W3C-owned ones; fails whole rather than writing partial output.

## The choice
<!-- the open question, in plain words -->
When a spoke vocabulary is mapped into the hub, do we assert a `*Match` edge for every leaf, or only where a leaf diverges from an already-mapped branch — and if an LLM proposes those edges from rich narrative descriptions, what guardrails make the result auditable rather than decorative?

## Options considered
1. **Map every leaf explicitly.** Simple to read and query; no inheritance rule needed; high authoring and maintenance cost; duplicates branch-level meaning on every child.
2. **Sparse authoring (branch-level default, leaf-level overrides).** Lower authoring cost; requires a declared closure rule, because SKOS mapping properties are not inherited by entailment. Without materialisation or a documented query rule, unmapped leaves look identical to unreviewed leaves.
3. **Sparse authoring + exporter-side materialisation.** Authors write branch edges and overrides; the exporter expands the closure by rule, marks derived edges, and audits counts. Keeps authoring sparse and the graph readable by generic SKOS consumers. Costs a closure rule and derived-edge marking.
4. **LLM as unverified auto-committer.** Rejected by the note's own guardrails: predicate inflation, context blindness, untraceable assertions.
5. **LLM as structured candidate proposer with provenance.** LLM emits candidates only; edges carry provenance and pass a two-direction check before promotion. Compatible with options 1–3.

## Summary
- The supplied text argues for option 2 plus option 5: map at the highest valid branch, add explicit leaf edges only on divergence, and let an LLM propose edges when it has full hierarchical context, a predicate rubric, provenance metadata, and a forward/backward verification pass.
- The architectural load-bearing point that needs correction before implementation: SKOS does **not** inherit mapping properties down `skos:broader`/`skos:narrower`. "Propagate context down the tree" is true for a reader following the ancestor path, false as a graph entailment. So sparse authoring is either a query convention (must be declared) or the exporter must materialise the closure (preferred, fits the deterministic-export rule).
- The note's examples also need tightening against settled rules: `exactMatch` is never inside one catalog and is risky across catalogs under the one-home invariant; `legal:FraudulentMisrepresentation ↔ hub:EpistemicDistortion` reads as `narrowMatch` by the rubric's own wording, not `closeMatch`; and "also require a `skos:relatedMatch`" is fine only when the target is a different hub (pair discipline forbids two relations on the same pair).
- Provenance cannot ride on bare triples without a format/namespace decision: Turtle has no named graphs, the exporter emits only declared/W3C predicates, and edge-level annotation needs reification or a ledger-first pattern.

## Original wording
> In a Hub and Spoke design would need to generate individual \*Match skos: properties to map each "leaf" concept in a spoke vocabulary to generalized concepts in the hub?
>
> if there is a corpus of rich text descriptive narrative for each branch and leaf concept in both spoke and hub vocabularies could a llm make these \*Match edges responsibly?
>
> Yes to both, with two important architectural refinements:
>
> > 1. **You do not need to map every leaf individually if a branch already maps cleanly.** Because SKOS hierarchies (skos:broader / skos:narrower) propagate context down the tree, you only need explicit \*Match links on a leaf when that leaf **diverges** from its parent's mapping (e.g., when a specific leaf shifts across hub domains or changes from skos:narrowMatch to skos:relatedMatch).  
> > 2. **An LLM can generate these \*Match edges responsibly—provided it acts as a structured candidate proposer with provenance metadata, not an unverified auto-committer.**
>
> ### **1\. Pruning the Mapping Workload: Branch-Level vs. Leaf-Level**
>
> Mapping every leaf in every spoke creates unnecessary maintenance overhead. Instead, follow a **sparse-override mapping rule**:
>
> * **Map at the highest valid branch:** If an entire sub-tree in PeripateticPhilosophyConceptScheme (e.g., all subtypes of bodily injury) falls cleanly under hub:BodilyInjuryOrDisability, attach a single skos:narrowMatch at the branch node.
> * **Map leaves only when they cross boundaries or change match semantics:** For example, under the Stoic passion **Lust / Appetite (*Epithymia*)**, most sub-types map to hub:InternalSelfGovernanceBreakdown, whereas the sub-type **Anger (*Orgē*, desire for revenge)** may also require a skos:relatedMatch to hub:RetaliatoryOrRelationalHarm. Those boundary-crossing leaves get explicit leaf-level \*Match assertions.
>
> ### **2\. How an LLM Can Generate \*Match Edges Responsibly**
>
> When both your spoke concepts and hub concepts have rich narrative definitions (skos:definition, skos:scopeNote, hovoc:traditionHistoryNote), an LLM actually outperforms lexical string-matching tools (like LogMap or AgreementMakerLight) because philosophical and legal terms rarely share surface vocabulary.
> However, unguarded LLM alignment introduces three known failure modes: **predicate inflation** (overusing skos:closeMatch when skos:relatedMatch is warranted), **context blindness** (ignoring a spoke's parent branch), and **untraceable assertions**. To prevent these, wrap the LLM pass in four guardrails:
>
> #### **A. Pass Full Hierarchical Context (Not Isolated Labels)**
>
> Never feed the LLM bare concept pairs. For every candidate mapping, supply:
>
> * **Spoke Context:** Spoke scheme name \+ full ancestor path (Top Branch \> Mid Branch \> Leaf) \+ skos:definition \+ skos:scopeNote.
> * **Hub Context:** Shortlisted top\-$k$ candidate hub concepts (retrieved via embedding similarity on their narrative descriptions) \+ their full hub ancestor paths \+ skos:definition \+ skos:example.
>
> #### **B. Enforce Strict SKOS Predicate Rubrics**
>
> Give the LLM an explicit decision rubric so it distinguishes the four SKOS mapping predicates consistently:
>
> | Predicate | Required Semantic Condition | Example |
> | :---- | :---- | :---- |
> | **skos:exactMatch** | Interchangeable across *all* contexts (rare across distinct traditions; avoid unless two schemes share identical operational definitions). | sec:UnauthorizedDataDisclosure $\leftrightarrow$ legal:UnlawfulDisclosureOfPII |
> | **skos:closeMatch** | Shares the same core structural impairment, even if normative framing differs. | legal:FraudulentMisrepresentation $\leftrightarrow$ hub:EpistemicDistortion |
> | **skos:narrowMatch** | The spoke concept is a specific subtype or instantiation of the broader hub concept. | peri:ClandestineHarm $\rightarrow$ hub:EpistemicDistortion |
> | **skos:relatedMatch** | Associative or causal link without subsumption (essential for Stoic *apoproēgmena* where the spoke denies "harm" status). | stoic:DispreferredExternalLoss $\rightarrow$ hub:PropertyLoss |
> | **NO\_MATCH** | Explicit negative output option so the LLM is never forced to hallucinate weak edges. | Any spoke concept with no structural counterpart in the hub. |
>
> #### **C. Reify or Annotate LLM-Generated Edges with Provenance (rdf:Statement or OWL/RDF-star)**
>
> Do not mix unreviewed LLM edges directly into your canonical graph as bare triples without provenance. Either stage them in a dedicated named graph (\<urn:hovoc:staging:llm-alignments\>) or attach provenance metadata (dcterms:creator, confidence tier, and a brief skos:editorialNote explaining *why* the edge holds) so you can audit skos:relatedMatch vs. skos:closeMatch decisions before promoting them to production.
>
> #### **D. Use Two-Pass Verification (Forward \+ Backward Check)**
>
> Have the LLM evaluate each candidate edge in two directions:
>
> > 1. **Spoke $\rightarrow$ Hub:** *"Given this spoke concept's narrative, which hub concept(s) capture its structural impairment?"*
> > 2. **Hub $\rightarrow$ Spoke (Critique pass):** *"Given this hub concept's definition and boundaries, does this spoke concept violate any exclusion rules of the hub node?"*
>
> Edges that survive both passes with the same predicate can be auto-staged for light review; edges where the two passes disagree on predicate strength (e.g., closeMatch vs. relatedMatch) get flagged for your manual adjudication.

- **Attribution:** Gemini (Google; model selection "auto", probably Flash or Flash-Lite — exact variant not confirmed), pasted by the author as source material. Not the author's own prose; not this session's output.
- **Source:** Pasted into Obsidian Copilot agent session, 2026-12-14 — [[agent__where_do_high_level_design_commitments_currently_live@20261214_001259|agent__where_do_high_level_design_commitments_currently_live@20261214_001259]]. Original Gemini session not recorded.
- **External references:** W3C SKOS Reference (mapping properties, S22/S27/S41/S44/S45/S46 as cited in [[Decisions_Log]] 2026-12-10); LogMap and AgreementMakerLight named in the text (not verified here).

## Real-world examples
- A Stoic passion branch *Epithymia* (Lust/Appetite): most sub-types map to a hub like "InternalSelfGovernanceBreakdown" by `narrowMatch`, while *Orgē* (Anger, desire for revenge) diverges and also needs a `relatedMatch` to a retaliatory/relational harm hub — the note's own case. The "also" is a different target hub, which is compatible with pair discipline; the same-pair case would not be.
- *apoproēgmena* (dispreferred indifferents): a Stoic spoke denies "harm" status while the hub may still name the structural loss. That forces `relatedMatch` (associative) rather than `narrowMatch`, and shows why the hub must not be assumed to be a generalisation of every spoke (§4.4 in the development note).

## Why it matters to the book
- The book's harm vocabulary is meant to hold multiple traditions without collapsing them into one voice. Mapping edges are where that pluralism becomes inspectable: a reader can see that two traditions converge on a hub, diverge at a leaf, or refuse a match entirely.
- If the edges are unprovenanced LLM guesses, the vocabulary looks integrated while actually smearing distinctions. If they are sparse but unmaterialised, the vocabulary looks empty where it is merely implicit. Either failure breaks the evidential stance the project claims.

## Open questions
- **Closure rule.** Replace or union at override? Where does the override attach? What does "nearest mapped ancestor" mean across a gap?
- **Checked non-inheritance.** How is a reviewed-but-no-match leaf recorded so silence cannot mean both "unreviewed" and "reviewed"? (Candidate: explicit `NO_MATCH` status, aligned with [[HO-II.e Missingness Statuses and Domain Profiles]].)
- **Derived-edge marking.** If the exporter materialises closure, how does a reader tell an asserted edge from a derived one?
- **`exactMatch` across catalogs.** Barred outright, or an exception to one-home-per-category? The 2026-12-10 amendment settled "never inside one catalog" but not the cross-catalog case.
- **Hub namespace.** `hov:` (HO-II.d.3), `hub:` (used in the supplied text), or something declared in `ho-def.ttl` / the namespace decision? Also: `PeripateticPhilosophyConceptScheme`, `peri:`, `stoic:` are invented in the example and do not exist in the vault.
- **Retrieval and recall.** What produces the top-$k$ candidate set? How is the retrieved set recorded so a `NO_MATCH` is auditable against it?
- **Pipeline placement.** New stage 06, a phase of 04, or part of 03b? Per-perspective (catalog is the unit) or cross-vocabulary?
- **Provenance carrier.** Edge-level reification (RDF-star / `rdf:Statement`), ledger-level fields exported by rule, or concept-level notes. Ledger-first is cheapest and matches current exporter discipline; reification is needed only if a query must target a specific edge.
- **Adjudication.** Who/what resolves a forward/backward predicate-strength disagreement (author, council, rule)?
- **Rubric repair.** Rewrite rows so each example passes its own condition; decide which conditions are scriptable gates (pair discipline / disjointness yes; "shares the same core structural impairment" no, unless grounded in quoted hub definition + exclusion check).

## Implementation
<!-- build state and what is pending; leave empty until decided -->
- 

## Development notes
<!-- dated entries appended over time; earlier entries are not edited -->
### 2026-12-14 — Initial capture and framing (Copilot, opencode/big-pickle)
- Created from author-supplied markdown pasted into this chat. The verbatim text is preserved in **Original wording** above (one table-separator typo introduced during drafting was corrected; text content unchanged).
- Framed as a DesignIdea (`seed`, `bookmark: draft`) rather than a freeform design note, per `00_Admin_and_Decisions/FileClasses/DesignIdea.md` and `CLAUDE.md`.
- Technical check against settled architecture (commentary, not author text):
  - **SKOS inheritance.** `skos:broadMatch` ⊑ `skos:broaderTransitive`, `skos:narrowMatch` ⊑ `skos:narrowerTransitive`, `skos:relatedMatch` ⊑ `skos:related`, `skos:exactMatch` ⊑ `skos:closeMatch` ⊑ `skos:mappingRelation` (SKOS Reference S41/S43/S44/S46). None of these entails that a child inherits its parent's mapping edge. Sparse authoring therefore needs either (a) a declared query-time closure rule, or (b) exporter-side materialisation of derived edges with a derived-vs-asserted marker. Option (b) fits the settled exporter discipline (deterministic script, fixed order, fail whole).
  - **Settled conflicts to resolve before adoption.** `exactMatch` never inside one catalog (2026-12-10 amendment); cross-catalog `exactMatch` would also pressure the one-home invariant (2026-12-07). Pair discipline (2026-12-10): at most one relation per ordered pair; `closeMatch` + `narrowMatch` on the same pair is barred. Provenance on edges needs either reification (RDF-star / `rdf:Statement`) plus a Turtle-vs-TriG format decision, or ledger-carried fields mapped by the exporter allowlist (schema + allowlist + module in one edit, 2026-12-12 rule). `confidenceLevel` already exists as an object property to `ConfidenceLevel` individuals (2026-11-28) — do not mint a parallel "confidence tier".
  - **Rubric self-check.** The `closeMatch` example (`legal:FraudulentMisrepresentation ↔ hub:EpistemicDistortion`) reads as subtype/instantiation by the `narrowMatch` row's own condition; the `exactMatch` example (`UnauthorizedDataDisclosure ↔ UnlawfulDisclosureOfPII`) fails the interchangeability condition (authorised/unlawful and unauthorised/lawful are both possible). The rubric needs examples that pass their own row, or the rows need tightening.
  - **Guardrail D is the strongest contribution.** Backward check tests hub exclusions, not spoke resemblance. Disagreements on predicate strength should be recorded, not collapsed.
- Placement in Design Guide (when rewritten): new numbered section after §2, working title *Mapping between layers: hub, spoke, and the alignment pass*. Do not append to §2 (which would silently re-baseline the 2026-11-24 commitments list).

### 2026-12-14 — Provenance clarified (author)
- Author confirmed the pasted text came from Gemini (Google; model selection "auto", probably Flash or Flash-Lite; exact variant not confirmed). Original Gemini session not recorded. Attribution in Original wording updated to match.

## Follow-on notes
- 

## Related
- [[HO-II.d.3 Hub and Spoke Pattern]]
- [[HO-II.d Perspective - Ten Optional Properties]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[Handoff - Catalog Partitioning and Run Outputs]]
- [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]]
- [[Decisions_Log]]
- [[HO-II.e Missingness Statuses and Domain Profiles]]
- [[_Harm Ontology v0.03.01 Bookmark Index]]
