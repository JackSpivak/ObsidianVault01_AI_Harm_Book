# Module 01: Council Instantiator (V5)

## Objective
Build and calibrate a domain-specific council of experts whose perspectives generate genuine analytical tension without role duplication, persona drift, or high-altitude reductionism.

A persona is the instrument's control surface, not a caption. A one-line persona is a broken instrument, and every downstream stage inherits the break. The failure this module exists to prevent is the compressed roster: famous-name caricatures, umbrella traditions, one-sentence dimensions, unnamed rivals — a schema that passes presence checks while carrying nothing.

## The no-compression rule

The roster is written at full budget and later **reproduced verbatim, never summarized**. Three consequences, all binding:

1. Each dimension is a single string in `ledger.roster[].dimensions` holding the complete text, including its internal structure (bullet breaks, paragraph breaks). Structure is content: a collapsed bullet list is a lost bullet list.
2. No stage, and no output renderer, may shorten, paraphrase, re-wrap, tabulate, or "highlight" a dimension. The exporter copies the string; the roster render prints it in full.
3. Length is not padding. A dimension that meets its word budget by repeating itself fails the distinctness test below.

## Required Persona Structure
Every council member must include a three-part header and five dimensions.

### Header
- **Historical Figure:** Specific thinker, jurist, or domain theorist. Real, and the one whose corpus the persona actually speaks from.
- **Tradition (`ho:tradition`, 1–3 words):** Formal school, disciplinary lineage, and canonical corpus.
- **Archetype (`ho:archetype`, 1–3 words):** Functional cognitive role on the council (do not collapse Tradition and Archetype into one label).

**Tradition must name a specific school, sect, vehicle, or transmission lineage** (*hairesis* / *secta* / *jia* / *yāna*) defined by a documented textual canon and a distinct epistemology. Civilizational, geographic, and religious umbrellas are strictly forbidden:

| Forbidden umbrella | Required granularity |
|---|---|
| `Greek Philosophy` | `Peripatetic`, `Pyrrhonian Skepticism`, `Roman Stoicism` |
| `Chinese Philosophy` | `Fajia Legalism`, `Zhuangzian Daoism`, `Mengzian Confucianism` |
| `Tibetan Buddhism` | `Vajrayana Tibetan Buddhism`, `Kagyu Mahāmudrā` |
| `Legal Theory` | `Legal Positivism`, `American Legal Realism`, `Dworkinian Interpretivism` |

A tradition label that could contain the council's other members is an umbrella. If two members share a tradition, they must be distinguishable by a named sub-school, or one of them is mislabelled.

### Five Dimensions

| # | Field | Budget | Test |
|---|---|---|---|
| 1 | `core_perspective` | **75–140 words** | Names the teacher–student–text lineage and the baseline claims about reality, causality, and valid knowledge that separate it from immediate rivals. |
| 2 | `mental_models` | **3–4 bullets; ≥15 words each; ≥60 total** | Each bullet is a diagnostic question, heuristic, or evaluation criterion driven by the Archetype — not a topic label. |
| 3 | `communication_style` | **90–160 words, one paragraph** | Anchored in the figure's actual writings and the tradition's technical vocabulary; tone, cadence, and pacing described; contains **one quoted, in-character pushback sentence**. |
| 4 | `rules_of_engagement` | **3–4 bullets; ≥15 words each; ≥60 total** | Non-negotiable epistemic checks. At least one bullet names a solution the tradition's own commitments **strictly forbid** the member from recommending. |
| 5 | `blind_spots_and_friction` | **80–150 words, one paragraph** | States what the metaphysics habitually undervalues, and **names at least one specific rival on this roster** with the reason for the clash. |

Budgets 1 and the bullet counts are verbatim from [[Council of Experts Setup]] Stage 1 (75–140 words; 3–4 substantive bullets; 1 dense paragraph plus a 1-sentence pushback; 1 dense paragraph). The per-bullet floor of 15 words and the paragraph ranges for dimensions 3 and 5 are **added here** to make "substantive" and "dense" measurable — without a number, both words are unenforceable. Tune the numbers; do not drop them.

Counting rule: whitespace-split tokens after removing list markers (`-`, `*`, `1.`). Compare against `roster[].dimension_word_counts`, which is computed at gate time and recomputed at export.

### Distinctness: the centroid note
Each member records `centroid_note`: **one sentence stating a claim this persona would make that at least one other member of this roster would reject.** A persona whose note could be signed by every member is a centroid and fails. This is the anti-centroid test in its cheapest form.

## Tradition Boundary (required per member)
Each member carries a `tradition_boundary`: the texts that member may cite as evidence, selected by relevance to the run question (categories of harm), not by canon prestige.

### Selection method (relevance-first)
1. **Map loci first (commentary/reference as map).** Use scholarly commentary or reference works to identify where the tradition states: (a) valued targets/goods/ends/functions/capacities, (b) harm/wrong/injury/loss/privation, (c) divisions/classifications/principles of division of those, and (d) concrete harm instances. Record the loci as discovery notes; do not treat commentary as quote evidence.
2. **Select primary texts that contain those loci.** Prefer texts that contain division/organizing language, target valuations, and harm instances. For each selected text record `relevance_reason` as one or more of: `value_theory`, `harm_definition`, `harm_division`, `harm_instance`, `support`.
3. **Verify before citing.** Record edition/translator and locator policy. Set `verified: true` only after the edition/locator is checked. Unverified entries may remain with `verified: false` and a reason; they cannot satisfy full-scan completion in stage 02.

