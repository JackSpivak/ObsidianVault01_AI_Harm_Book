---
fileClass: Idea
type: note
status: developing
bookmark: draft
canonical_id: ho-v5-pipeline-design-notes-part-2
tags: [ontology/harm, pipeline, design-notes, scope, harm-definition, tradition-boundary]
aliases: [Pipeline v5 Design Notes Part 2, Harm Category Pipeline Skill v5 Design Notes - Part 2]
created: 2026-12-16
updated: 2026-12-16
---

# Harm Category Pipeline Skill v5 Design Notes - Part 2 - Scope, Harm Definition, Boundary and Text-Checking Rules

*Record of the design realizations from the 2026-12-15 to 2026-12-16 session on the hierarchical harm-vocabulary pipeline (v5), distilled from the chat itself. Each entry gives the wording from the session (quoted, with cuts marked "…"), then four framings: what it **extended**, what it **accomplished**, what it **enabled the model to represent**, and what was **distinctive**. A **Discussion** follows each entry. The quotations are reconstructed from the chat as held in the session, not checked against a saved transcript. Nothing here is logged in [[Decisions_Log]] yet. This continues Part 1 (harm identity and category subsumption tests). Related: [[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]], the run ledger at `copilot/runs/harm_pipeline_runs/hovoc-v5-classical-council-20261215-7c4e.ledger.json`, and the skill at `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/SKILL.md`.*

---

## 1. The domain scope names categories of harm, not harm

**Session wording (author):** "one thing to get right...  we want the domain scope to be catagories of harm not simply harm itself."

- **Extended:** the run's domain statement, which had been written as "Harm (injury, suffering, setback to interests and damage) across …", into a statement about what the run outputs.
- **Accomplished:** it makes the pipeline's output a set of categories, with harms as the instances they classify, so the ledger's domain is no longer a restatement of the topic.
- **Enabled the model to represent:** the categories as the thing the run produces, and the harms in the source texts as evidence for them.
- **Distinctive:** the scope is written as an output, which constrains the proposal stage (what counts as a proposal) and not only the topic.

**Discussion.** The first wording described the topic, and it left open whether the run would list harms or classify them. The correction makes the scope a statement of output. It matters for the foundational division rule that followed: a harm, or an example of harm, cannot satisfy that rule, because the rule asks for categories.

## 2. The traditions name the kinds, not the author

**Session wording (author):** "i do not want to be naming the kinds.  that is exactly what we want the tradition to be proposing!"

- **Extended:** the earlier list of eight harm varieties and the four target kinds, which had been offered to help reach a definition, into a definition that leaves the kinds open.
- **Accomplished:** the author's role is to define harm and the scope, and the traditions' role is to propose the kinds. The definition carries no kinds.
- **Enabled the model to represent:** a definition whose terms are "target", "setback", and "bearer", with the kinds left for proposals.
- **Distinctive:** it separates two levels of the pipeline's work: the definition (author) and the classification (traditions).

**Discussion.** The earlier attempt at a definition named kinds of target ("asset", "condition", "behaviour", "quality"). That made the author a participant in the classification, which is what the multi-tradition design is meant to avoid. The shorter definition that followed defines the terms and leaves the kinds open.

## 3. The valuation is the perspective's, not the author's or one tradition's

**Session wording (author):** "this is a major ethical judgement in and of itself .   some traditions esp Greek an roman stoic disregard the human targets opinion about the setback.  That is exactly why i am making the ontology multidisciplinary.  each tradition perspectivfe has its focus and blind spots"

- **Extended:** the intermediate definition in which the tradition's assignation of value was the sole authority, which had replaced "needs, wants, values" in an earlier version.
- **Accomplished:** the valuation is now relative to a perspective. No perspective is privileged, and the Stoic disregard of the bearer's opinion is recorded as that perspective's focus and blind spot.
- **Enabled the model to represent:** the same setback counted as a harm by one perspective and not by another, with each determination carrying its perspective.
- **Distinctive:** the valuation is a property of the perspective, not of the harm, so the same event can be a harm under several perspectives without contradiction.

