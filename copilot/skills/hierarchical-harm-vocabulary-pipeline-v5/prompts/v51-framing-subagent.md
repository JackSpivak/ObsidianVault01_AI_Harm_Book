# v5.1 framing judgement subagent prompt (module 02a, framing step)

Use this for rows whose `framing` the script left null (`scripts/classify-lexical-flags.ps1`). Run it twice, independently, for the agreement check. Do not write to the vault. Do not change any other field.

---
You are classifying the FRAMING of ONE statement from a harm-inventory pipeline. You are not scanning a text.

STATEMENT (verbatim from the row's `excerpt_or_passage_pointer`; the target to classify; if empty, from `note`; if both are empty, answer `unclear` with reason "no text"):
{{STATEMENT}}

CONTEXT (surrounding text from the same `source_file`, when present; use it to understand what the target does in its paragraph, but judge the TARGET only):
- CONTEXT_BEFORE: {{CONTEXT_BEFORE}} (or empty if none)
- CONTEXT_AFTER: {{CONTEXT_AFTER}} (or empty if none)

Context rule (conditional): use preceding/following sentence(s) when present. If the target is the first or last sentence, or a neighbour is unavailable, use the available side; absence of one side is not an error. If neither side is available and the target cannot be framed on its own, answer `unclear` with `framing_reason: insufficient_context`.

ROW FLAGS (already computed, do not change): setback_present={{SETBACK}}, value_present={{VALUE}}, remedy_marker={{REMEDY}}, clause_function={{CLAUSE_FUNCTION}}

QUESTION: What kind of statement is this?

ANSWER ONE OF:
- `harm_statement`: states that a harm or setback happens or has happened to a valued target or to people (e.g. "Disasters destroy lives and livelihoods"). The statement's subject is the harm.
- `remedy_goal`: states an aim, goal, target, commitment or action to prevent, reduce, protect or build against a harm (e.g. "to protect livelihoods", "investing in resilience", "substantially reduce mortality"). The statement's subject is the remedy, even if the verb is not an obvious remedy word (watch for bare infinitives and prepositional starts like "to…", "in improving…", "investing in…").
- `method`: describes how something is assessed, recorded, shared, managed, monitored or delivered (e.g. "systematically evaluate, record, share… losses", "a database of mortality"). Describes process, not a harm or an aim against it.
- `definition`: defines a term or concept (hazard, risk, vulnerability, exposure) or explains how a concept works, WITHOUT stating a harm happening to a valued target (e.g. "a potentially damaging physical event that may cause…", "disaster risk arises when hazards interact with vulnerability"). A definition may mention harm; it is still a definition.
- `unclear`: cannot be decided from the statement alone; give the reason.

Decide from the statement's subject and purpose, not from which words appear. A statement can contain harm words and still be a remedy goal or a definition.

OUTPUT (JSON only, no other fields):
{"inventory_id": "{{INVENTORY_ID}}", "framing": "harm_statement|remedy_goal|method|definition|unclear", "framing_reason": "<one short clause>"}
---

Agreement: this prompt is run twice per row. Rows where the two answers differ are recorded with `framing_disagreement: true` and both answers, and are NOT silently resolved. Rows answered `unclear` by either run are listed for review.

Batching: judged in batches under SKILL `batch_contract` (25 rows per batch). Do not restate the thresholds; follow the contract.

## Context input (default)
The input above includes CONTEXT_BEFORE/CONTEXT_AFTER when present. This is the default, not a test variant. Judge the TARGET statement; use context only to resolve what the target is doing.