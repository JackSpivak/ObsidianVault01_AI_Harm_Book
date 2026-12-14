---
type: design-note
status: draft
version: v0.03.01
created: 2026-12-14
tags: [harm-ontology, design-note, hub-and-spoke, skos, mapping, alignment, llm]
related:
  - "[[HO-II.d.3 Hub and Spoke Pattern]]"
  - "[[HO-II.d Perspective - Ten Optional Properties]]"
  - "[[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]"
  - "[[Handoff - Hub and Spoke Tradition Vocabulary]]"
  - "[[Handoff - Catalog Partitioning and Run Outputs]]"
  - "[[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]]"
  - "[[Decisions_Log]]"
---

# Design Note: Hub and Spoke Mapping Edges — Sparse Authoring and LLM Alignment (open)

Status: **Draft.** Nothing in this note is a settled decision unless it links to an entry in [[Decisions_Log]]. The author's text in §1 is reproduced verbatim and is not edited; everything outside it is commentary and is marked as such.

Scope: whether every leaf in a spoke vocabulary needs its own `*Match` edge into the hub, and whether an LLM can assert those edges responsibly when both vocabularies carry rich narrative descriptions. This is the mapping-edge layer of the hub and spoke pattern — not the hub/spoke split itself, which is [[HO-II.d.3 Hub and Spoke Pattern]].

---

## 1. Author text (verbatim, supplied 2026-12-14)

In a Hub and Spoke design would need to generate individual \*Match skos: properties to map each "leaf" concept in a spoke vocabulary to generalized concepts in the hub?

if there is a corpus of rich text descriptive narrative for each branch and leaf concept in both spoke and hub vocabularies could a llm make these \*Match edges responsibly?

Yes to both, with two important architectural refinements:

> 1. **You do not need to map every leaf individually if a branch already maps cleanly.** Because SKOS hierarchies (skos:broader / skos:narrower) propagate context down the tree, you only need explicit \*Match links on a leaf when that leaf **diverges** from its parent's mapping (e.g., when a specific leaf shifts across hub domains or changes from skos:narrowMatch to skos:relatedMatch).  
> 2. **An LLM can generate these \*Match edges responsibly—provided it acts as a structured candidate proposer with provenance metadata, not an unverified auto-committer.**

### **1\. Pruning the Mapping Workload: Branch-Level vs. Leaf-Level**

Mapping every leaf in every spoke creates unnecessary maintenance overhead. Instead, follow a **sparse-override mapping rule**:

* **Map at the highest valid branch:** If an entire sub-tree in PeripateticPhilosophyConceptScheme (e.g., all subtypes of bodily injury) falls cleanly under hub:BodilyInjuryOrDisability, attach a single skos:narrowMatch at the branch node.
* **Map leaves only when they cross boundaries or change match semantics:** For example, under the Stoic passion **Lust / Appetite (*Epithymia*)**, most sub-types map to hub:InternalSelfGovernanceBreakdown, whereas the sub-type **Anger (*Orgē*, desire for revenge)** may also require a skos:relatedMatch to hub:RetaliatoryOrRelationalHarm. Those boundary-crossing leaves get explicit leaf-level \*Match assertions.

### **2\. How an LLM Can Generate \*Match Edges Responsibly**