**Discussion.** The session moved through two positions before settling. First, "needs or wants or values or needs, wants or values access to" (the bearer's own valuation). Then "I think it needs to be the traditions assignation". The author rejected that as a major ethical judgement in itself. This matches the vault's v3.1 commitment that harms are HarmDeterminations, perspective-generated assessments, and it is the reason the definition now carries "perspective".

## 4. The bearer's own valuation is recorded only where attestable

**Session wording (author):** "no.  i don't think so. and regardless of my opinion it would be impossible anyway. because the bearer is not available to testify and may not even be capable of lanaguage or thought"

- **Extended:** the proposal that each run should include the bearer's own valuation as an explicit perspective, so that disregarding it would be visible in the output.
- **Accomplished:** the bearer's valuation is recorded when someone can attest it, and when it is unavailable, the absence is a blind spot of the perspective, not a fact about the bearer.
- **Enabled the model to represent:** bearers that cannot testify (animals, living systems, collectives, artificial systems) without treating their silence as a valuation.
- **Distinctive:** it separates what a perspective assigns from whether the bearer's own valuation could be known at all.

**Discussion.** The requirement would have excluded most of the bearers in the scope, which include living systems, collectives, and artificial systems. The fix keeps the scope usable and still makes the absence visible.

## 5. The definition of harm, as a frame for categories

**Session wording (author, in the definition text as agreed):** "A bearer is any entity that can have targets. Examples include, but are not limited to, a person, a collective, a living system, or an artificial person, collection, or system."

- **Extended:** the earlier definition that listed bearer examples as a closed set. The "but are not limited to" wording opens the set.
- **Accomplished:** the bearer examples now give the scope's named bearers without limiting what can count as one.
- **Enabled the model to represent:** new kinds of bearer as they come up, without revising the definition.
- **Distinctive:** the list is illustrative, which is different from the definition's terms, which are fixed.

**Discussion.** The definition is recorded in the run ledger (`harm_definition`) and in the skill's domain section. Its terms are harm, perspective, target, setback, and bearer. The setback forms (diminishment, destruction, obstruction, ruin, deprivation) are kept inside the definition, as the author agreed. The target kinds are not.

## 6. Goods as the target of setback, and virtue as a good

**Session wording (author, paraphrase; the verbatim message is not held in the session record and must be checked against a saved transcript):** the author proposed that "goods" is Aristotle's term for what a harm can set back, so that harm is a diminishment, destruction, obstruction, ruin or deprivation of goods, including goods of externals, of the soul, and of the body.

**Session wording (author, later):** "if you think of virtues as being abstract \"goods\" then harm might be a diminishment, destruction, obstruction, ruining or deprivation of \"courage\""

- **Extended:** the Aristotle material read in Books I, II, and V, where goods are divided into three classes (external, of the soul, of the body) and virtues can be destroyed by excess and deficiency (II.1–2).
- **Accomplished:** the author's reading gives the target axis a textual base. The three classes of goods become candidate targets, and the setback forms apply to them.
- **Enabled the model to represent:** a target axis grounded in Aristotle's own classes, with virtue as a kind of soul-good whose destruction is stated in the text.
- **Distinctive:** the author found the structure in the text, while the model's first reading had not. The grounding needed a full read of Book I.8 and Book II.

**Discussion.** The text supports two claims and not a third. Book I.8 states the three classes of goods. Book II.1–2 states that virtues are destroyed by excess and deficiency. Neither says harm is the deprivation of goods, so that step is the author's definition, not Aristotle's. The strict rule (a stated division of harm) would not admit the goods classes as a harm division, which is why the goods classes sit on the target axis under a definition the run supplies.

## 7. The domain targets are not closed, and the earlier kinds were a list of targets

**Session wording (author, paraphrase; the verbatim message is not held in the session record and must be checked against a saved transcript):** the author disagreed that the earlier bullets were different in kind, since each names a category of harm by the target or condition set back.

**Session wording (author, on the omitted kinds):** "why not system integrity and social position. certainly those exist and can receive setback"

- **Extended:** the earlier view that the eight harm varieties were a normative frame, separate from the target axis.
- **Accomplished:** the eight varieties are target categories (felt experience, protected interest, capacity, relation, moral standing, soul or cosmic order, social position, system integrity), and the target axis is wider than the four-way split first proposed.
- **Enabled the model to represent:** the same target categories, but without naming them in the definition. Which of them the council's texts can speak to is a coverage question.
- **Distinctive:** the list was a diagnostic for finding the target kinds, not an output of the run. It was dropped from the definition, not from the target axis.

**Discussion.** The author was right that the eight varieties are targets. The model had called them a frame, but each one is defined by what it protects. The question that remained was which target kinds the council's texts can support, which is a question for the coverage record, not for the definition.

## 8. The boundary rule: a text must be checked for classifications across the whole work

**Session wording (author, paraphrase; the verbatim messages are not held in the session record and must be checked against a saved transcript):** the author judged a narrow rule about one author too specific for the skill, since it might not apply to other authors or traditions, and asked what instruction would have let the model find the missed passages. The author also asked why only Book III of Aristotle had been read, when Books I, II and V are the most likely sources for harm.

- **Extended:** the Aristotle reading gap. Only Book III had been read, so the stage 02 proposals for Aristotle came from one book, and the goods classes in Book I.8 were missed.
- **Accomplished:** the text-checking rule now has three steps for every boundary text: a coverage map (the full table of contents, with read parts marked), a whole-text classification scan (division language searched in every section), and an axis statement for each proposed division.
- **Enabled the model to represent:** a grouping can be cited only when the scan covered the whole text, or when the proposal names the unread sections and says why they do not bear on it.
- **Distinctive:** the rule is general across authors and traditions, because it depends on the text's own classification language and not on knowing which book holds the answer.

**Discussion.** The author's question "is there any instruction that would have enabled you to find this?" set the design test. The answer is the scan, which would have turned up Book I.8 ("goods have been divided into three classes"), and the axis statement, which would have asked what the division divides. Neither step alone would have found it. The three steps are now in module 02 and in SKILL.md.

## 9. Scholarly commentary joins the boundary, and a quote traces to the foundational text

**Session wording (author):** "i think we should loosen the rule.  modern commentary can be included if it is academic/scholarly and includes citation to foundational text for its assertions"

**Session wording (author, choosing the quote rule):** "option 2"

- **Extended:** the boundary rule that excluded modern commentary, which had been written to keep quotes tied to the members' own words.
- **Accomplished:** scholarly commentary is now in the boundary, if it is academic and cites the foundational text for its assertions. A quote may come from commentary only if the commentary quotes a foundational text and the citation resolves to that text; the quote is checked against the foundational text, not against the commentary's wording.
- **Enabled the model to represent:** interpretation, through commentary, without letting a paraphrase stand in for the member's own words.
- **Distinctive:** the rule keeps the quote check on the primary text, and it moves the interpretation check to the commentary's citations.

**Discussion.** The gate now checks commentary quotes in `check-proposals.ps1` (G-P1): a `via_commentary` block must name a commentary entry and a foundational entry in the member's boundary, and the quote's source must name that foundational text. Running it on the active ledger found six Lucretius proposals whose source is Bailey's introduction, which is commentary with no `via_commentary` block. Those proposals fail until they are repaired.

---

## Open items arising from these notes

- **Valuation.** Whether a perspective may be a bearer's own valuation where that is attestable. Recorded as allowed, but no run has yet used it.
- **Setback forms.** Whether the five forms (diminishment, destruction, obstruction, ruin, deprivation) stay in the definition or move to the proposal stage. The author's last answer was "yes", so they are in the definition for now.
- **Target kinds with no council coverage.** System integrity and social position exist as targets; the council's texts may not speak to them. Record as coverage gaps, not as removed kinds.
- **Aristotle's classification passages.** V.8 says "three kinds of injury" and lists four cases. The count has to be settled before any proposal from it is admitted.
- **Commentary quote gate.** Written in `check-proposals.ps1`. Six Lucretius proposals (ros-06) cite commentary without a `via_commentary` block and currently fail G-P1. Repair is pending a decision: re-source them to De Rerum Natura, or add a `via_commentary` block with the passage the commentary cites.
- **Entry kind and aliases.** Boundary entries now carry `kind` (all current entries are foundational) and, for Laozi and Zhuangzi, `aliases` for transliteration variants. Adding `kind` to the existing entries was a data change to the run ledger.
- **Pending members.** Padmasambhava and Marpa have no clean source, and the rule's coverage map cannot be run for them yet.
- **Skill and ledger alignment.** The ledger's stage 02 proposals were written under the earlier round-one rule and have not been regenerated under the foundational division rule.
