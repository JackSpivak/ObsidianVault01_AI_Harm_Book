# Stage 02 close-out: hovoc-v5-classical-council-20261216 (stage 01 ledger)

Source: `hovoc-v5-classical-council-20261216-stage01.ledger.json`. Counts below are read from the ledger, not from memory.

## Status

- Proposal gate (G-P1/G-P2): **pass** on 37 proposals, 5 batches, 1 in-place rejection.
- Stage 02 is **not complete** for the council. Two members have no proposals (Padmasambhava, Marpa's Pass A), and most boundary texts are unverified.
- Stage 02b (deliberation) has **not** started and should not start until the items under "Open" are decided.

## Proposals by member

| Member | Total | Groupings | Leaves |
|---|---|---|---|
| M01 Aristotle | 4 | 1 | 3 |
| M02 Epictetus | 4 | 0 | 4 |
| M03 Hippocrates | 3 | 0 | 3 |
| M04 Socrates | 5 | 3 (1 rejected in place) | 2 |
| M05 Marcus Aurelius | 3 | 0 | 3 |
| M06 Lucretius | 3 | 1 | 2 |
| M07 Lao-tzu | 3 | 1 | 2 |
| M08 Confucius | 6 | 3 | 3 |
| M09 Zhuangzi | 3 | 0 | 3 |
| M10 Padmasambhava | 0 | 0 | 0 |
| M11 Marpa | 3 | 0 | 3 |

## Proposal shortfalls (`proposal_shortfalls`)

- **M05 Marcus Aurelius**, grouping: `no_qualifying_division` (Meditations scanned in full).
- **M03 Hippocrates**, grouping: `no_qualifying_division` (Adams 1886 scanned for division language).
- **M09 Zhuangzi**, grouping: `no_qualifying_division` (Legge Inner Chapters scanned; Outer and Miscellaneous not scanned in full).
- **M10 Padmasambhava**, grouping: `no_verifiable_text`.
- **M11 Marpa**, grouping: `no_verifiable_text` (no harm grouping stated in the Tilopa text used).

Epictetus has no shortfall record but also no grouping (Enchiridion scanned; no qualifying division).

## Boundary verification

Verified (edition fetched and checked):
- Epictetus: Enchiridion (Higginson 1948, Gutenberg #45109; copyrighted, usable for quotation in the vault).
- Marcus Aurelius: Meditations (Long 1862, Gutenberg #2680, public domain).
- Hippocrates: Airs, Waters, Places (Adams 1886, Gutenberg #72583, public domain).
- Socrates: Apology (Jowett, Gutenberg #1656, public domain).
- Lucretius: De Rerum Natura (Leonard, Gutenberg #785, public domain).
- Confucius: Analects (Legge, Gutenberg #3330, public domain).
- Lao-tzu: Tao Teh King, received text (Legge, Gutenberg #216, public domain).
- Zhuangzi: Inner Chapters and Part II (Legge, Sacred Books vol. 39 and 40, public domain).
- Aristotle: Nicomachean Ethics Book V (Ross 1925, Wikisource, public domain).

Unverified (not fetched, or edition not confirmed): see the list in the next section.

## Open items (need a decision or a source)

1. **Padmasambhava (M10):** no verifiable public-domain English text. Options: a public-domain Nyingma canonical text, or a rights decision on a specific translation (Padmakara 2015; Lipman 2010 are copyrighted).
2. **Marpa (M11):** the only English text used is Bieler (2021, all rights reserved, reproduced at Lotsawa House with permission). Decisions logged 2026-12-16: a transmitted Tilopa text may sit in Marpa's boundary; mind-as-good is the harm target. Both need your confirmation; Pass A is a shortfall.
3. **Unverified boundary entries (per member):**
   - M02 Epictetus: Discourses, Fragments, Stoicorum Veterum Fragmenta, Cicero De Finibus III (4 of 5).
   - M03 Hippocrates: Epidemics, Aphorisms, Prognostic, On Ancient Medicine (4 of 5).
   - M05 Marcus Aurelius: Stoicorum fragments, Seneca Letters, Musonius, Marcus–Fronto letters, Cicero (5 of 6).
   - M06 Lucretius: Epicurus letters (Herodotus, Menoeceus), Principal Doctrines, Diogenes Laertius X, De Rerum Natura is verified (5 of 5 now unverified in ledger; De Rerum Natura edition not yet recorded as verified).
   - M07 Lao-tzu: Mawangdui, Guodian, Wang Bi and Heshang Gong commentaries (4 of 5).
   - M08 Confucius: Mencius, Xunzi, Liji, Great Learning; Legge Analects not yet recorded as verified (5 of 5).
   - M09 Zhuangzi: the five foundational entries for Graham, Ziporyn, Watson, Palmer, and Guo Xiang (6 of 6); Legge is verified but the boundary entries name other editions.
   - M01 Aristotle: Politics, Metaphysics, Physics, History of Animals (4 of 5; Ross Ethics verified).
   - M04 Socrates: Crito, Gorgias, Republic I, Euthyphro (4 of 5; Apology verified).
   - M10 Padmasambhava: all 5 (see item 1).
   - M11 Marpa: all 7 (see item 2).
4. **Stage 02 quote check:** the gate checks form and boundary membership, not that each quote appears in its source. Every quote in this run was checked against the saved text by reading its lines, but the gate does not do that check, so it should be automated before stage 03.
5. **Coverage map:** the skill requires a whole-text coverage map per boundary text. Only the texts named in each member's proposals have been scanned; a full coverage map has not been written for any text.

## Not done in this run

- Stage 02b (deliberation), stage 03 (admission), 03a, 03b, 04 (metadata), 05 (export).
- Schema and module changes made earlier (boundary `kind`, floor counted on foundational plus commentary) are in the skill folder; the skill's ledger schema now requires `kind` on boundary entries.

## Next decision

Confirm items 1 and 2 above. Then either (a) stop at stage 02 and close it with the shortfalls and unverified entries recorded, or (b) verify the unverified entries listed in item 3 before stage 02b.
