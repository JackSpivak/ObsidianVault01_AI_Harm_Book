# v5.1 scan subagent prompt (per source text)

Use this template for each source text. It restates the rules that the skill (02-domain-enumerator.md) makes mechanical, so a rescan is comparable to the gate.

---
You are performing a v5.1 harm-inventory scan for ONE source text. Do not write to the Obsidian vault. Write output only to the file named below.

SOURCE FILE: {{SOURCE_PATH}}
SOURCE NAME (use exactly in `source_file`): {{SOURCE_FILE_NAME}}
SOURCE TITLE: {{SOURCE_TITLE}}
OUTPUT FILE: {{OUTPUT_PATH}} (overwrite if it exists)

SCOPE: the whole text, unit = {{UNIT_DESCRIPTION}}. Cite each hit by the unit label that appears in the file itself. Do not invent unit labels.

RECORD: every hit that is a candidate harm inventory item: (a) a division or classes of harm/loss, (b) a valued target or setback to one, or (c) a concrete harm mechanism, instance, or definition of loss. Do not record pure remedy/priority/action statements unless they state a harm. Record every hit; do not drop hits to shorten the list.

RULE 1 - organizing_capacity: "yes" | "no" | "unclear".
- "yes": the hit states a valued target or setback class AND an axis (principle of division) under which its scope can include AT LEAST TWO narrower harm categories, or a distinct axis not yet represented at top level.
- "no": a single mechanism, instance, or concrete event that organizes no narrower categories.
- "unclear": cannot decide; record a bridge note.
Do not classify by grammar or clause length.

RULE 2 - axis (required when organizing_capacity = yes): target | mechanism | bearer_scope | culpability | norm_source | process | other.

RULE 2a - clause fields: for every hit, record `setback_present`, `value_present`, `remedy_marker` (each yes/no) as defined in SKILL 2b. Record `clause_function` (harm_occurring | harm_prevention_aim | no_harm_claim) and `clause_chain` where the clause_function trigger in SKILL 2b applies. `organizing_capacity: yes` is allowed only when `value_present=yes` and `clause_function=harm_occurring` and `framing=harm_statement` (SKILL 2b capacity precondition). Also record `framing` (harm_statement | remedy_goal | method | definition) for every hit. Terms are defined in SKILL 2b; do not reinterpret them.

RULE 2b - context windows (mandatory, SKILL 2b/2c): for every hit capture `context_before` and `context_after` (at least one sentence/paragraph/list item before and after the target from the same source file when present; `NONE` at a boundary). Store the actual text used. Do not judge a target sentence alone.

RULE 2c - ambiguous outcome-term polarity (mandatory before small-window judgement, SKILL 2c): if the target/passage contains ambiguous outcome terms (`impact`, `effect`, `consequence`, `outcome`, `change`, `affected` etc.), run Stage A wide-window polarity resolution first (target paragraph ±1 paragraph; fallback window recorded). Record `ambiguous_terms`, `stageA_window_before`, `stageA_window_after`, `impact_polarity` (`inferred_adverse|inferred_beneficial|mixed|unclear|not_applicable`), `inference_cues`, `polarity_scope`, `window_used`, `stageA_resolved`. Carry resolved polarity into small-window judgement; do not re-infer from the small window alone. If ambiguous and unresolved/mixed/unclear, do not promote to harm candidate; use `needs_bridge`/review.

RULE 3 - disposition: yes -> candidate_grouping; no -> candidate_leaf; unclear -> needs_bridge. Also allowed: candidate_definition, duplicate (name it), not_harm_related (give reason).

RULE 4 - EXCERPT (this is the rule that failed before; follow it exactly):
- `excerpt_or_passage_pointer` must be a contiguous span COPIED from the source file, character for character (whitespace may be normalised to single spaces). Copy it; do not summarise, reword, or shorten it to a phrase you typed.
- A locator alone is NOT an excerpt. A paraphrase is NOT an excerpt.
- If you cannot find a verbatim span that supports the hit, leave `excerpt_or_passage_pointer` as an empty string "", set `disposition` to `needs_bridge`, fill `locator`, and explain in `note`. Do not invent or approximate a span to avoid this.
- Set `source_file` to exactly {{SOURCE_FILE_NAME}} on every row.

RULE 5 - paraphrase goes only in `note`, never in the excerpt field.

OUTPUT JSON (one object per hit, document order):
{
  "scan_schema_version": "v5.1",
  "source_text": "{{SOURCE_TITLE}}",
  "member_id": "{{MEMBER_ID}}",
  "hits": [
    {
      "inventory_id": "{{ID_PREFIX}}-001",
      "unit": "<unit label from the file>",
      "locator": "<specific locator within the unit>",
      "source_file": "{{SOURCE_FILE_NAME}}",
      "signal_type": "division|target|harm|structure|definition",
      "excerpt_or_passage_pointer": "<verbatim span, or empty string if none>",
      "context_before": "<small-window text before target, or NONE>",
      "context_after": "<small-window text after target, or NONE>",
      "ambiguous_terms": [],
      "stageA_window_before": "<wide-window paragraph before, or empty/not_applicable>",
      "stageA_window_after": "<wide-window paragraph after, or empty/not_applicable>",
      "impact_polarity": "inferred_adverse|inferred_beneficial|mixed|unclear|not_applicable",
      "inference_cues": [],
      "polarity_scope": "<local passage/section or not_applicable>",
      "window_used": "<Stage A window description>",
      "stageA_resolved": "true|false|not_applicable",
      "organizing_capacity": "yes|no|unclear",
      "axis": "target|mechanism|bearer_scope|culpability|norm_source|process|other|null",
      "disposition": "candidate_grouping|candidate_leaf|candidate_definition|needs_bridge|duplicate|not_harm_related",
      "note": "<one line: why this organizing_capacity value; paraphrase here only>"
    }
  ]
}

When finished, write the file and reply with ONE line: output path, number of hits, and counts of organizing_capacity yes / no / unclear. Do not paste the JSON.
---

Verification after the run (mandatory): run `check-proposals.ps1 <ledger> -SourceDir <folder containing the source files>`. Any G-P1 "not a verbatim substring" failure means the row must be re-extracted or re-dispositioned to needs_bridge; do not hand-edit the excerpt.

Source reading: read the source file in chunks under SKILL `batch_contract` (20,000 characters per chunk, paragraph-aligned). Do not restate the thresholds; follow the contract.
