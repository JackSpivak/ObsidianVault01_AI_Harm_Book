---
fileClass: Idea
type: idea
status: seed
bookmark: ME-008
kind: method
kind_status: confirmed
confirmation_source: CT-2026-12-03-1
confirmation_row: Test Case Corpus for Harm Detection
canonical_id: me-008-test-case-corpus-for-harm-detection
territory: new
tags:
  - test-case
  - corpus/literature
  - corpus/legal
aliases:
  - Harm test sets
  - Lyrics and literature as harm tests
  - Test Case Corpus for Harm Detection
created: 2026-11-27
---

# ME-008 Test Case Corpus for Harm Detection
## Why this is distinct
- It collects a broad, deliberately mixed set of sources (legal, insurance, domestic, literary, musical, idiomatic) to test the ontology. It differs from [[HO-002 Ontology Stress-Test Suite]], which is built around cases chosen for philosophical traps. This corpus is chosen for coverage of how harm is actually spoken about.

## Anticipated direction
- Group test sources into tiers: formal (legal and regulatory), institutional (insurance claims), domestic (children, bedtime stories), literary (war, gang violence, system failure), and vernacular (lyrics and idiom).
- Run each source through the ontology and log what it detects, what it misses, and what it classifies wrongly.

## Conceptual territory
- Complements [[HO-002 Ontology Stress-Test Suite]] and [[HO-014 Dreams and Mischief - Boundary Tests of Harm]].
- Uses the same procedure as [[ME-003 Diagnostic Model of Harm Assessment]].

## Summary
- Formal sources: the Dodd-Frank Wall Street Reform and Consumer Protection Act of 2010 (the main post-2008 banking reform), lawsuits and criminal filings, and insurance claims.
- Domestic sources: a room of very fussy children, and a little child's bedtime narrative.
- Literary sources: battle and war literature, Little Richard's account of gang violence, and literature on the consequences of failure modes in systems.
- Musical sources: rap by Sarah's friend (Matcha), blues lyrics, and hard rock and metal (testing for societal harm, as the headbanger case).
- Idiom sources: Southern expressions for stupidity ("dumber than a sack of hammers", from Emma Bains).

## Original wording
> "Test cases and or training sets ... The primary act and regulation set that reshaped the banking industry after the 2008 financial crisis is the Dodd-Frank Wall Street Reform and Consumer Protection Act of 2010, Lawsuits and criminal filings Insurance claims Recording of really fussy children together in a small room. Little kid at bedtime narrative Literature describing battle and war Little Richard describing gang violence ... Rap songs by matcha Sarah's friend. Use rap lyrics as test looking for harm Use blues lyrics looking for harm Use Hard Rock metal headbanger looking for societal harm ... Emma bains Southern expressions for stupidity like he's dumber than a sack of hammers"
- **Attribution:** the author
- **Source:** Obsidian Copilot chat, 2026-11-27, the author's brainstorm dump.
> "Could the transcripts from Amy Goodman's national public radio show democracy now be perfect test cases?"
- **Attribution:** Author
- **Source:** Braindump 2026-12-01, `03_Ideas_and_Inquiries/Braindumps/2026-12-01 Harmfulness, Webs and Architecture.md`
- **External references:** Dodd-Frank Act (2010), as cited in [[Interdisciplinary_Harm_Ontology_Compendium v2a]] for the benefit side. Lyric and literary sources are not yet checked or quoted; the rights and exact text of each would need confirming before use in the book.

## Real-world examples
- Dodd-Frank's consumer-protection and systemic-risk provisions, which can be tested for which harms they name.
- Insurance claim files, which record harm in the insurer's categories rather than the claimant's.

## Why it matters to the book
- Testing against lyrics and bedtime stories tests whether the ontology can recognise harm as ordinary people describe it, not only as lawyers or philosophers do.

## Open questions
- Which source is the best first test: a legal case or a lyric?
- How is the outcome of each test recorded so that failures are visible?
- Who may test: the author, Claude, councils, or an independent reviewer?

## Related
- [[HO-002 Ontology Stress-Test Suite]]
- [[HO-014 Dreams and Mischief - Boundary Tests of Harm]]
- [[ME-003 Diagnostic Model of Harm Assessment]]
- [[ME-004 Embodied Experience Councils for Uncanny Detection]]

## Confirmation

- **Kind:** method
- **kind_status:** confirmed
- **Source:** classify table [[CT-2026-12-03-1]], row 40 (tick variant)
- **Author's words:** "ticked rows confirmed"
- **Date confirmed:** 2026-12-03

> One row of a reviewed classify table, not an individual review. The author ticked this row in the artifact; the tick is the per-row evidence, and the words above are the table's attestation.
