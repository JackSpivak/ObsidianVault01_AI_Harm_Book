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

ROW FLAGS (already computed, do not invent): setback_present={{SETBACK}}, value_present={{VALUE}}, clause_function={{CLAUSE_FUNCTION}}, framing={{FRAMING}}, organizing_capacity={{ORGANIZING_CAPACITY}}

QUESTION: What is the primary organizing axis of this harm statement?

ANSWER ONE axis:
- `target`: the valued thing harmed/lost (lives, health, livelihoods, property, environment, economic loss, sustainable development as a valued condition).
- `bearer_or_scope`: who/what bears the harm or the scope affected (people, communities, countries, urban areas, vulnerable groups).
- `mechanism`: the process/driver causing or compounding the harm (exposure growth, urbanization, governance failure, climate-change driver). Use only when the statement is primarily about a mechanism/driver rather than a harm occurrence.
- `authority`: legal/institutional authority or responsibility.
- `timescale`: temporal pattern/duration.
- `other`: none of the above fits cleanly.

Also return:
- `axis_reason`: one short sentence.
- `harm_statement_check`: `pass` if the target states harm occurring to a valued target; `borderline_driver` if it reads mainly as a risk driver/mechanism/rationale rather than a harm occurrence; `unclear` if context is insufficient.

OUTPUT (JSON only, no prose):
```json
{"inventory_id":"{{ID}}","axis":"target|bearer_or_scope|mechanism|authority|timescale|other","axis_reason":"...","harm_statement_check":"pass|borderline_driver|unclear"}
```

Do not return any other field.

Batching: judged in batches under SKILL `batch_contract` (25 rows per batch). Do not restate the thresholds; follow the contract.
