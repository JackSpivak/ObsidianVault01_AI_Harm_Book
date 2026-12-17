# v5.1 clause_function judgement subagent prompt (module 02a, Step 3)

Use this for trigger rows only: rows where `setback_present=yes` AND `remedy_marker=yes`. Run it twice, independently, for the agreement check. Do not write to the vault.

---
You are judging the net clause_function of ONE clause for a harm-inventory pipeline. You are not scanning a text and you are not changing any other field.

CLAUSE (verbatim, from the row's `excerpt_or_passage_pointer`; if empty, from `note`):
{{CLAUSE}}

FLAGS (already computed by script, do not change): setback_present=yes, remedy_marker=yes, value_present={{VALUE_PRESENT}}

QUESTION: What is the net effect of this clause on the valued target, after resolving its operators? The clause may contain a remedy operator acting on a setback term (a double negative): e.g. "reduce [disaster risk and losses in lives]" is a remedy acting on a harm, so the net effect is a goal to prevent harm.

ANSWER ONE OF:
- `harm_occurring`: the clause describes harm actually happening to a valued target (the setback is the subject, not the goal to prevent it).
- `harm_prevention_aim`: the clause states an aim to reduce, prevent, avoid, or protect against a harm (the remedy is the subject; the harm is its object).
- `no_harm_claim`: the clause does not state a net harm or a net aim to prevent harm (e.g. a definition or a neutral statement that happens to contain a remedy word).

Work it out from the operators: identify the operator (remedy word), its object (what it acts on), and the net result. Write the chain, e.g. `reduce o (disaster risk, losses in lives) -> prevention_goal`.

OUTPUT (JSON only, no other fields):
{"inventory_id": "{{INVENTORY_ID}}", "clause_function": "harm_occurring|harm_prevention_aim|no_harm_claim", "clause_chain": "<operator chain>"}
---

Agreement: this prompt is run twice per trigger row. Rows where the two answers differ are recorded as `clause_disagreement: true` with both answers, and are not resolved silently.

Batching: judged in batches under SKILL `batch_contract` (25 rows per batch). Do not restate the thresholds; follow the contract.
