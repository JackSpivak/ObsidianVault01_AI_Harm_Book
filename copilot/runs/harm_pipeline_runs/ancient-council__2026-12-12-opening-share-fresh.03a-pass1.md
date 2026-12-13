# Stage 03a — critique pass 1 (as returned)

Critics assigned by seeded choice `sha256(a3f1|3|<roster_index>|<concept id>)`, excluding each concept's own tradition, cap three per member. Each critic ran in isolation with its persona inline. Returns copied as produced. Flags added on review are **[REVIEW]**.

| Concept | Critic | Type | Faulted quote (verbatim) | Consequence | Notes |
|---|---|---|---|---|---|
| CP-01 Adikia | R-03 | misclassification | "unequal distribution or violation of due share" | split | **[REVIEW]** split_form not given; critic says state reading "may be a sub-note" |
| CP-02 Kakia | R-11 | misclassification | "habituation that sustains a role's distorted function; harm intelligible only by the function it distorts" | split | split_form two_concepts |
| CP-03 Harm-to-recognition | R-10 | omission | "a patient returning under the same regimen" | dissent | **[REVIEW]** critic is from the drifted persona; numbering returned as CR-XX |
| CP-04 Prohairesis-corrupted assent | R-08 | misclassification | "split into deferred assent (D-13) and an audited/unaudited half" | split | internal inconsistency: names unaudited half as mechanism while flagging it untraced |
| CP-05 Role-duty failure | R-08 | over_abstraction | "repeated performance of a role that has lost its proper end; bodily disturbance is excluded as a dispreferred external" | split | split_form given |
| CP-06 Enslavement to externals | R-07 | misclassification | "whereas enslavement is a standing dependence" | dissent | unresolved whether harm is done by or suffered by the agent |
| CP-07 Rigid-name harm | R-05 | — | — | **textual_provenance_fail** | critic could not ground steelman in source text; not critiqued on mechanism |
| CP-08 Betrayal of present duty | R-10 | omission | "betraying present duty; does not require a prior definition of duty to count as harm (DS-04)" | dissent | does not name whom the betrayal wrongs |
| CP-09 Aegritudo / fear of death | R-08 | misclassification | "fear sustained by a metaphysical picture; grounding in lineage rejected as corrective (DS-05)" | dissent | metaphysics and naming not separated cleanly |
| CP-10 Ma rigpa (unlabelled) | R-05 | — | — | **textual_provenance_fail** (recorded as dissent) | no steelmanable content; label withheld |
| CP-11 Counterfeit recognition | R-05 | omission | "source_text: untraced" | dissent | no traceable source |

## Gate check (03a)
- **G-C1 coverage:** every concept critiqued or given a reasoned outcome. CP-07 and CP-10 are provenance failures, recorded as such.
- **G-C2 independence:** each critic's tradition differs from its concept's. CP-03 is cross-tradition, so no single exclusion applies (see flag).
- **G-C3 uptake:** each critique has a steelman and a response. CP-07 and CP-10 do not, by design (provenance fail).
- **G-C7 located fault:** every faulted_quote is verbatim from its concept. Checked against the concept records as supplied.
- **G-C8 type evidence:** each misclassification has misclassified_as / should_be (where the critic gave one); over_abstraction and omission have their evidence fields.
- **G-C9 realisation:** 2 splits (CP-01, CP-02) and 2 more (CP-04, CP-05). These are **not yet realised**. Stage 03 Phase C must realise them before the loop can close.
- **REVIEW flag:** no critique returned no_change. Every concept produced a split, a dissent, or a provenance fail. Under the rule this prints REVIEW: a pass with no nulls is flagged, though not failed.

## Open items
1. **Realisation is outstanding.** Four splits (CP-01, CP-02, CP-04, CP-05) need stage 03 Phase C to realise them, with `realised_by` written. The loop does not close until they are.
2. **No null.** Every concept drew a fault. The REVIEW flag is set. Given that CP-07 and CP-10 are provenance failures and the rest are substantive, this may be real, but it needs a human read: the rule's own warning is that a critic that never lets a concept stand is not discriminating.
3. **CP-07 and CP-10 need source work** before they can be critiqued on mechanism. CP-07 needs the Analects 13.3 and Qiwulun passages; CP-10 needs a traced source at all.
4. **CP-03 independence** is cross-tradition; the critic was assigned by seeded choice and is from the drifted persona. Flag for the author.
5. **CP-01 split_form** is missing. Stage 03 must decide it.
6. **CP-06 and CP-08 and CP-09** are dissents on misclassification or omission. They stand as recorded and are not realised.