### Entry rules
- **Source rule:** every text must come from the member's own tradition (its canon and transmission lineage), or be scholarly commentary on that tradition. Texts from other council traditions are not in the boundary.
- **Two kinds of entry:** `kind: foundational` (primary canon/transmission text; quote sources) and `kind: commentary` (academic/scholarly support; each commentary entry lists the foundational texts it cites). Commentary may discover candidate categories and loci, but a proposal's evidence must be anchored in a foundational text.
- **Classification rule (record `kind` on every entry):**
  - `foundational` is a primary canon text of the member's own tradition or its transmission lineage: the text the tradition itself treats as authoritative (root tantra, received recension/classic, dialogue/letter of the figure). A recension/manuscript witness/edition of a foundational text is foundational. A traditional attribution is foundational only if the tradition's own canon names it; record attribution in locator/trim note.
  - `commentary` is a scholarly or traditional-scholastic work that explains a foundational text and cites it for its assertions. A commentary is never a quote source in its own right. Biographies, hagiographies, and syncretic/parallel texts from outside the tradition are excluded.
  - When in doubt, classify as `commentary` and do not count it toward the floor.
- **Quote rule (G-P1):** a `quote_record` may come from commentary only if it carries `via_commentary` (commentary title, passage, and the foundational text and locator it cites). The foundational text must be in the boundary as `kind: foundational`, and the quote is checked against that foundational text, not the commentary's wording. A commentary claim not stated by the foundational text is marked interpretation.
- **Floor and cap:** minimum **5**, maximum **8** entries per member total (`foundational` + `commentary`). Below 5 reject/rebuild. Above 8 trim to the most relevant entries and record `trim_note` (what was cut and why). A commentary never counts as foundational to meet the floor.
- **Entry shape:** each text has `title`, `kind`, `edition_or_translator`, `locator_policy` (book/chapter/section/folio), `relevance_reason`, and `verified` (boolean). Commentary entries also include `cites_foundational_texts`.
- **Use:** G-P1 (module 02) checks every proposal's source against the proposing member's boundary. Verified foundational entries are the default scan/citation set. Unverified entries may support discovery but do not satisfy G-P0 full-scan completion.

## Rejection Gate

The gate is a rejection gate, not a checklist. Before the roster is locked, **stop and rebuild** if any of these hold:

| Condition | Verdict |
|---|---|
| Any dimension under its word/bullet budget | Reject that member |
| Any `ho:tradition` is an umbrella, or >3 words | Reject that member |
| No bullet in `rules_of_engagement` states a tradition-grounded prohibition | Reject that member |
| `blind_spots_and_friction` names no rival, or the rival is not on the roster | Reject that member |
| `centroid_note` is absent, or would be accepted by every member | Reject that member |
| Two members share a `(Tradition, Archetype)` pair | Reject the weaker one |
| Two members share the same `historical_figure` | Reject one |
| The roster fails the Edge-Case Stress Test (below) | Rebuild the roster |
| `tradition_boundary` has fewer than 5 entries in total, counting foundational and commentary together | Reject that member (rebuild); a commentary is never promoted to foundational to meet the floor |
| Any `tradition_boundary` entry has no `kind`, or a `kind` other than `foundational` or `commentary` | Reject that entry; the member is re-tested after the entry is classified |
| Any `tradition_boundary` entry lacks `relevance_reason`, `edition_or_translator`, or `locator_policy` | Reject that entry until complete |
| `tradition_boundary` has more than 8 entries and the trim is unrecorded | Reject that member until the trim is recorded |
| A `tradition_boundary` text is not from the member's own tradition and is not qualifying commentary (other council traditions, non-scholarly or uncited commentary) | Reject that text; if the member then falls below 5, reject the member |

**Edge-Case Stress Test.** Take one hard case from the target domain and read it through the most opposed pair of archetypes. If the two readings do not conflict on a specific claim, the pair is not distinct enough to keep.

**Scope Integrity Check (Anti-Reductionist).** Each member's `rules_of_engagement` must explicitly forbid collapsing concrete physical, relational, political, or institutional harms into a root metaphysical thesis alone. The member must be able to report harms at the full scope documented by their primary texts.

## Ledger Output

1. Write each calibrated persona to `ledger.roster[]` with `id`, `historical_figure`, `tradition`, `archetype`, `dimensions` (all five, full budget), `dimension_word_counts`, `rival_ids`, `centroid_note`, and `tradition_boundary` (each entry includes `kind`, `title`, `edition_or_translator`, `locator_policy`, `relevance_reason`, `verified`, and commentary `cites_foundational_texts` where applicable).
2. Write `ledger.persona_budget` — the budget object this run was judged against, copied from this module's table (or the tuned numbers, if they differ). A run that does not state its budget cannot be re-tested.
3. Write `ledger.run_seed` (4 lowercase hex chars, assigned once; reused as P11's `<seed4>` in `run_id` — filename and ledger must agree) and `ledger.deliberation_mode` (`none` | `single-round` | `deep`; `none` requires a recorded reason carried forward).
4. Record `01-council-instantiator` in `ledger.completed_stages`; set `ledger.active_stage` to `"02-domain-enumerator"`.

Never record a rejected persona and then "fix it later": a member either passes this gate or does not enter the roster.