When both your spoke concepts and hub concepts have rich narrative definitions (skos:definition, skos:scopeNote, hovoc:traditionHistoryNote), an LLM actually outperforms lexical string-matching tools (like LogMap or AgreementMakerLight) because philosophical and legal terms rarely share surface vocabulary.
However, unguarded LLM alignment introduces three known failure modes: **predicate inflation** (overusing skos:closeMatch when skos:relatedMatch is warranted), **context blindness** (ignoring a spoke's parent branch), and **untraceable assertions**. To prevent these, wrap the LLM pass in four guardrails:

#### **A. Pass Full Hierarchical Context (Not Isolated Labels)**

Never feed the LLM bare concept pairs. For every candidate mapping, supply:

* **Spoke Context:** Spoke scheme name \+ full ancestor path (Top Branch \> Mid Branch \> Leaf) \+ skos:definition \+ skos:scopeNote.
* **Hub Context:** Shortlisted top\-$k$ candidate hub concepts (retrieved via embedding similarity on their narrative descriptions) \+ their full hub ancestor paths \+ skos:definition \+ skos:example.

#### **B. Enforce Strict SKOS Predicate Rubrics**

Give the LLM an explicit decision rubric so it distinguishes the four SKOS mapping predicates consistently:

| Predicate | Required Semantic Condition | Example |
| :---- | :---- | :---- |
| **skos:exactMatch** | Interchangeable across *all* contexts (rare across distinct traditions; avoid unless two schemes share identical operational definitions). | sec:UnauthorizedDataDisclosure $\leftrightarrow$ legal:UnlawfulDisclosureOfPII |
| **skos:closeMatch** | Shares the same core structural impairment, even if normative framing differs. | legal:FraudulentMisrepresentation $\leftrightarrow$ hub:EpistemicDistortion |
| **skos:narrowMatch** | The spoke concept is a specific subtype or instantiation of the broader hub concept. | peri:ClandestineHarm $\rightarrow$ hub:EpistemicDistortion |
| **skos:relatedMatch** | Associative or causal link without subsumption (essential for Stoic *apoproēgmena* where the spoke denies "harm" status). | stoic:DispreferredExternalLoss $\rightarrow$ hub:PropertyLoss |
| **NO\_MATCH** | Explicit negative output option so the LLM is never forced to hallucinate weak edges. | Any spoke concept with no structural counterpart in the hub. |

#### **C. Reify or Annotate LLM-Generated Edges with Provenance (rdf:Statement or OWL/RDF-star)**

Do not mix unreviewed LLM edges directly into your canonical graph as bare triples without provenance. Either stage them in a dedicated named graph (\<urn:hovoc:staging:llm-alignments\>) or attach provenance metadata (dcterms:creator, confidence tier, and a brief skos:editorialNote explaining *why* the edge holds) so you can audit skos:relatedMatch vs. skos:closeMatch decisions before promoting them to production.

#### **D. Use Two-Pass Verification (Forward \+ Backward Check)**

Have the LLM evaluate each candidate edge in two directions:

> 1. **Spoke $\rightarrow$ Hub:** *"Given this spoke concept's narrative, which hub concept(s) capture its structural impairment?"*
> 2. **Hub $\rightarrow$ Spoke (Critique pass):** *"Given this hub concept's definition and boundaries, does this spoke concept violate any exclusion rules of the hub node?"*

Edges that survive both passes with the same predicate can be auto-staged for light review; edges where the two passes disagree on predicate strength (e.g., closeMatch vs. relatedMatch) get flagged for your manual adjudication.

---

## 2. The two claims, and the four guardrails

The note makes two claims and then supplies the mechanism for the second.

1. **Coverage claim.** Leaf-level mapping is not required where a branch maps cleanly; explicit leaf edges are needed only where a leaf diverges from its parent's mapping.
2. **Responsibility claim.** An LLM may produce these edges if it proposes candidates with provenance and is not the committer.

The mechanism is four guardrails — hierarchical context in, a predicate rubric, provenance on the edge, and a forward/backward verification pass — plus `NO_MATCH` as an explicit negative.

What adoption would cost, before any of it is judged on merit:

- A **mapping/alignment pass does not exist in v5**. Stages are 01, 02, 02b, 03, 03a, 03b, 04, 05. Mapping edges are authored nowhere today; the exporter copies grades the ledger already holds. So this is either a new stage (06) or a phase of an existing one — a pipeline-shape decision, not a detail.
- The coverage claim, as written, rests on a premise that SKOS does not supply (§4). Fixing it changes *what is asserted*, not only how much.
- The provenance guardrail collides with two settled rules on export and namespaces (§5).

## 3. Where the architecture already agrees

Three parts of the note are already the settled or proposed pattern here, and should be recorded as such rather than re-argued:

- **Cross-catalog parents use `skos:broadMatch`/`skos:narrowMatch`, and the entailed `skos:broader` is accepted.** Settled in [[Decisions_Log]] 2026-12-10 (clause 4 amendment). The note's "map at the highest valid branch" is this same mechanism applied one level up, so it needs no new licence.
- **A spoke records its mapping grade with a one-line reason.** This is already [[HO-II.d.3 Hub and Spoke Pattern]]: "its mapping grade (`skos:closeMatch`, `skos:narrowMatch`, `skos:broadMatch`, `skos:relatedMatch`) with a one-line reason". The note's rubric is a formalisation of a rule that exists.
- **Membership of a hub is a measurement of convergence, not a claim of identity.** HO-II.d.3: "Its number of spokes measures how many disciplines converge on it." This is why `NO_MATCH` is meaningful rather than a gap.

## 4. The load-bearing premise does not hold: mapping properties are not inherited

This is the one place the note's text needs correcting before it can be implemented, because the mechanism it recommends depends on an entailment SKOS does not provide.

**What SKOS actually says.** `skos:broadMatch` is a sub-property of `skos:broaderTransitive`; `skos:narrowMatch` of `skos:narrowerTransitive`; `skos:relatedMatch` of `skos:related`; `skos:exactMatch` of `skos:closeMatch`, which is of `skos:mappingRelation`. No axiom connects any mapping property to `skos:broader` in the direction of inheritance. A concept does **not** acquire its parent's mapping edge. `skos:broader` is a relation between two concepts; it is not a container whose properties flow down.

So the sentence "SKOS hierarchies propagate context down the tree" is true of *reading context* — a human or a model that looks at the ancestor path reads a leaf in the light of its branch — and false of *entailment*. Nothing in the graph will show `peri:ClandestineHarm closeMatch hov:X` because its branch carries the edge. Three consequences follow.

**4.1 Sparse authoring is a query convention, and must be stated as one.** If the rule is "a leaf inherits the mapping of its nearest mapped ancestor unless it overrides", that rule lives in whatever consumes the vocabulary. A generic SKOS consumer, a reasoner, or another team's SPARQL will not have it and will see an unmapped leaf. Anyone reading the TTL alone sees a gap where the author sees coverage.

**4.2 Materialise the closure at export, and keep authoring sparse.** The settled architecture already points this way: the exporter is a deterministic script, not a generation task ([[Decisions_Log]] 2026-12-10), and it fails whole rather than writing partial output. Pruning the *authoring* workload is the real saving; pruning the *asserted* edges buys nothing and costs invisibility. Better: authors write one edge per branch plus overrides, and the exporter expands the closure by rule, marks the derived edges, and audits the count. One rule, computed once, byte-identical each run — which is exactly what the exporter already promises.

**4.3 Override semantics must be written, and they are not one rule but three.** The note says a leaf gets an explicit edge when it "diverges". That leaves undecided:

- **Replace or union?** If the parent maps `narrowMatch` to `hov:A` and the leaf maps `closeMatch` to `hov:B`, does the leaf end up with both edges, or only its own? Replace is almost certainly intended (otherwise a boundary-crossing leaf drags its parent's hub along and "diverges" means nothing), but replace needs saying.
- **How is a checked non-inheritance recorded?** Some leaves must *not* inherit. A leaf under a clean branch that genuinely belongs to no hub needs an explicit `NO_MATCH` on the leaf; without it, sparse authoring has no way to express "reviewed and rejected". Inheritance is silent, so silence cannot mean both "not yet looked at" and "looked at, no match". Missingness statuses are already first-class in the model ([[HO-II.e Missingness Statuses and Domain Profiles]]); this is the same distinction and should reuse it.
- **What if the divergence is one level up?** A mid-branch that maps cleanly except for one child, whose child in turn is fine: the override has to attach at the divergence point, not at the leaf, or the rule needs a "nearest mapped ancestor" definition that tolerates gaps.

**4.4 The hub is not always a generalization.** The note's phrasing — "generalized concepts in the hub" — narrows the pattern to one grade. HO-II.d.3 defines a hub as one shared idea across disciplines, with the spoke holding one discipline's version; the grade can be `closeMatch`, `narrowMatch`, `broadMatch` or `relatedMatch` depending on scope difference. If the hub is modelled as a generalization and leaves as subtypes, then `narrowMatch` becomes the default and `relatedMatch` becomes an exception — which is the opposite of the Stoic *apoproēgmena* case the note itself raises, where the spoke denies harm status and the link can only be associative. Both readings can be held, but the note should say which one the branch-level rule assumes, because "falls cleanly under" only makes sense on the generalization reading.

## 5. Conflicts with settled decisions

| The note says | What is settled | What has to give |
|---|---|---|
| `skos:exactMatch` is an available grade across traditions, "rare" but permitted when operational definitions are identical | 2026-12-07: one home per category, no shared harm categories. 2026-12-10: `exactMatch` is never asserted inside one catalog, because two IRIs for one category contradict one home, and transitivity (S46) would let a chain collapse a branch | The ban is written for *inside* a catalog. Across catalogs it is unaddressed, and `exactMatch` across them asserts the same thing one level out — one category with two IRIs, now in two homes. Either the grade is barred across catalogs too, or the one-home invariant gets an exception for genuinely shared categories. The note's own example does not survive its own test: *unauthorized* disclosure and *unlawful* disclosure are not interchangeable (unauthorised is a security relation, unlawful a legal one; something can be unlawful and authorised, or unauthorised and lawful), so it is at best `closeMatch` |
| A leaf "may also require a `skos:relatedMatch`" while carrying a `narrowMatch` | 2026-12-10 pair discipline: at most one relation per ordered pair; `skos:related` is disjoint with `skos:broaderTransitive` (S27), and `broadMatch`/`narrowMatch` are sub-properties of the transitive form | Fine as written only because the two edges go to *different* hubs. On the same pair it is inconsistent, and the note should say so — the "also" is a different target, not an additional grade |
| Provenance as `dcterms:creator` + confidence tier, or a staging named graph | 2026-12-09: the exporter emits only predicates declared in `ho-def.ttl` or W3C-owned ones, maps every populated ledger field or excludes it, and fails whole. 2026-11-28: `confidenceLevel` is an object property to `ConfidenceLevel` individuals, distinct from `epistemicStatus`. 2026-12-12: a new ledger field lands in schema, exporter allowlist and module in one edit | Three separate costs. (a) **Named graphs need a format decision**: the exporter writes Turtle, which has no named graphs; `<urn:…:staging:…>` requires TriG or N-Quads and a second output path. (b) **`dcterms:creator` on an edge needs reification** (RDF-star or `rdf:Statement`), which changes the subject structure and the export template — non-trivial for a script that emits fixed blocks in fixed order. (c) **A "confidence tier" already exists** as `confidenceLevel`; minting a parallel field re-opens a settled model choice |
| `hub:` as a prefix | 2026-12-09 names exactly two namespaces: `ho:` for schema and properties, `hovoc:` for vocabulary individuals only. HO-II.d.3 uses `hov:` for hubs and is `status: stub`, with scheme naming listed as an open question | A third prefix is a namespace decision, not a convention. Also, `PeripateticPhilosophyConceptScheme`, `peri:` and `stoic:` have no counterpart here: *Peripatetic* is a `hovoc:tradition` value on a council member, and catalogs are keyed to perspectives, not to schools |
| Top-*k* retrieval, then `NO_MATCH` if nothing fits | No retrieval mechanism exists in the pipeline | A hub outside the retrieved *k* produces a confident-looking `NO_MATCH`. The negative is honest about the model's belief and silent about the search's recall, which is the failure mode `NO_MATCH` was introduced to prevent, moved one step earlier |

## 6. The rubric does not yet pass its own test

Two of the five rows, read against the row above them, come out differently than the table says:

- **`closeMatch` example.** `legal:FraudulentMisrepresentation` against `hub:EpistemicDistortion` — fraud is a species of the hub's genus, so by the `narrowMatch` row's own wording ("a specific subtype or instantiation") this is `narrowMatch`, not `closeMatch`. If the intended reading is "the hub is not a genus, it is a cross-discipline idea", then `narrowMatch` is the wrong row to have written that way and §4.4 applies.
- **`exactMatch` example.** As above, not interchangeable — the row judges it correctly as rare and then supplies an instance that fails its own condition.

A rubric whose examples cannot be classified by the rubric cannot gate a run: it will pass anything, because any answer the model gives can be defended by pointing at one of the rows. The vault's precedent for fixing this shape is G-C7/G-C8 (2026-12-11): a critique must quote the wording it faults, and its type must carry evidence specific to that type. The same move applies here — a `closeMatch` proposal must quote the *hub's* definition and show which exclusion it does not violate, not just assert similarity.

Related: **predicate inflation** is named as a failure mode, and the rubric as written invites it, because `closeMatch` is the row with the softest condition ("shares the same core structural impairment") and the loosest example. The ordering that resists inflation is the one the note already implies but does not state as a rule: try `exactMatch` first and expect to fail, then `narrowMatch`/`broadMatch` (which carry entailments and can be checked), then `relatedMatch`, then `NO_MATCH` — with `closeMatch` as the last resort rather than the default. The checkable grades should be tried before the unfalsifiable one.

## 7. What the guardrails are worth

- **A (full hierarchical context).** Right, and cheap. One qualification: the ancestor path must be the *stated* path, and where a branch inherits a mapping (§4.2) the path shown to the model should be the one the reader will see, or the model will reason about a tree the graph does not contain.
- **B (rubric).** Necessary, and not yet sufficient (§6). The rubric is the part that must become a gate with a name and a mechanical check wherever the check exists — pair discipline and disjointness are scriptable; "shares a structural impairment" is not.
- **C (provenance).** Correct in principle, expensive in this architecture (§5). The cheap version that survives the rules: provenance rides on the **ledger record**, not the triple — edge-level fields in the ledger plus an exporter rule that either emits a declared annotation or excludes the field openly, which is the pattern the coverage gate already enforces. Reifying edges is the honest end state only if a query needs to attach statements to a specific edge.
- **D (two-pass).** The strongest idea in the note. The backward pass is the only mechanism proposed that tests the hub's *exclusions* rather than the spoke's resemblance — which is where cross-tradition mapping actually fails, and where the "context blindness" failure mode lives. Keep the disagreement as a record rather than downgrading it silently: a predicate-strength disagreement is data about the pair.
- **`NO_MATCH`.** Has precedent in two places: missingness statuses (a first-class statement that something was not found) and the dissent rule (a null result is valid only with a named reason). Both say the same thing — a negative must be recorded, not absent — and both are already settled or near-settled.

## 8. Open items

1. **Closure rule.** Replace or union at override; where the override attaches; what "nearest mapped ancestor" means across a gap. (§4.3)
2. **Checked non-inheritance.** An explicit `NO_MATCH` on a leaf that would otherwise inherit, so silence cannot mean both "unreviewed" and "reviewed". (§4.3)
3. **Derived-edge marking.** Whether inherited edges are emitted and, if so, how a reader tells asserted from derived (a note property, an editorial note, or the provenance mechanism of §5).
4. **`exactMatch` across catalogs.** Barred, or an exception to one-home-per-category. (§5)
5. **Hub namespace.** `hov:` as HO-II.d.3 has it, a new `hub:`, or a place inside `hovoc:`. (§5)
6. **Retrieval and recall.** What the candidate set is, whether top-*k* is enough, and how the retrieved set is recorded so a `NO_MATCH` can be audited against it. (§5)
7. **Pipeline placement.** New stage 06, a phase of 04, or part of 03b — and whether mapping runs per perspective (as catalogs do) or across the whole vocabulary at once.
8. **Provenance granularity.** Edge-level reification, ledger-level fields, or concept-level `ontologyHistoryNote`; the first is most honest and most expensive.
9. **Adjudication.** Who decides when the two passes disagree on predicate strength — the author, a council, or a rule.
10. **Rubric repair.** Rewrite the rows so each condition is checkable and each example passes its own row, then decide which conditions are scriptable gates. (§6)

## 9. How this enters the Design Guide

Not by appending to §2. The Design Guide's §2 is a five-item list of commitments from 2026-11-24, and adding a sixth item about mapping mechanics would silently re-baseline a list that predates the SKOS layer, the namespace split and v5. When the Guide is rewritten, this note belongs in a **new numbered section after §2** — working title *Mapping between layers: hub, spoke, and the alignment pass* — holding: the sparse-authoring rule with its closure (§4.1–4.3), the predicate order that resists inflation (§6), the provenance requirement in its ledger form (§7C), and the two-pass test (§7D). The remaining items stay here as open until settled.

Cross-links the rewrite will need: [[HO-II.d.3 Hub and Spoke Pattern]] (the pattern itself), [[Handoff - Hub and Spoke Tradition Vocabulary]] (mapping grades already in use), [[Handoff - Catalog Partitioning and Run Outputs]] (why the catalog is the unit), and the 2026-12-07 and 2026-12-10 rows of [[Decisions_Log]] (the mapping invariants this note must not break).

---

## Provenance and original wording

The verbatim text is §1 and is not repeated here. It is the note's Original wording for the rules that follow from it.

- **Attribution:** supplied by the author, 2026-12-14. The text's own authorship — the author's words, or a model's answer pasted as material — is **not stated and is not guessed**; the provenance rule is that this is asked. Two markers suggest a model answer (the "Yes to both, with two important architectural refinements" construction, and the invented concept-scheme and prefix names in the examples), which is why the question is recorded rather than resolved.
- **Source:** this chat, Obsidian Copilot agent session, 2026-12-14 — [[agent__where_do_high_level_design_commitments_currently_live@20261214_001259|chat transcript]].
- **External references:** W3C SKOS Reference (sub-property axioms for the mapping properties, `skos:related` disjointness with `skos:broaderTransitive`, transitivity of `skos:exactMatch`); the section numbers already cited in [[Decisions_Log]] 2026-12-10 (S22, S27, S41, S44, S46) apply unchanged.
