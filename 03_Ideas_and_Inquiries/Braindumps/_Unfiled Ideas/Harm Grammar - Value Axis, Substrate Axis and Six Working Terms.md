---
fileClass: Idea
type: idea
status: seed
bookmark: draft
kind: ontology
kind_status: provisional
canonical_id:
territory: new
tags:
  - ontology/vocabulary
  - ontology/taxonomy
aliases:
  - Harm grammar
  - Value axis and substrate axis
created: 2026-12-06 3:05 PM
---

# Harm Grammar - Value Axis, Substrate Axis and Six Working Terms

## Why this is distinct
- It separates two axes that most harm taxonomies conflate: an **axis of value** (what kind of thing is set back — experience, welfare, rights, relationship, system, ecology) and an **axis of substrate** (what bearer is damaged — body, mind, property, reputation, institution, environment). Frameworks that look incompatible are mostly different cuts across those two.
- It gives six distinct names so that "harm category" and "cause category" stop doing double duty: harm domain, harm meta-category, harm modality, causal role typology, causal architecture, attribution standard.

## Anticipated direction
- Adopt the six terms in the vocabulary layer rather than in OWL. "Harm domain" names the substrate list; "harm meta-category" names the Compendium's five; "harm grammar" is the umbrella for the combined scheme.
- Check each of the seven council vocabularies, the Compendium's five, AIAAIC's nine and Langham's seven against the six slots, and record which slots each one refuses to fill.

## Conceptual territory
- The vocabulary layer of v0.03.01 (`hovoc:` catalogs), the five meta-categories of [[Interdisciplinary_Harm_Ontology_Compendium v2]], AIAAIC's nine substrate types, and the factor/role model in [[HO-I.a Factor and CausalRole]].

## Summary
- **Harm domain** — the substrate axis: physical, psychological, material, relational, reputational, epistemic, environmental, political, cultural.
- **Harm meta-category** (or **harm grammar**) — the value axis: experiential, welfare/interest, deontological/rights, teleological/deprivation, systemic/cybernetic. This is what the Compendium's five top-level categories are.
- **Harm modality** — actual or potential, acute or chronic or latent, individual or collective, perceived or unperceived, reversible or irreversible. These cut across every domain.
- **Causal role typology** — what part a factor plays: trigger, enabler, amplifier, conduit, proximate, distal, contributing, omission.
- **Causal architecture** — how factors combine: linear chain, conjunctive assembly, feedback loop, cascade, structural field.
- **Attribution standard** — how a causal claim is warranted: counterfactual, probabilistic, mechanistic, interventionist, legal-normative.
- Umbrella terms: **harm taxonomy** for the categories, **harm aetiology** for the causes, **harm grammar** for the combined scheme.
- The analysis also corrects a vault habit: the table usually called "the 12-family table" has **13 rows** (core 5, widespread 4, tradition-specific 4), and the count matters when coverage is tallied.

## Original wording
> "please redo this with two additional explicit requirements
>
> Use LLM background and training to find additional framing perspectives
> Use web search to find additional framing perspectives
> keep track of which perspectives and framings are from particular perspectives/tradition/schools of thought and create a column containing one or more of these for each category"
- **Attribution:** Author
- **Source:** Copilot chat, 2026-12-03 22:26 — [[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]
- **External references:** [[Interdisciplinary_Harm_Ontology_Compendium v2]]; Abercrombie et al., arXiv:2407.01294 (AIAAIC); Langham et al. 2016 (gambling harm); Glover et al. 2020 (Lorenc & Oliver equity harms).

## Real-world examples
- AIAAIC's nine are a substrate cut; the Compendium's five are a value cut; Langham's seven are a substrate cut. None of the three is wrong, and none reduces to another.

## Why it matters to the book
> [!todo] needs author review

## Open questions
- Does "harm domain" duplicate the existing `ho:SubstrateHarm` list (somatic, psychological, pecuniary, normative status), or is it the broader umbrella?
- Is "grammar" the right umbrella term, or does it promise more formal structure than the scheme has?
- Should causal role typology and attribution standard live in the same naming scheme as the harm terms, or in a separate aetiology note?

## Related
- [[The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills]]
- [[AIAAIC Nine Harm Types - Structure, Coverage and Misfit]]
- [[Interdisciplinary_Harm_Ontology_Compendium v2]]
- [[HO-I.a Factor and CausalRole]]

## Confirmation
- **Kind:** ontology (provisional; confirmed by the author only)
- **kind_status:** provisional
- **Source:** (none yet)
- **Author's words:** (none)
- **Date confirmed:** (none)
