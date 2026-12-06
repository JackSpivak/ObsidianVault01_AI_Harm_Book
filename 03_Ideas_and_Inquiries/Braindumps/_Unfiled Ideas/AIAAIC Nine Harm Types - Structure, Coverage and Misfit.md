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
  - ontology/taxonomy
  - research/aiaaic
aliases:
  - AIAAIC taxonomy structure
  - Nine harm types
created: 2026-12-06 3:08 PM
---

# AIAAIC Nine Harm Types - Structure, Coverage and Misfit

## Why this is distinct
- It reads the AIAAIC taxonomy structurally rather than as a list: what its nine types cut, how the 69 specific harms distribute, and where the cut fails against the 13 cross-perspective families. The vault already compares AIAAIC as an **incident repository** ([[AIID and OECD AIM - Comparison with AIAAIC]]) but had no account of its **taxonomy**.
- It documents three defects that matter for import: a mechanism leak, a wobbling bearer scope, and a non-exclusivity disclaimer placed at the wrong level.

## Anticipated direction
- Use it as the evidence base for [[Design Idea - Import AIAAIC as a Graded SKOS Catalog]].
- Check the counts against Appendix A directly if the taxonomy is ever cited in the book.

## Conceptual territory
- Substrate-axis harm taxonomies; `hovoc:PerspectivalHarmCategory`; the 13-family cross-perspective table; AI incident annotation practice.

## Summary
- **Two levels only.** Nine *harm types*, 69 *specific harms*. Their term is "harm type", not "family". A harm is "physical, psychological or other form of damage to third-parties" from an AI, algorithmic or automation system.
- **Lopsided distribution.** Specific harms per type: Autonomy 4, Physical 4, Psychological 11, Reputational 2, Financial and Business 7, Human Rights 11, Societal and Cultural 15, Political and Economic 7, Environmental 8. Rights and society hold 26 of 69; reputation holds 2. It is a rights-and-society incident vocabulary with a physical/psychological floor.
- **Coverage against the 13 families.** By named top-level type, 7 of 13 (physical, psychological, normative, environmental, autonomy, reputational, political). By presence somewhere among the 69, 12 of 13 — only existential is wholly absent.
- **Mechanism leak.** Three specifics are causes wearing harm labels: *Coercion/manipulation*, *Over-reliance*, *Increased competition*. The paper frames the taxonomy as harms "as distinguished from causes or risks", so this is a live inconsistency.
- **Bearer wobble.** Harm is defined as damage to third parties, yet *Self-harm* is a specific harm and *Business operations damage* covers the operator. The bearer is sometimes the victim, sometimes any affected entity.
- **Non-exclusivity at the wrong level.** The paper says the *specific harms* are not mutually exclusive, but the overlap is worse at type level: *Societal and Cultural* is defined as harms to "societies, communities and economies", which is also Financial and Business and also Political and Economic.
- **Economic substrate cut twice.** Business finance sits in *Financial and Business*, macro-economic instability in *Political and Economic*, and personal economic loss scattered across Autonomy, Human Rights and Societal.
- **Modality in prose.** "Actual or potential" appears inside definitions with no field.

## Original wording
> "AIAAIC harm families:"
- **Attribution:** Author
- **Source:** Copilot chat, 2026-12-05 00:06 — [[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]

> "now compare the AIAAIC harm families with those identified above"
- **Attribution:** Author
- **Source:** Copilot chat, 2026-12-05 00:12 — [[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]

- **External references:** Abercrombie, Benbouzid, Giudici, Golpayegani, Hernandez, Noro, Pandit, Paraschou, Pownall, Prajapati, Sayre, Sengupta, Suriyawongkul, Thelot, Vei & Waltersdorfer, *A Collaborative, Human-Centred Taxonomy of AI, Algorithmic, and Automation Harms*, arXiv:2407.01294v2 (9 Nov 2024), §4 and Appendix A — https://arxiv.org/abs/2407.01294. Verified: the HTML was fetched and the 69 definitions read at source.

## Real-world examples
- *Personal health deterioration* (Physical) and *Damage to public health* (Societal and Cultural) are the paper's own worked example of one harm at two bearer scales. It shows the taxonomy is really cutting bearer scale inside a damage-kind axis.
- *Loss of life … including extinction or cessation* (Physical, A.2) is the only trace of the existential family in the whole taxonomy, and it sits inside a definition about individuals.

## Why it matters to the book
> [!todo] needs author review

## Open questions
- Is the 7-of-13 / 12-of-13 pair the right way to report coverage, or does it invite a spurious precision?
- Do the three mechanism-like specifics belong in a harm catalog at all, or only in the causal layer?
- Should the "13-family" label replace "12-family" in the vault's own notes, or stay as a corrected aside?

## Related
- [[Design Idea - Import AIAAIC as a Graded SKOS Catalog]]
- [[Harm Grammar - Value Axis, Substrate Axis and Six Working Terms]]
- [[AIID and OECD AIM - Comparison with AIAAIC]]
- [[Interdisciplinary_Harm_Ontology_Compendium v2]]

## Confirmation
- **Kind:** ontology (provisional; confirmed by the author only)
- **kind_status:** provisional
- **Source:** (none yet)
- **Author's words:** (none)
- **Date confirmed:** (none)
