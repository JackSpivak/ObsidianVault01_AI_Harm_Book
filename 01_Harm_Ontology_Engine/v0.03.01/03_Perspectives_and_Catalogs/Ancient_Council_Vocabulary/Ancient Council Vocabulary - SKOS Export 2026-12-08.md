---
type: vocabulary-export
status: complete
vocabulary: ancient-council
run_id: "hovoc-v4-ancient-council-20261208-01"
scheme_iri: "https://w3id.org/hovoc/ancient-council/scheme"
created: 2026-12-08
tags:
  - ontology/harm
  - ontology/vocabulary
  - ontology/skos
  - vocabulary/ancient-council
aliases:
  - Ancient Council SKOS Export
  - HOVOC V4 Ancient Council
---

# Ancient Council Vocabulary - SKOS export 2026-12-08

SKOS/Turtle export of the HOVOC V4 run `hovoc-v4-ancient-council-20261208-01`: 31 harm concepts from an 11-member ancient council, exported from the pipeline ledger on 2026-12-08. This note records what was exported, the three normalisations applied at export time, and what the export does *not* claim.

## Artifacts

| Artifact | Location |
| --- | --- |
| Ledger (authoritative) | `copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261208-01.ledger.json` |
| Turtle export | `copilot/runs/harm_pipeline_runs/hovoc-v4-ancient-council-20261208-01.ttl` |
| Concept notes | `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Ancient_Council_Vocabulary/Concepts/` |
| Base view | [[Ancient Council Vocabulary.base]] |

The `.ttl` is 85.5 KB, 1,293 lines, UTF-8 without BOM, 1,189 triples. The ledger stays authoritative: concepts, examples, history notes and dissents are edited there, and the Turtle is regenerated from it rather than hand-edited.

## Shape

| Resource | Count | IRI pattern |
| --- | --- | --- |
| `skos:ConceptScheme` | 1 | `:scheme` |
| `skos:Concept` | 31 | `:CP-01` … `:CP-31` |
| `hovoc:CouncilMember` | 11 | `:R-01` … `:R-11` |
| `hovoc:RawInventoryItem` | 35 | `:RI-01` … `:RI-35` |
| `hovoc:IterationPass` | 2 | `:pass-1`, `:pass-2` |
| `hovoc:Dissent` | 5 | `:D-01` … `:D-05` |

Prefixes: `skos:`, `dcterms:`, `xsd:`, `hovoc: <https://w3id.org/hovoc/def#>`, default `: <https://w3id.org/hovoc/ancient-council/>`. Literals are `@en`; dates are `xsd:date`; counts and yields are typed `xsd:integer`, `xsd:decimal`, `xsd:boolean`.

The hierarchy is deliberately sparse: 4 parent-child edges (`CP-01 → CP-02`, `CP-05 → CP-06`, `CP-08 → CP-09`, `CP-26 → CP-27`), so 27 of 31 concepts are `skos:hasTopConcept`. No intermediate level was invented to make the tree look balanced; traditions are related across the scheme by `skos:related` and `skos:closeMatch`, not by forcing shared parents.

## Export decisions

1. **`skos:related` and `skos:closeMatch` are symmetrized.** The ledger records only the direction each council figure asserted (16 one-way `related` pairs, 4 one-way `closeMatch` pairs). SKOS declares both `owl:SymmetricProperty`, so the inverse triples are emitted and the header states this. The assertion direction survives in the ledger.
2. **One `skos:related` link was dropped.** `CP-08 → CP-09` duplicates a `skos:narrower` path and violates SKOS integrity condition S27 (`skos:related` is disjoint with `skos:broaderTransitive`). It stays in the ledger; the Turtle header records the omission.
3. **No concept was merged across traditions.** Contested cases are exported as `hovoc:Dissent` resources naming the concepts and the opposing traditions, notably `D-01` (akrasia: Aristotelian vs Imperial Stoic) and `D-04` (fear of death: Epicurean vs Vajrayana). `skos:closeMatch` is used only for intra-scheme similarity, never as identity.

The concept notes under `Concepts/` mirror the ledger's asserted links, so a `related` link can be one-way there while the Turtle carries both directions. Neither view is wrong: the ledger is the assertion record, the Turtle is the SKOS-conformant graph.

## Validation performed

Structural and content checks both return zero errors:

- Structure: prefixes declared and used, 85 distinct subject blocks, all 15 spec properties per concept, 1–3 examples, single-valued predicates once, every `:CP-xx`/`:R-xx`/`:RI-xx`/`:D-xx`/`:pass-n` reference resolving, broader↔narrower symmetry, `skos:hasTopConcept` exactly on the 27 roots, terminators and quotes balanced, `xsd:` lexical forms valid, no duplicate labels, spec word limits respected.
- Content: every field cross-checked against the ledger for all concepts, council members, inventory items, passes, dissents and the scheme node.

**Not** done: no RDF parser was available on the machine (no Python, Node or .NET SDK), so the file was never parsed by rdflib or Jena. If it is to be published, run `py -m pip install rdflib` and parse it once before release.

## What this export does not claim

- **Namespace superseded 2026-12-09.** The `hovoc: <https://w3id.org/hovoc/def#>` prefix used above is retired. Property definitions now live in `ho:` ([[ho-def.ttl]]; [[Decisions_Log]] 2026-12-09), and `hovoc:` denotes only individuals: this catalog scheme and its categories, members, raw items and passes. This note and its `.ttl` are kept as the record of the 2026-12-08 run; they are not the current namespace convention, and any re-export goes through `05-exporter`.
- **Not yet the vocabulary layer's final shape.** The export uses one `skos:ConceptScheme` per run, as the V4 ledger schema does. Decision A in [[Handoff - Hub and Spoke Tradition Vocabulary]] (one home catalog per perspective, `closeMatch` the only sharing edge) would split this into per-perspective catalogs. No such split has been made, and no `skos:inScheme` has been minted into the model.
- **IRIs are unregistered.** `https://w3id.org/hovoc/…` is a placeholder namespace with no w3id redirect; the IRIs do not resolve yet. Do not cite them as dereferenceable.
- **Saturation is not claimed.** Pass 1's original `inter_council_saturation` claim was withdrawn in stage 04 after the coverage audit; both passes export `saturationGate "not_reached"` with the correction in `skos:note`.
- **Metadata is complete, not reviewed.** Every concept is `metadata_complete`; none is `reviewed` or `approved`.

## Browsing

![[Ancient Council Vocabulary.base#All concepts]]

![[Ancient Council Vocabulary.base#By tradition]]

## Related

- [[Handoff - Hub and Spoke Tradition Vocabulary]] — catalog, scheme and `closeMatch` decisions this export sits under.
- [[HO-012 Classical Philosophy Harm Taxonomy]] — earlier classical taxonomy work.
