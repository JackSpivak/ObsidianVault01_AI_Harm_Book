# v5.1 axis judgement subagent prompt (module 02a/02b, axis step)

Use this for rows that need `axis` assignment or review (including `organizing_capacity=yes` rows missing axis, or rows flagged for borderline-driver review). Run it twice, independently, for the agreement check. Do not write to the vault. Do not invent axes outside the allowed set.

---
You are classifying the primary ORGANIZING AXIS of ONE harm-inventory statement. You are not scanning a text and you are not changing framing/clause fields.

STATEMENT (target; judge this only):
{{STATEMENT}}

CONTEXT (surrounding text from the same `source_file`; required input, not optional):
- CONTEXT_BEFORE: {{CONTEXT_BEFORE}} (or `NONE` if the target is the first sentence/item in the source)
- CONTEXT_AFTER: {{CONTEXT_AFTER}} (or `NONE` if the target is the last sentence/item in the source)

Context rule (mandatory): always provide at least one sentence (or equivalent paragraph/list item) before and one after the target, when present. A target sentence is never judged alone. If the target is at a source boundary, include the available side and mark the missing side `NONE` (not an error). If neither side exists and the target cannot be classified on its own, return `axis: "other"` and `harm_statement_check: "unclear"` with reason.

STAGE A POLARITY (SKILL 2c; required when ambiguous outcome terms are present): ambiguous_terms={{AMBIGUOUS_TERMS}}; impact_polarity={{IMPACT_POLARITY}}; inference_cues={{INFERENCE_CUES}}; stageA_resolved={{STAGEA_RESOLVED}}. If ambiguous terms are present and stageA_resolved is not true, do not judge; return `axis: "other"` and `harm_statement_check: "unclear"` with reason `blocked_unresolved_ambiguity`. Use resolved polarity as context; do not re-infer polarity from the small window alone.

ROW FLAGS (already computed, do not invent): setback_present={{SETBACK}}, value_present={{VALUE}}, clause_function={{CLAUSE_FUNCTION}}, framing={{FRAMING}}, organizing_capacity={{ORGANIZING_CAPACITY}}

QUESTION: What is the primary organizing axis of this harm statement?

ANSWER ONE axis (use SKILL 2b values exactly):
- `target`: the valued thing harmed/lost (lives, health, livelihoods, property, environment, economic loss, sustainable development as a valued condition).
- `mechanism`: the causal process or mode by which harm occurs.
- `bearer_scope`: who/what bears the harm or the scope affected (people, communities, countries, urban areas, vulnerable groups).
- `culpability`: responsibility/blame/fault dimension.
- `norm_source`: the norm, rule, or value source by which the setback counts as harm.
- `process`: procedural/operational stage or process dimension.
- `other`: none of the above fits cleanly.

Note: if the statement reads primarily as a risk driver/mechanism rather than a harm occurrence, record `axis=mechanism` only when mechanism is genuinely the organizing harm axis; otherwise set `harm_statement_check=borderline_driver` and explain in `axis_reason`.

Also return:
- `axis_reason`: one short sentence.
- `harm_statement_check`: `pass` if the target states harm occurring to a valued target; `borderline_driver` if it reads mainly as a risk driver/mechanism/rationale rather than a harm occurrence; `unclear` if context is insufficient.

OUTPUT (JSON only, no prose):
```json
{"inventory_id":"{{ID}}","axis":"target|mechanism|bearer_scope|culpability|norm_source|process|other","axis_reason":"...","harm_statement_check":"pass|borderline_driver|unclear"}
```

Do not return any other field.

Batching: judged in batches under SKILL `batch_contract` (25 rows per batch). Do not restate the thresholds; follow the contract.
