---
epoch: 1796681944958
mode: agent
backendId: opencode
sessionId: "ses_dad699d31ffe5EVsAJWdRgDzn5"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Hub and spoke handoff"
usage: '{"usedTokens":67459,"contextWindow":200000,"updatedAt":1796716799062}'
---

**user**: read handoff and continue
<!-- copilot-message {"notes":["01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Handoff - Hub and Spoke Tradition Vocabulary.md"]} -->
[Timestamp: 2026/12/07 15:19:04]

**ai**: I've read the handoff. The next step is blocked on a decision that belongs to you, so I haven't edited anything yet.

**Step 1 is to fix the topology.** Steps 2 to 5 depend on it, because (a) and (b) need different cardinalities.

| Option | Shape | Consequence |
|---|---|---|
| (a) Mesh | One catalog per perspective, with graded `skos:closeMatch` links between them | `skos:inScheme` becomes one-to-one. This replaces the logged shared-core hub, so the supersession must be logged. |
| (b) Logged hub | Cross-discipline hub in `hov:hubs`, with perspective terms as spokes | The ontology stays as logged. It doesn't match how you described the topology in the session. |
| (c) Hybrid | Per-perspective catalogs, plus a thin derived hub layer for navigation and counting | The hub is computed as a connected component of `closeMatch` links, because `closeMatch` isn't transitive. It is never stored. |

**My recommendation is (c).** It matches your one-hub-per-perspective description and keeps the lateral links graded. The hub layer is derived, so there is no second stored membership to keep consistent. "Hub" would then name only the emergent cluster, not the scheme or a top concept.

If you pick (c) or (a), I would then do the following:
1. Log the one-line council answer in the ledger: *council = generation profile, not owner*.
2. Log the supersession of the hub/spoke shape from HO-II.d.3.
3. Log `PerspectiveType hasVocabulary skos:ConceptScheme`.
4. Draft the generation record: the real author and model are attributed, and the council is cited as a used profile.
5. Reopen S19, V2 and O10, and the `maxCount 1` membership rule.

HD30 stays closed throughout, so no `usesHarmCategory` links and no definition edits.

Which topology do you choose: (a), (b) or (c)? I can also open the session note and HO-II.d.3 first and draft the ledger entries for your review.
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Handoff - Hub and Spoke Tradition Vocabulary.md"]} -->
[Timestamp: 2026/12/07 15:19:04]

**user**: don't log anything yet. i and maybe we have gotten lost in the complexity of the language, the named "things" and the functions they serve.

I am thinking that there are (at least) two distinct and related things here:
1. a hierarchally classified "catalog" of harms which itself is a skos:ConceptScheme and contains many PerspectivalHarmCategories
2. a rich collection of 15 narrative skos: and dcterms: style annotation properties that describe a particular individual PerspectivalHarmCategories

i am still thinking that the "hub" and skos:ConceptScheme are the same for the descriptive vocbulary.  this may or may not be inconsistant with logged decisions.
an example of a skos:ConceptScheme would be ClassicalPhilosophyVocab or LegalVocab or LogicVocab

i also remember the notion of a shared-core hub.  and i believe but do not remember if that notion was about observing that all of the perspectives might have certain core vocabulary that might be cross-cutting while other vocab categories might be entirely perspective specific

does this make sense?  i want to nail down the meanings so that we are not using the words interchangably
[Timestamp: 2026/12/07 15:31:59]

**ai**: Yes, this makes sense, and it cuts the complexity down. I'll go through your points, then propose fixed meanings for the words. Nothing is logged.

## Your two things

1. **Catalog = a `skos:ConceptScheme`.** It is a hierarchical set of `PerspectivalHarmCategory` concepts, linked by `skos:broader` and `skos:narrower`. Examples are `ClassicalPhilosophyVocab`, `LegalVocab` and `LogicVocab`.
2. **Annotation set = the 15 narrative properties on one concept.** These are the `skos:` and `dcterms:` style properties (definition, scopeNote, example and so on). They describe one category. They are not a container.

These are two different layers: a container of concepts, and the description attached to each concept. The handoff blurred them because it kept saying "vocabulary" for both.

## Hub = scheme

This is consistent with the earlier work, with one caveat. The handoff lists three meanings of "hub": the scheme or catalog, a top `skos:Concept`, and an emergent cluster. If you fix hub = scheme, the other two meanings need new names:
- **Top concept.** SKOS already has a term for it, `skos:hasTopConcept`.
- **Emergent cluster.** Call it a *convergence cluster*. It is a computed group of concepts linked across schemes by `closeMatch`.

The caveat is that the logged definition of "hub" is a cross-discipline idea in `hov:hubs`. That is a different thing from a per-perspective scheme. So "hub = scheme" conflicts with the logged definition. It does not conflict with the topology you described in session, which was one hub per perspective.

## Shared core: your memory is plausible, and it is a different question

I couldn't confirm it from the handoff alone. It says the logged shape was "cross-discipline idea in `hov:hubs`" and that per-perspective branches alongside shared core concepts were allowed on 2026-12-02. That fits your recollection: some vocabulary is cross-cutting, and some is perspective-specific.

That is a question about **where a concept lives**, and it is separate from what a scheme is. There are two ways to handle it:
- **Shared core as its own scheme** (for example `CoreHarmVocab`). Perspective schemes then link to it with `closeMatch` or `broader`. In this case, "hub" is a bad name for it. It is just another scheme.
- **No shared core.** Every category lives in exactly one perspective scheme. Cross-cutting ideas show up only as convergence clusters, computed from `closeMatch` links.

## Proposed glossary

| Word | Means | Does not mean |
|---|---|---|
| **Scheme** (= catalog = hub) | One `skos:ConceptScheme` for one perspective | A concept, a cluster, or a council |
| **Category** | One `PerspectivalHarmCategory` concept within a scheme | The scheme |
| **Annotation** | One of the 15 descriptive properties on a category | A category |
| **Top concept** | A root category of a scheme | A hub |
| **Convergence cluster** | Computed set of categories linked across schemes by `closeMatch` | Stored anything |
| **Core scheme** (optional) | A scheme of cross-cutting categories, if you want one | A special kind of thing |
| **Council** | Generation profile (a method), not an owner | A scheme or a perspective |

I'd suggest retiring "spoke" and "hub" as technical terms. "Hub" would remain as an informal synonym for scheme only if you want it.

## Decision for you

Do you want a **core scheme**, or should every category belong to one perspective scheme, with cross-cutting ideas appearing only as computed clusters? Everything else in the glossary can be settled without that answer.
[Timestamp: 2026/12/07 15:31:59]

**user**: before we retire hub and spoke i want to understand what it has been and what it has not been because it carries momentum in the conversation and i do not want to "change horses" unnecessarily in this moment.  i am seeking clarity and consistancy.  this is the goal, not change
[Timestamp: 2026/12/07 15:36:18]

**ai**: Yes, it makes sense — and it is closer to the record than either of us said last turn. Here is what "hub and spoke" has actually been, before any proposal to change it.

## The finding

**The word "hub" moved from one pole of the pattern to the other. The pattern itself did not change.**

| | 11-17 to 11-20 | Your usage |
|---|---|---|
| **Hub** | one shared cross-discipline *idea* (`hov:congruence`), a `skos:Concept` in `hov:hubs` | the per-perspective *scheme* (`LegalVocab`) |
| **Spoke** | one discipline's *term* (`law:congruence`) in the discipline scheme | one *category* in that scheme |
| **Scheme** | the container of spokes (`law:`, `psy:`) | the hub itself |

The "discipline scheme" of 11-17 and your "hub" are the same object. Both are a `skos:ConceptScheme` holding one perspective's vocabulary. So calling the scheme "the hub" is a relabeling, not a redesign. [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] already says a discipline scheme is "one discipline's vocabulary" and that "spokes belong to it."

## What it has been, dated

- **2026-11-17 — logged.** Three layers. "A hub is a `skos:Concept`, not a class; a discipline scheme is not a separate ontology." Hubs reconcile *attributes*: congruence, omission, altitude. The worked example is `hov:congruence` across law, ethics, philosophy, political theory and philosophy of science. **Councils are provenance only, never domains.**
- **2026-11-20 — refined, not decided.** [[HO-II.d.3 Hub and Spoke Pattern]] states: hub = one shared idea, spoke = one discipline's version, split rule by scope. It also flags the exact confusion you are now resolving: *"'Hub' names both a collection and its members"* — the `hov:hubs` scheme versus the hub concepts inside it. **V1** in the ledger is literally "rename `hov:hubs`, **or make each hub its own scheme**."
- **2026-11-28 — transferred.** The pattern is applied to harm categories for the first time, and only as a remedy for a label collision: one concept carries one `prefLabel` per language, so a category read two ways "needs a shared concept with per-perspective notes, or a hub with spokes." Same day: `usesHarmCategory` becomes the single stored membership, `skos:inScheme` generated.
- **2026-12-02 — "shared core" appears.** The decision says core high-level concepts *span* perspectives while unique branches stay local. Note what it does not say: nothing about a shared scheme or a shared hub. It is a statement about where a *concept* sits.
- **2026-12-07 — applied to a scheme.** Your opening question in [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]]: "a hub and spoke design **for a skos:ConceptScheme** ... to provide a catalog." That sentence is where "hub" becomes the scheme.

So your recollection of a shared core is real, but it is 12-02's "core concepts", and that is a *concept-level* answer, not a scheme-level one.

## What it has never been

- Never a class, an OWL construct, or a separate ontology per discipline.
- Never an ownership or containment relation. Spokes map to hubs by graded mapping; nothing owns anything.
- Never a hierarchy. Hierarchy is `skos:broader` *within* a scheme. Hub-and-spoke is mapping *between* schemes. These are orthogonal in SKOS, and merging them is the deepest source of the confusion.
- Never a claim about harm categories until 11-28, and never about *schemes* until 12-07.

## It has also never been forbidden

Nothing logged says hub ≠ scheme. V1 keeps that as one of two live options, and your usage picks one. What it does displace is the *third* object: `hov:hubs`, the one small scheme that held the cross-cutting ideas. Your two things don't have a slot for it.

## Consequences of settling it as you describe

1. **The 15 properties move cleanly.** They sit on a category, not on a scheme. A scheme keeps only scheme-level metadata: `prefLabel`, `dcterms:description`, provenance. So **O10** ("where hub narrative lives") dissolves rather than needing an answer.
2. **The cross-discipline narrative loses its home.** The explanation of `hov:congruence` across five traditions is not a harm category and not a scheme. Under hub = scheme it has nowhere to live unless you keep a small core-concept scheme or treat it as a comparison note. That is the one real cost, and it belongs to the *attribute* vocabulary workstream, not to the catalog.
3. **"Spoke" stops carrying content.** In the original sense a spoke said something: *this discipline's term converges on that idea, at this grade*. If spoke merely means "member of the scheme", `skos:inScheme` already says it. The metaphor survives as a picture but stops doing work. That is worth knowing before you decide whether to keep it, not a reason to drop it today.

## So, to your question

Your two things are sound and already majority position in the notes: **catalog = `skos:ConceptScheme` of `PerspectivalHarmCategory`** (stated verbatim in [[Harm Ontology v0.03.01 Draft Model]], and instantiated as the seven `hovoc:*PerspectiveVocab` schemes), and **the 15 properties annotate one category**. The only wording that is not settled is which pole "hub" names. Fixing it as "the scheme" is consistent with V1 and with the built model, and it costs exactly one thing: the cross-cutting idea needs a new name.

Do you want to keep `hov:hubs` as a small core-concept scheme (the user-facing name for 12-02's shared core), or fold those ideas into comparison notes and let every category live in exactly one perspective scheme? That is the only question left before the glossary can be fixed.
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","grep (search)","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/HO-II.d.3 Hub and Spoke Pattern.md","grep (search): 00_Admin_and_Decisions","grep (search): 00_Admin_and_Decisions/Decisions_Log.md","grep (search): 01_Harm_Ontology_Engine/v0.03.01/01_Core_Model/Harm Ontology v0.03.01 Draft Model.md","read (read): 00_Admin_and_Decisions/Admin/Sessions/2026-11-28 Harm Ontology Membership and Vocabulary Session.md","glob (search)","grep (search): 01_Harm_Ontology_Engine/v0.03.01/Harm Ontology v0.03.01 Draft Model.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Vocabulary Crosswalk - Concept Hubs and Discipline Schemes.md"]} -->
[Timestamp: 2026/12/07 15:36:18]

**user**: lets get more specific first: something still seems wrong or vague
fixing "hub" as "the scheme" is ambiguous.  scheme can mean so many abstract things.  
I believe we originally used hub to describe the vocabulary structure and the recognition that each harmcategory from say a legal perspective would have different vocabulary (definition, explanation, history) than a harmcategory from a philosophy perspective.  are you now confirming the "hub" is actually a HarmCategoryHub in the sense that it is:
1. a skos:ConceptScheme like LegalHarmCategory that has "leaves" which are individual skos:Concepts which are individual LegalHarmCategories.  so that hub is just a  visual and metaphorical renaming of the legal conceptscheme with the individual harms as spokes
[Timestamp: 2026/12/07 15:53:11]

**ai**: Partly. The object you describe exists and is correct. But it is not what "hub" originally named, and I don't think renaming the scheme "hub" fixes the vagueness you're sensing. The vagueness is one level down.

## What I can confirm outright

A per-perspective `skos:ConceptScheme` whose members are that perspective's harm categories is exactly what the model has:

- [[Harm Ontology v0.03.01 Draft Model]] §Catalogs: "A catalog is a `skos:ConceptScheme`, representing the vocabulary layer for a source perspective," instantiated as seven schemes (`hovoc:LegalPerspectiveVocab`, `hovoc:ClassicalPerspectiveVocab`, …).
- Each member is an individual `PerspectivalHarmCategory`, carrying its own 15 annotations.
- Perspective is recorded by membership (`usesHarmCategory`, stored; `skos:inScheme`, generated).

So yes: `LegalVocab` is a scheme, its members are legal harm categories, each with its own definition, explanation and history. That part is settled and needs no decision.

## What I can't confirm

That this is what "hub" meant. Two problems.

**1. The original hub was the opposite pole.** In [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] the hub is *one cross-cutting idea*, and the spoke is *a perspective's term for it* — `hov:congruence` with `law:congruence` and `phil:zhengming` hanging off it. The value was that no single discipline's name became official. The hub was a **third object** beside the schemes, not one of them. Your reading puts "hub" on the container and "spoke" on the members. That inverts both words.

**2. Your rationale is real but it belongs to a later problem.** "Each harm category from a legal perspective has different vocabulary than one from a philosophy perspective" is the 11-28 per-scheme wording problem — one concept can carry one `prefLabel` per language, so a category read two ways needs a shared concept with per-perspective notes, or a hub with spokes. That is a *correspondence* problem. It is not the 11-17 reconciliation problem, though both got the same metaphor. Your memory has fused the two.

## Why "hub = scheme" stays vague

Because a `skos:ConceptScheme` is an untyped bag, exactly as you say. Nothing inside `LegalVocab` makes it legal:

- the scheme has no owner and no type;
- the class is shared (`PerspectivalHarmCategory` for all seven);
- membership is the only signal, and it is generated.

`hovoc:LegalPerspectiveVocab` is legal by *convention* until an edge says so. That absent edge is the real gap — the handoff's "the catalog has no ontology attachment", and the reason `hasVocabulary` is on the table. Renaming the bag "hub" adds no specificity; adding the owner edge does.

## Three more specifics

- **"Leaves" is wrong for SKOS.** A scheme's members include intermediate `broader` nodes. If spokes = leaves only, the internal nodes have no name. Hierarchy and membership are different axes.
- **`LegalHarmCategory` would be a bad scheme name.** It collides with the class `PerspectivalHarmCategory` and with member local names like `hovoc:NegligenceCategory`. The existing convention already separates them: `…PerspectiveVocab` for the scheme, `…Category` for a member. Keep it.
- **If every perspective has its own concept, the 15-property problem disappears.** Legal negligence and classical negligence become two concepts with two full narratives. Nothing is shared, so nothing collides. The 11-28 problem only returns if one concept must serve several perspectives.

## The disambiguation you actually need

"Hub" currently points at four different objects, and only one can have it:

| | Object | Status |
|---|---|---|
| **H1** | one cross-cutting idea concept (`hov:congruence`), in a small shared scheme | logged 11-17, worked in the crosswalk — **attribute vocabulary**, not harm categories |
| **H2** | the per-perspective container (`LegalVocab`) | built, your reading; carries no information beyond `inScheme` |
| **H3** | H2 **plus its owning `PerspectiveType`** | what would make "legal" mean something; the missing edge |
| **H4** | a computed cluster of categories linked by `closeMatch` across schemes | not stored anywhere |

My reading of the record: **the metaphor was built for H1, and is now being used for H2.** H1 is still live work — the attribute crosswalk — and it has no home under H2.

So: when you say "hub," do you mean H2 as a *prose label* for the catalog, or are you trying to retire H1 as well? If H1 stays, it needs its own name and "hub" should not be spent on H2. If H1 goes, say what happens to the congruence crosswalk.
[Timestamp: 2026/12/07 15:53:11]

**user**: i agree with your reading.  i think the metaphor "hub" was built for the H1 notion of vocabulary and is getting applied to a "hub" of collected HarmCategories "collected" with respect to having been generated from a given perspective. this is the H2 concept
maybe both are hubs in the metaphorical sense but we need to distinguish when we are talking about a vocab hub and when we are talking about a perspectival collection of HarmCategories
[Timestamp: 2026/12/07 16:00:32]

**ai**: Then the split is a recovery, not a new design. Your own session note already states it, in one line:

> "The hub was first described as organizing narratives about one concept, then corrected. **The concept carries the narrative. The collection is a scheme.**" — [[2026-11-20 Harm Ontology Sample Review and Methodology]], line 27

And the correction log in the same note: *"the naming was described poorly. The scheme organizes concepts. The concepts do not organize schemes."* What got lost after 11-20 is that sentence, not a decision.

## The rule

Two words, two mechanisms, one test.

| | **Hub** (H1) | **Catalog** (H2) |
|---|---|---|
| What it is | one concept standing for an idea across perspectives | one `skos:ConceptScheme` for one perspective |
| What it holds | **matches** — `closeMatch`, `narrowMatch`, … | **members** — `skos:inScheme` |
| Axis | a row: one idea, many perspectives | a column: one perspective, many ideas |
| Narrative | the cross-discipline explanation lives here | scheme-level metadata only (label, description, provenance) |
| Example | `hov:congruence` with `law:congruence`, `phil:zhengming` | `hovoc:LegalPerspectiveVocab` holding `hovoc:NegligenceCategory` |

**The test:** ask *does it contain, or is it equivalent-to?* A hub has no members. A catalog has no matches. If a candidate can answer yes to both, you are looking at two objects with one name.

## Why these two words

**"Catalog" is already the model's word for H2.** [[Harm Ontology v0.03.01 Draft Model]] §Catalogs: "A catalog is a `skos:ConceptScheme`, representing the vocabulary layer for a source perspective." So H2 needs no coinage, and "hub" is then free to mean H1 only. That is the smallest change that removes the ambiguity.

"Vocab hub" is weaker than plain "hub" here, because *vocabulary* is itself overloaded three ways — the vocabulary layer (SKOS), a perspective's vocabulary (its catalog), and the hub. Two words that each mean three things make six readings.

## What this fixes without a topology decision

- **`spoke` becomes definable again.** A spoke is a catalog member that also maps to a hub. So a concept is both a member and a spoke, and the two axes never conflict. The crosswalk already said this: *"each spoke belongs to one discipline scheme (column) and maps to one hub (row). Both are indexes over the same records."*
- **The picture was never a star.** Rows and columns make a crosswalk, not a hub with spokes. The metaphor describes one row as seen from one node. That is why it kept sliding: it is a view of a table, mistaken for the table.
- **O10 splits and mostly answers itself.** "Where hub narrative lives" was three questions under one word: hub narrative → on the hub concept; catalog narrative → scheme metadata; category narrative → the 15 annotations. Two of the three are already settled.
- **V1's second branch is structurally rejected, not merely deferred.** "Make each hub its own scheme" *is* the H1/H2 conflation: it makes a concept into a container. The first branch (rename `hov:hubs`, which holds hubs) survives intact and now reads correctly.
- **H3 dissolves.** A catalog plus its owning `PerspectiveType` is not a third kind of hub. It is a catalog with an anchor — `PerspectiveType hasVocabulary skos:ConceptScheme` — which stays the open edge it was.

## Two naming hazards

- Don't let the scheme be called `LegalHarmCategory`. The convention already separates them: `…PerspectiveVocab` for the catalog, `…Category` for a member.
- `hov:` and `hovoc:` currently disagree. The crosswalk puts hubs in `hov:` and discipline schemes in `law:`, `psy:`; the 11-28 decision made `hovoc:` the single vocabulary prefix. One prefix for both roles is a third place the distinction can be lost — and the cheapest place to keep it, if you want hubs and catalogs to look different in a query result.

## Proposed wording for the note

> **Hub** — one `skos:Concept` standing for an idea across perspectives. It is related to a perspective's terms by graded mapping; it has no members. Flags: `hov:`.
> **Catalog** — one `skos:ConceptScheme` per perspective, holding that perspective's `PerspectivalHarmCategory` concepts. Membership is `skos:inScheme`, generated from `usesHarmCategory`; hierarchy is `skos:broader` within the catalog. Flags: `hovoc:*PerspectiveVocab`.
> **Spoke** — a catalog member that also maps to a hub. Membership and mapping are separate axes; one concept may be both.

Two questions before I write anything:

1. Does **spoke** survive in this rule, or is "mapped category" plainer and less prone to reuse?
2. Write this as a short terminology note in `03_Perspectives_and_Catalogs/` (not the ledger), so the handoff can cite it?
<!-- copilot-message {"tools":["read (read): 00_Admin_and_Decisions/Admin/Sessions/2026-11-20 Harm Ontology Sample Review and Methodology.md"]} -->
[Timestamp: 2026/12/07 16:00:32]

**user**: this is a very slippery and challenging conversation.  i think because we are trying to describe and rename things using the names we are trying to clarify and change.

first.  are we talking about
1. one catalog of perspectivalHarmCategories per perspective or
2. one unified catalog containing hierarchally classified concepts = perspectivalHarmCategories for each of 7 perspectives
[Timestamp: 2026/12/07 16:45:28]

**ai**: 

## Direct answer

**As drafted: 1 — one catalog per perspective.** Seven named schemes, `hovoc:LegalPerspectiveVocab` and siblings. [[Harm Ontology v0.03.01 Draft Model]] line 195: "A catalog is a `skos:ConceptScheme`, representing the vocabulary layer for a source perspective."

**As populated: 2 — one unified catalog.** All 31 imported v1 categories live in a single scheme, `hovoc:V1HarmCatalog`, and it is called "a placeholder until decided" (line 552). The seven perspective catalogs hold no concepts yet.

That is the thing that has felt wrong. You have been arguing with a model that declares option 1 and contains option 2, and nothing reconciles them. The word "hub" was only ever a symptom.

## The four shapes, and what each makes carry "perspective"

| | Shape | Perspective carried by | `skos:inScheme` |
|---|---|---|---|
| **A** | one catalog per perspective *(drafted)* | membership | informative; 1:1 unless shared |
| **B** | one catalog, one top-concept branch per perspective | hierarchy | uninformative |
| **C** | one catalog, flat, per-category property (`framedByPerspective`) | a property | uninformative |
| **D** | one catalog per perspective, concepts shared by several | membership, many-to-many | ambiguous; no single home |

## What the record already rules out

Two of the model's own principles decide between these, and they are not among the open items:

- **Principle 9:** "Partiality is declared. Each catalog and council states what it can see and what it cannot." A unified catalog cannot state a partial view for seven perspectives at once. That kills **B** and **C**.
- **Principle 8:** "Hierarchy among categories is recorded (`skos:broader`) **within a catalog**." "Within" presupposes one hierarchy per catalog. A single tree with seven branches makes every parent a possible cross-perspective parent — the 12-02 uniqueness rule survives only by discipline, not by structure.

There is also a plain technical reason. RDF is one graph; a schema cannot fence it. **The scheme is the only boundary you can query.** If perspective is not in the membership, your only filter is a property, and the boundary becomes a convention again.

So the real choice is **A or D**, and it turns on one question: **does a category have one home?** The handoff already names that as origin vs home vs use, and the two settled facts pull opposite ways:

- 11-28: `usesHarmCategory` is many-to-many — one category may be *used* by several perspectives. That permits D.
- 12-02: perspectives necessarily hold categories others omit — that only needs A.

Use is many. Home can still be one. Those are compatible: one home scheme, many `usesHarmCategory` edges. What is not compatible is **D plus "one home"**; D gives a shared concept several homes and brings back the label-collision problem in full.

## Consequence for the naming

The naming only settles *after* A or D:

- Under **A**, catalog ↔ perspective is 1:1, "catalog" means one thing, and "hub" is free for the cross-cutting idea. The glossary from the last turn works unchanged.
- Under **D**, "catalog" becomes a fuzzy set, `inScheme` carries no single answer, and the terminology problem reappears one level down — with no words left to fix it.

I would take **A**: one home scheme, multi-membership expressed only as `usesHarmCategory`. It matches the draft, the seven declared schemes, principles 8 and 9, and it keeps the boundary queryable. It also means `hovoc:V1HarmCatalog` should eventually disperse — a migration, not a design.

But that is your call, and it is the only one blocking the glossary. Is a category allowed **one home** (A), or **several homes** (D)?
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/v0.03.01/Harm Ontology v0.03.01 Draft Model.md"]} -->
[Timestamp: 2026/12/07 16:45:28]

**user**: if we agree that we dont need shared harmcategories (and that they would in general be truely rare) and that "shared" harm categories are better described by skos:closeMatch across multiple catalogs (skos:ConceptSchemes) as needed.  then is it true that we only need A?
[Timestamp: 2026/12/07 17:00:17]

**ai**: Yes. **A is sufficient** — and it is the only one of the four where the words stop moving, because it is the only one where each thing has exactly one home.

## What A collapses

Three distinctions that have been generating work simply disappear:

| Currently open | Under A |
|---|---|
| `usesHarmCategory` and `skos:inScheme` are two records that must stay in step | they become the same fact; `inScheme` is generated, `usesHarmCategory` is its source, and the SHACL check has nothing to reconcile |
| *home* vs *origin*: origin has no edge, home can't be resolved | one home = one origin; "origin" becomes a `skos:historyNote`, not a structural edge |
| the per-scheme label collision (11-28) | cannot occur; no concept serves two perspectives |

That is three ledger items answered by one decision, and the answer to each is "not needed".

## What A costs

Be clear-eyed; you are buying these:

1. **You cannot classify with another perspective's category.** A legal assessment cites a legal category. Cross-perspective relation is comparison, not reuse. This is consistent with `PerspectivalHarmCategory` being inherently perspective-based and with the 12-02 determination rule, but it is a real semantic commitment: *assess within a perspective, compare across perspectives.*
2. **No universal harm root.** Seven catalogs have seven sets of top concepts. "All harms" becomes a union query, not a walk up `broader`. `hovoc:HarmCategory` — currently the v1 root — has nowhere to live under A except as one catalog's root.
3. **The cross-discipline narrative loses its node.** "Five traditions name the same gap" is computable from a `closeMatch` component, but a component cannot carry prose. That cost falls on the *attribute* vocabulary, where H1 was born — not on the harm catalog.

## Two amendments A requires

A does not contradict the settled record wholesale, but two sentences must be narrowed or they will contradict it:

- **2026-11-28**, draft model line 231: *"Several perspectives may use one category."* Under A this becomes false. The rule to keep is the one that actually decided something — single stored membership — not its many-to-many consequence.
- **2026-12-02**: *"alongside shared core concepts."* Under A that clause is superseded. The two substantive halves of that decision survive untouched: hierarchies may be perspective-unique, and perspectives hold categories others omit. So it is a partial supersession, and it should be logged as one.

## Two fixes worth making while the naming is open

- **Rename the schemes to `…HarmCatalog`.** `LegalPerspectiveVocab` says the scheme holds the perspective's *whole* vocabulary. It doesn't — line 207 scopes it to `PerspectivalHarmCategory` only. The attribute terms from the crosswalk are a different scheme. `…HarmCatalog` is accurate; `Vocab` is the same vagueness you started with.
- **One SHACL rule:** `closeMatch` must never hold between two concepts in the same scheme. It is cheap, and it mechanically enforces A — any attempt to share a concept inside a catalog fails validation instead of silently recreating D.

## On "truly rare"

Agree in principle, with one caveat: the evidence is not in. The 31 × 7 matrix that would measure it was never finished, because HD30 blocks it. So "rare" is a reasonable bet, not a finding.

That matters for sequencing, not for the decision. Adopt A now; the cost of reversing to D grows with the number of categories written, and the SHACL rule will surface the first genuine pressure to share. If sharing turns out common, that rule fires and you revisit — with evidence.

## Consequence for the glossary

Under A, the words finally hold:

- **Catalog** = one `skos:ConceptScheme` of one perspective's harm categories; one home, one origin.
- **Category** = one `PerspectivalHarmCategory`; exactly one catalog.
- **Hub** = the cross-cutting idea in the *attribute* vocabulary. Not in the harm catalog at all.
- **Spoke** = retired from the harm catalog; `closeMatch` says what it meant.

One question left, and it is the only structural gap A leaves open: **does the harm domain get a universal root, or does each catalog carry its own top concepts?** Under A, a shared root is the one shared concept that is hard to avoid — so if you want one, it is the deliberate single exception and should be logged as such.
[Timestamp: 2026/12/07 17:00:17]

**user**: in 3 you introduce the word componant and say it cannot carry prose.  what is the componant you are referring to?
[Timestamp: 2026/12/07 17:05:08]

**ai**: **"Component" was my loose word for a *connected component* in the graph-theoretic sense** — the term the handoff already uses: "`closeMatch` is not transitive, so convergence must be computed as a connected component, not inferred" ([[Handoff - Hub and Spoke Tradition Vocabulary]], line 29).

Concretely:

- Vertices are the `PerspectivalHarmCategory` concepts across all catalogs.
- Edges are `skos:closeMatch`, treated as undirected because the property is symmetric.
- A **connected component** is the maximal set of concepts reachable from one another. It is not a claim that every member matches every other member — that is precisely why it is needed, since transitivity does not hold.

So the object is a *set produced by a traversal*. It has no IRI. That is what I meant by "cannot carry prose": `skos:definition` or `skos:editorialNote` must be attached to an identified resource, and a query result set is not one.

The function survives, though. **Component size measured in distinct schemes is exactly the old "number of spokes"**: it tells you how many perspectives converge on an idea, without asserting equivalence among them.

Two corrections to my own wording, since I just violated the rule I was arguing for:

1. Use **"closeMatch component"** or **"convergence cluster"**, never bare "component". "Component" is already overloaded in this vault — software component, model component, DUL element — and that is the species of slippage we are trying to end.
2. If you ever *want* the cluster to carry prose, you must mint it as a resource (an `skos:OrderedCollection` with `skos:member`, or a hub concept). Then it is stored, and it inherits a staleness problem — worse than generated `inScheme`, because stale prose is silent whereas a stale membership link fails a SHACL check.

Which is the fork in the road: **computed cluster** (no prose, no drift) or **minted node** (prose, but it is H1 again, wearing a new name).
[Timestamp: 2026/12/07 17:05:08]

**user**: i know i want 
1. all of the 15 skos: prose attributes on each individual PerspectivalHarmCategory in each PerspectivalHarmCategoryCatalog (need better naming)
2. all of the 15 skos: prose attributes on each individual skos:broader PerspectivalHarmCategory that serves to group its children in each PerspectivalHarmCategoryCatalog (need better naming)
[Timestamp: 2026/12/07 17:18:22]

**ai**: Both are sound, and the first one settles something the earlier turns left open: **there is no separate kind of node.** "Leaf" and "branch" are positions in a hierarchy, not types. Every category carries the full 15, and `skos:broader` decides its position.

## Naming

| Role | Use | Never use |
|---|---|---|
| the scheme | **`LegalHarmCatalog`**, `ClassicalHarmCatalog`, … | `PerspectivalHarmCategoryCatalog`, `LegalPerspectiveVocab` |
| the class | `PerspectivalHarmCategory` (settled 11-28; leave it) | a new coinage |
| a category with narrower categories | **branch category** | "hub", "grouping node", "internal node", "parent" |
| a category with no narrower categories | **leaf category** | "spoke" |
| either | **category** | "node" |

Why these:

- **`XxxHarmCatalog`.** The model already has `hovoc:V1HarmCatalog`, so this is an existing precedent, not a new convention. And it puts the *perspective* in the container name, where it belongs. "Perspectival" belongs on the categories, not on the catalog — a catalog is not perspectival, it is *the legal one*. Its perspective is recorded by `hasVocabulary`, not by its label.
- **"branch" and "leaf".** The logged language already says "perspective-specific category **branches**" (2026-12-02). Branch pairs naturally with leaf, and neither is a relational word. "Parent" and "child" are roles in a relationship; using them as types is the same error as using "hub" for a container.
- **Don't subclass.** A `BranchCategory` class would restate `skos:broader` in the class hierarchy — the same defect as storing `skos:inScheme`, and stale the same way. If you want the distinction queryable, compute it: has `skos:narrower` or doesn't.

## One thing this commits you to

Every branch category needs a real `skos:definition` — the class of harms it covers, why they belong together, and its `skos:scopeNote` exclusions. A definition that merely lists the children is not a definition; it duplicates the hierarchy and goes stale when the children change. This is the discipline SKOS thesauri actually run on, and it is also what makes a branch worth having.

The cost lands on **HD30**, which is already the blocker. You are not vetting 31 definitions; you are vetting 31 plus every branch. That is worth knowing before it is written, not after.

## Worked shape

```
hovoc:LegalHarmCatalog  a skos:ConceptScheme
  ├─ hovoc:ContractualHarmCategory     branch category, 15 properties
  │    └─ hovoc:BadFaithBreachCategory leaf category,   15 properties
  └─ hovoc:InstitutionalHarmCategory   branch category, 15 properties
```

`skos:broader` runs downward within the catalog only; `closeMatch` runs outward to other `…HarmCatalog` schemes, never inward.

## Two collisions to clear

- **`hovoc:MergedHarmCatalog`** in the council pipeline notes is a third object: one catalog holding several perspectives' branches. Under A it does not exist as a stored scheme — it is a union query or a published view. Leaving the name in circulation will re-import the H2 ambiguity.
- **`LegalPerspectiveVocab`** currently scopes to harm categories only (draft model line 207), while the attribute terms live in the crosswalk's `law:` scheme. Renaming to `…HarmCatalog` makes that split visible instead of hiding it inside "Vocab".

Shall I write the naming rule and the worked shape into a short terminology note under `03_Perspectives_and_Catalogs/` — no ledger row, citable from the handoff?
[Timestamp: 2026/12/07 17:18:22]

**user**: I believe that V1HarmCatalog is causing us enormous semantic harm because it imports a deprecated meaning continuously into our conversation. that entity had harms in it that were generated from multiple perspectives not one.

second, you say a catalog is not perspectival, it is the legal one.  isnt that exactly what makes it perspectival?  i believe we said that there would be a catalog for each of the perspectives. correct?
i used the word Perspectival in PerspectivalHarmCategoryCatalog as a placeholder.  actually we would have
LegalHarmCategoryCatalog
ClassicalPhilosophyHarmCategoryCatalog
LogicHarmCategoryCatalog

does this clarify?
[Timestamp: 2026/12/07 17:25:20]

**ai**: Yes, it clarifies — and you are right on the second point. Let me take them in order.

## 1. `V1HarmCatalog` — agreed, and the harm is specific

It is not just a stale name. It is a **container whose very existence asserts a falsehood**: a `skos:ConceptScheme` is, under the rule we are building, the unit "one perspective". This one holds categories of mixed and largely unknown provenance. The 11-28 session already said the partition of those 31 was "assigned from labels and council rosters, not from the reviews. It is not evidence."

So every mention of it silently teaches the reader that a catalog is a bag that may hold any perspective's categories — the H2 assumption, re-imported for free.

Three things follow:

- **It cannot be fixed by renaming.** A wrong container with a better label is still a wrong container. It has to leave the vocabulary layer.
- **It already has somewhere to go.** The 12-02 decision froze `01_Harm_Ontology_Engine/v0.01.00/` as the v1 archive. `V1HarmCatalog` is a resident of the wrong release. Its presence in v0.03.01 is the leak.
- **Provenance survives by link, not by container.** Each category that is genuinely re-homed carries `prov:wasDerivedFrom` back to its v1 IRI. The meanings are kept; the scheme is not.

`hovoc:MergedHarmCatalog` in the council pipeline is the same species — a scheme holding several perspectives' branches. One rule kills both:

> **No scheme in the vocabulary layer may contain categories from two perspectives.**

And it is checkable. SHACL: for every member of a scheme, exactly one `PerspectiveType` links it by `usesHarmCategory`, and that `PerspectiveType` links the scheme by `hasVocabulary`. A category with no single owner fails validation.

Note the sequencing: the **invariant** is decidable now. The **dispersal** of those 31 members is not — it needs perspective attribution, which is HD30. So the scheme can be retired before its contents are resolved; the contents wait in the archive, not in the model.

## 2. "A catalog is not perspectival" — I was wrong

That sentence was cosmetic and it did no work. Being the legal one *is* what makes it perspectival. I withdraw it.

The real split is narrower and worth stating once, because it is not redundancy:

- **On the class**, "Perspectival" is a *generic marker*: the meaning of a category is relative to a perspective. No perspective is named.
- **On the scheme**, the perspective is a *value*: legal, classical, logic. It must be named.

One word family, two different jobs: a marker of kind versus a specific name. That is consistent, and it is why your placeholder was never wrong — it was waiting for its value.

## 3. Your names — better than mine

`…HarmCategoryCatalog` beats `…HarmCatalog` because "harm" and "harm category" are different objects, and the model deals in categories. `HarmCatalog` could read as a catalog of harms.

One adjustment on form, not on wording:

- **IRI local name short, prefLabel full.** `hovoc:ClassicalHarmCatalog` with `skos:prefLabel "Classical Philosophy Harm Category Catalog"@en`. IRIs should be short and stable; labels carry the length. A 40-character local name will be retyped by hand and mistyped.

| Scheme | prefLabel |
|---|---|
| `hovoc:ClassicalHarmCatalog` | Classical Philosophy Harm Category Catalog |
| `hovoc:EthicsHarmCatalog` | Ethics & Moral Philosophy Harm Category Catalog |
| `hovoc:LegalHarmCatalog` | Legal Theory & Jurisprudence Harm Category Catalog |
| `hovoc:LogicHarmCatalog` | Epistemology, Logic & Truth Harm Category Catalog |
| `hovoc:PhysicsHarmCatalog` | Applied Physics & Lateral Engineering Harm Category Catalog |
| `hovoc:SciFiHarmCatalog` | Speculative Futures & Science Fiction Harm Category Catalog |
| `hovoc:CognitiveHarmCatalog` | Cognitive Science & Theory of Mind Harm Category Catalog |

And "Catalog" now means something the model already separates cleanly: **Catalog** = harm categories. **Vocabulary** = the attribute terms from the crosswalk. Good split, and it makes `LegalPerspectiveVocab` legible as the wrong name for the wrong scope.

Shall I write the terminology note now — the invariant, the class/scheme naming rule, the branch/leaf rule, and the `V1HarmCatalog` retirement — with no ledger row?
[Timestamp: 2026/12/07 17:25:20]

**user**: almost.  lets talk about LegalPerspectiveVocab first.  i think we need to clarify the intention and specifically the implementation of the entire vocabulary layer here.
i have been thinking that LegalPerspectiveVocab would be the set/collection of all the rich narrative prose (sets of 15 skos: plus dcterms: values) that apply to each LegalHarmCategory respectively within the hovoc:LegalHarmCatalog.

is this how you and our decisions and featureset currently hold?
[Timestamp: 2026/12/07 17:33:24]

**ai**: Two readings hide in that sentence, and they have different answers.

## Reading 1: "the legal vocabulary" means *the legal catalog, seen as a body of prose*

Then it is the same object as `hovoc:LegalHarmCatalog`, described rather than duplicated. The 15 properties are attributes *of its members*. Nothing new is minted. This is the correct reading, and it is consistent with everything settled: 11-28 makes `hovoc:` the prefix for "catalogs and their categories"; the draft model line 207 puts the annotation set on every concept in the scheme.

Cost: zero. Rule: one IRI per object — the catalog's. "The legal perspective's vocabulary" stays a phrase in prose, never a second node.

## Reading 2: `LegalPerspectiveVocab` is a *container whose members are the 15-property description-sets*

Then the record does not hold it, and it cannot without reifying prose into nodes. A `skos:ConceptScheme` holds **concepts**. Strings are not concepts. To make descriptions members you would need one node per description — an annotation-set individual per category — and then you are managing a second object with its own lifecycle, versioning and staleness, for no query you cannot already run.

That is the SKOS design choice you would be undoing: annotation properties have no identity *on purpose*, so prose never needs to be tracked as a thing.

## What the "vocabulary layer" actually decomposes into

| | What it is | Is it a container? |
|---|---|---|
| **Predicates** | `skos:definition`, `dcterms:source`, … | No — they are terms from published vocabularies. You choose them; you don't mint them. |
| **Values** | literals attached to a category's IRI | No — not resources, not members |
| **Scheme** | the set of concepts | Yes — and it holds *concepts only* |

Only the third is a `skos:ConceptScheme`, and this is why `LegalPerspectiveVocab` and `LegalHarmCatalog` would have **exactly the same members**. A second scheme with identical extent is not a distinction; it is a duplicate, and a duplicate membership axis is how `inScheme` stops meaning anything.

## Your instinct is pointing at three real needs

All three are legitimate, and none needs the name:

1. **"Which categories are fully narrated?"** That is a completeness check, not a container: SHACL `sh:minCount 1` on the 15 properties produces a conformance report. The legal categories that fail are the ones with thin prose.
2. **"Who wrote this prose, and on what basis?"** Provenance rides on the same node — `hovoc:framedByPerspective`, `hovoc:ontologyHistoryNote`, `dcterms:source`, `prov:wasDerivedFrom`. This is the council pipeline's design, and it needs no wrapper.
3. **"Where do the legal *attribute* terms live?"** This is the crosswalk's `law:` scheme — a different scheme with a different member class. It was never the same object, and giving it its own name is the one place "vocabulary" still earns its keep. But it belongs to H1, not to the harm catalog.

Note where the word-count rules land too: 150–250 words per narrative is a **profile** constraint (`sh:minLength` / `sh:maxLength`), not a vocabulary fact. Three-layer separation doing its job.

## So

The 15 properties live **on each category, in the catalog** — branch and leaf alike, as you said last turn. There is no third container.

`LegalPerspectiveVocab` should be retired as an object name. "Vocabulary layer" survives as a *layer* name, which is what the 11-17 and 11-28 decisions actually made it.

One check before I write anything: was there something you wanted the "vocab" object to *do* that neither the catalog nor a SHACL completeness report does? If yes, name the query, and we will find the right place for it rather than naming a container and hoping.
[Timestamp: 2026/12/07 17:33:24]

**user**: ok.  so the 15 properties can live on each category (which themselves are skos:Concepts) because all of these are annotation properties?
if so, why did we originally say we needed hub and spoke for the vocabularies to be discipline specific?
[Timestamp: 2026/12/07 17:39:31]

**ai**: 

## Yes — with one correction

They can live on each category because they are annotation properties: no domain, no range, no entailment, attachable to any IRI. `skos:definition`, `prefLabel`, `scopeNote`, `example`, `historyNote`, `editorialNote`, `note` are all declared `owl:AnnotationProperty`. SHACL reads the graph regardless, so your 150–250 word rules still validate.

But the set is not homogeneous:

| Kind | Examples | Behaviour |
|---|---|---|
| **Annotation** | `prefLabel`, `definition`, `scopeNote`, `example`, `historyNote`, `editorialNote` | literal values; no identity; no reasoning |
| **Resource link** | `dcterms:source`, `prov:wasDerivedFrom` | point at *documents*, not at description nodes |
| **Structural** | `skos:broader`, `skos:inScheme`, `usesHarmCategory` | object properties; these carry the logic |

That third row matters: it is what makes A work, and it is not annotation.

## Why hub and spoke was originally needed

**Because the schema is single and the terminology is plural.**

The units were never harm categories. Read the crosswalk: a hub "documents one ontology property (or class)" — `ho:congruence`, `ho:omission`, `ho:developmentalAltitude`. Those are `owl:ObjectProperty`s in one namespace. You cannot have `law:congruence` and `phil:zhengming` as separate OWL properties: the reasoner, the SHACL profiles and every query fragment. The slot must be one.

But you also must not let Fuller's *congruence* become the official name, because Kant's *operative maxim* is not a synonym for it. So: **one slot, many names.** The hub holds the plain-English name for the slot; each spoke holds one discipline's term, source, example and graded distance from it. Specificity (the spoke keeps its own words) plus comparability (the hub gives the row) without merging the two.

## Why it never applied to harm categories

A `PerspectivalHarmCategory` is not a schema slot. It has no reasoning role, so nothing forces two perspectives to share one. Legal negligence and classical negligence can be two concepts with two full annotation sets and zero collision.

So the two functions the pattern delivered are delivered another way:

| | Hub and spoke | A |
|---|---|---|
| Specificity | the spoke keeps its own term | the category lives in its own catalog |
| Comparability | the hub is the shared row | `closeMatch` is the direct edge |
| Cost | a third node to maintain | one edge |

Hub-and-spoke is specificity plus comparability **through a third node**. A is specificity plus comparability **through an edge**. The third node was only necessary because the thing compared could not be duplicated.

## The historical accident

It got attached to harm categories on 2026-11-28, and the sentence names its own precondition: a category "seen differently by two councils needs a shared concept with per-perspective notes, or a hub with spokes." That problem presupposes **one node serving two perspectives**. Under A that node never exists.

So the pattern was imported to solve multi-membership — a problem that only arises if you adopt D. Choose A and the imported remedy is unnecessary. That is the whole confusion in one sentence.

## What it genuinely gave that annotations do not

Two things, and they are worth naming because they will come back:

1. **A convergence count.** "Five perspectives see this" was spokes-per-hub. Under A it is the size of a `closeMatch` component in distinct catalogs — same number, but only if the links are actually written. Hand-curated, closed-world, and HD30 blocks it. Until then the count is unanswerable.
2. **One stable IRI per idea.** For external cross-references — an AIAAIC code, another ontology, a published table — you want a durable target. Under A there is none; the cluster is computed and unaddressable.

If that second need ever becomes real, the honest form is a small **mapping-only scheme**: `skos:Concept`s that exist to be pointed at, never used in an assessment and never a member of a harm catalog. That is H1 surviving in its proper place — the attribute workstream — and it costs A nothing, because it sits outside every catalog.

So the short answer to your question: we needed it for *attributes*, and we carried it over to *categories* by mistake, then spent three sessions arguing with the result.
[Timestamp: 2026/12/07 17:39:31]

**user**: we needed it for attributes, and we carried it over to categories by mistake...
which attributes are you referring to?
I believe at one point we were trying to develop attribute classification that might be different accross perspectives.
[Timestamp: 2026/12/07 17:45:27]

**ai**: 

## Which attributes

The ones in the PerspectiveStructure tree — `ho:` properties, not harm categories:

- **Hubs already drafted:** `congruence` (stated vs operative), `omission`, `developmentalAltitude`.
- **Leading tier (★):** `accountabilityLocus` {named agent · role · institution · Nobody}, `moralCircle`, `unitOfMeasure`, `intentWeighting`, `normativeForm` {deontic · consequentialist · aretaic · relational · contractualist}, `effectOnHolder`, `standingOfSubjects`, `performativity`, `causalModel`, `objectOfAttention`, `method` + `instrumentResponse`.
- **Discipline-specific additions:** `precedentialWeight`, `standardOfProof`, `causationTest`, `jurisdiction`, `limitationPeriod` ([[PerspectiveStructure (revised)]], line 159).

## Three things all got called "attribute"

| | What it is | Example | Per-perspective? |
|---|---|---|---|
| **A. The slot** | one `ho:` property, one namespace, one schema | `ho:congruence` | No — must be single, or reasoning and queries fragment |
| **B. The name for the slot** | each discipline's own term, source, scope | Fuller's congruence · Kant's operative maxim · Confucius's *zhengming* · Arendt's *sprachregelung* · Feynman's cargo-cult science | Yes — five names, one slot |
| **C. The scale on the slot** | the value vocabulary the slot ranges over | deontic/consequentialist/… ; agent/role/institution/Nobody; the Integral altitude bands | **This is the live question** |

Hub-and-spoke was built for **B**. That is precisely what the crosswalk does: keep each discipline's term in its own scheme, put the shared idea in the hub, record the graded distance. Specificity plus comparability, without letting one discipline's word win.

## Your recollection is right, and it points at C

"Attribute classification that might be different across perspectives" has two versions in the record, and they have different statuses.

**The settled one.** `standardOfProof` is law-only. The resolution, already stated in the crosswalk: "Attributes that a discipline adds (e.g. `standardOfProof`) still live in `ho:`; the discipline's profile selects and requires them." So the *schema* stays single; the *profile* varies. No per-perspective property is ever minted. That is H3 territory — no new hub needed.

**The open one.** A tradition bringing its own *classification of an attribute's values*. HO-II.d.3 records exactly this and leaves it unresolved: *"`int:altitude` and the Integral bands — spoke or scheme, unresolved."* Wilber's altitude scale is one author's classification of developmental altitude. It is not a name for the slot, and it is not a shared value set. Under the current vocabulary it has nowhere clean to sit.

That is the question you remember, and it is still open. It is also **not about harm categories** — which is why carrying the pattern across produced three sessions of circular argument.

## What this exposes: three different keys for a scheme

| Scheme keyed to | Holds | Example |
|---|---|---|
| **perspective** | that perspective's harm categories | `LegalHarmCatalog` — this is **A** |
| **attribute** | the values one slot can take | `CausalModelScheme`, `NormativeFormValueScheme` |
| **nothing** (a cross-cutting idea) | the shared idea itself | `hov:hubs` — this was **H1** |

"Hub" was used for the first and third, and for the second too. On 2026-11-28 you asked whether "there would be a hub `skos:ConceptScheme` (possibly named `CausalModelScheme`) that included spokes of individual causal models for each perspective" — that is a scheme keyed to an **attribute**, not to a perspective, called a hub.

Three keys, one word. That is the entire slippage, and it explains why every attempt to fix "hub" locally failed: each fix was correct for one key and wrong for the other two.

So, narrowly: **hub-and-spoke belongs to B (and possibly C). The harm catalog belongs to A. They never shared a problem.**

The open item worth isolating: can a perspective author its own value classification (the Integral case), and if so, is it a scheme keyed to the attribute, or a scheme inside that perspective's own vocabulary? That is a real decision, and it is separate from everything we have settled about catalogs.
<!-- copilot-message {"tools":["grep (search): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/PerspectiveStructure/PerspectiveStructure (revised).md","glob (search)"]} -->
[Timestamp: 2026/12/07 17:45:27]

**user**: what do you mean by slot? attribute?
[Timestamp: 2026/12/07 17:48:32]

**ai**: Both are loose words, and "slot" was my coinage — badly chosen, in a conversation whose whole point is not to let undefined words in. Here is the precise stack.

| Level | What it is | Example |
|---|---|---|
| **1. Property** | the graph element: an `owl:ObjectProperty` or `DatatypeProperty` declared once in the schema, with domain and range | `ho:congruence`, `ho:developmentalAltitude` |
| **2. Structure entry** | a row in the PerspectiveStructure design: "a perspective records this, at this tier, with these allowed values" | *congruence ★★, values: none — it is assessed* |
| **3. Value** | what gets filled in on a particular record | *"declared rule ≠ applied rule"* |
| **4. Hub concept** | the `skos:Concept` that carries the plain-English name of the property, so each discipline's term can hang off it | `hov:congruence` |

The clearest statement is already in [[HO-II.d.3 Hub and Spoke Pattern]], lines 33 to 35:

> `ho:developmentalAltitude` — schema property (`owl:ObjectProperty`) — the recordable thing
> `hov:developmentalAltitude` — hub (`skos:Concept`) — how widely a lens extends concern

Two IRIs, same local name, different jobs. HO-II.d.3 already lists that as confusion number one.

So:

- **"Slot" = the property.** Use "property". A slot sounds like a position in a data structure; there isn't one. The property is a first-class IRI in `ho:`.
- **"Attribute" = a PerspectiveStructure entry** — level 2, a design unit, not a graph element. It is the notes' own word from 11-17 ("120+ proposed attributes" pruned to a core), so it can stay there. It should not be used for a triple, a concept or a value.
- **"Characteristic"** is fine in prose for the thing itself: congruence is a characteristic a perspective may have. No IRI.

That gives the one-line rule:

> A **property** is declared once in `ho:`. Its **values** are recorded per instance. Its **hub concept** is a `skos:Concept` that names it in words the disciplines can argue about. An **attribute** is a row in the structure note — design language, never a graph term.

With that, "we needed hub and spoke for attributes" unpacks to: we needed it because property 1 is single and the *words* for it are plural. It never applied to harm categories because a harm category is not a property.
[Timestamp: 2026/12/07 17:48:32]

**user**: and we are currently talking specifically about a need (or not) to name a given property on Perspective differently for some perspectives?
[Timestamp: 2026/12/07 17:52:58]

**ai**: Yes — that is exactly the question, and it is narrower than "attributes differ across perspectives."

## The precise form

**One property, several names for it.**

- The property is declared once: `ho:congruence`, an `owl:ObjectProperty`. One IRI, one domain, one meaning.
- What varies is the *word* each tradition uses for it: Fuller's congruence, Kant's operative maxim, Confucius's *zhengming*, Arendt's *sprachregelung*.
- Those words are `skos:Concept`s in each discipline's vocabulary scheme, each mapped to one hub concept (`hov:congruence`) at a graded distance.

(One correction: the properties sit on `PerspectiveType`, and some on `Assessment` / `HarmDetermination` — not on "Perspective", which was renamed.)

## But test whether you need more than `skos:altLabel`

SKOS already holds alternative names for a concept: `skos:altLabel`, repeatable. So the minimal answer to "a given property needs a different name for some perspectives" is one line:

```
hov:congruence skos:altLabel "operative maxim"@en, "zhengming"@en, "sprachregelung"@en .
```

No spoke, no discipline scheme, no hub. That may be all you need.

A **spoke earns its keep only if you need one of four things**, because none can attach to an altLabel:

1. **a source** — who said it, in which work, what year;
2. **a scope difference** — what it covers that the hub does not (Kant: one agent's maxim; Fuller: a rule system and its officials);
3. **a mapping grade** — close, narrow, broad, with a reason;
4. **a per-discipline query** — "list every legal term in the vocabulary."

(Technically you can attach annotations to an altLabel by reifying the axiom — `owl:Axiom` with `owl:annotatedSource`/`Property`/`Target`. It is legal OWL and miserable to query. So the honest statement is: possible, impractical.)

## So the need, stated once

Not different properties. Not even different names. **Different *claims about* one name** — where it comes from, how far it reaches, how close it is.

That is the whole of what hub-and-spoke was for. And the decision in front of you is small:

> Does a crossed term need identity, so it can carry source, scope and grade — or is `skos:altLabel` plus a `scopeNote` on the hub enough?

If altLabel is enough, H1 collapses entirely and the vocabulary layer is just catalogs plus annotations. If it is not, H1 survives as a small mapping scheme — and it still touches no harm catalog.

## Two consequences worth noting

- **For harm categories the question never arises.** A category's name *is* its identity: `skos:prefLabel` on the category, its own concept in its own catalog. That is why A needed nothing like a spoke.
- **The same question recurs one level down, on values.** If a tradition calls the `accountabilityLocus` value "Nobody" something else, you have the identical choose: altLabel, or an identified term with a source. Same test, same answer.

So: one property, and the only open question is whether its cross-tradition *names* are annotations or nodes. Everything else we have settled this session is downstream of that.
[Timestamp: 2026/12/07 17:52:58]

**user**: i am thinking that the only time this comes up is where cross-tradition names differently name the same harmcatagory.  this would only be true if there were different names in each traditions catalog for the same thing.  that would only be the case where skos:exactMatch were always true.
[Timestamp: 2026/12/07 17:59:54]

**ai**: Correct, and it is a stronger conclusion than you stated.

## The logic, tightened

- A naming collision requires **one concept serving two traditions**.
- `exactMatch` does not create that. It says **two concepts** are interchangeable. Both keep their own `skos:prefLabel` in their own scheme.
- `closeMatch` says they are close but *not* the same. Then they are simply different concepts, with different definitions and different prose. Nothing to reconcile.

So even where `exactMatch` holds, **no reconciling node is needed.** Two resources, one edge, names stay local.

And `exactMatch` already does the grouping the hub was going to do: SKOS declares it symmetric *and transitive*, so a chain of `exactMatch` collapses by entailment into one equivalence class. A hub concept would add a third name to the same set for no gain. (`closeMatch` is symmetric only — which is why convergence must be computed as a component rather than inferred.)

## Why the collision appeared at all

Because `skos:prefLabel` is unique **within a scheme, not across schemes**. The 2026-11-28 worry — "one concept can carry one `prefLabel` per language" — is true, and it only bites when one concept serves two perspectives. That is multi-membership, D. Under A the sentence has no referent.

So the same circular shape a third time: the excuse for the hub presupposes the sharing the hub was meant to manage.

## The asymmetry that matters

Two places a naming question can arise, and only one of them is forced:

| | Equivalence is | Can you avoid it? |
|---|---|---|
| **A schema property** (`ho:congruence`) | **forced** — one IRI must serve all perspectives, or reasoning and queries fragment | No. The names must live somewhere. |
| **A harm category** | **chosen** — two concepts and an edge cost nothing | Yes. Keep both. |

That is the whole answer to "why did we need hub and spoke": **only because of the first row.** Categories were never in that position.

## The rule to write down

> A category's name is local to its catalog. `skos:prefLabel` is unique within a scheme, not across schemes. Two catalogs naming the same harm differently is normal and requires nothing. Whether they are the same harm is stated by `closeMatch` or `exactMatch`; the names are not reconciled, and no third concept is minted.

One residual cost, so it is not a surprise later: two `exactMatch` categories are one harm, so "how many distinct harms do we have" needs the equivalence class, not a count of concepts. That is a query, not a container.

And the only real need for a single shared name is **display** — a published table that must choose one label. That is a presentation decision (which scheme's label wins), not an ontology one, and it does not justify a node.

Which leaves H1 with exactly one surviving job: naming a **schema property** across traditions. Nothing else.
[Timestamp: 2026/12/07 17:59:54]

**user**: ok.  then have we settled all of the conflicting semantics and open dependencies?  If yes, please display the proposed design and naming decisions that we have resolved.  use only the specific and expressive language we have just agreed on
[Timestamp: 2026/12/07 18:04:23]

**ai**: 

## No — not all of it

The **category** side is settled to the point of being enforceable. The **property** side has one decision left, and it determines whether a hub exists at all. Plus two prior decisions need narrowing, or the log will contradict itself.

Here is what is resolved, in the language we fixed.

---

# Proposed design (no ledger row; analysis only)

## 1. What the vocabulary layer contains

Three objects, never conflated:

| Object | IRI form | Holds |
|---|---|---|
| **Property** | `ho:congruence` — an `owl:ObjectProperty` | declared once; one meaning; one domain |
| **Value** | a literal, or a `skos:Concept` from a value scheme | what a record fills in |
| **Concept** | `hovoc:…Category`, `hov:…` | a named thing in a scheme; carries annotations |

"Attribute" is retired as a graph term. It survives only as a row in the PerspectiveStructure design note.

## 2. Catalog

A **catalog** is a `skos:ConceptScheme` whose members are harm categories, one perspective per catalog. A perspective may own other schemes, but those are not catalogs.

> **Invariant.** No scheme in the vocabulary layer may contain categories from two perspectives.

One catalog ↔ one owning `PerspectiveType`, via `PerspectiveType hasVocabulary skos:ConceptScheme`.

| Scheme IRI | `skos:prefLabel` |
|---|---|
| `hovoc:ClassicalHarmCatalog` | Classical Philosophy Harm Category Catalog |
| `hovoc:EthicsHarmCatalog` | Ethics & Moral Philosophy Harm Category Catalog |
| `hovoc:LegalHarmCatalog` | Legal Theory & Jurisprudence Harm Category Catalog |
| `hovoc:LogicHarmCatalog` | Epistemology, Logic & Truth Harm Category Catalog |
| `hovoc:PhysicsHarmCatalog` | Applied Physics & Lateral Engineering Harm Category Catalog |
| `hovoc:SciFiHarmCatalog` | Speculative Futures & Science Fiction Harm Category Catalog |
| `hovoc:CognitiveHarmCatalog` | Cognitive Science & Theory of Mind Harm Category Catalog |

Short IRI local name, full `prefLabel`. `LegalPerspectiveVocab` is retired as an object name; "vocabulary layer" remains a layer name only.

## 3. Category

A **category** is one `PerspectivalHarmCategory` — a `skos:Concept` — with exactly **one home catalog**. Home and origin are the same fact; origin history goes in `skos:historyNote`.

- **Branch category:** has at least one `skos:narrower`.
- **Leaf category:** has none.
- Position is **computed**, never typed. No subclass. A `BranchCategory` class would restate `skos:broader` and go stale.

**All 15 annotation properties sit on every category, branch and leaf alike.** They are annotation properties: no domain, no range, no entailment, attachable to any IRI. Two of the set (`dcterms:source`, `prov:wasDerivedFrom`) link to documents; the rest are literals.

Completeness is a **report**, not a constraint: the three properties left empty until authored (2026-11-28) stay empty without failing validation.

## 4. Cross-catalog relations

Two relation kinds, never mixed:

| Relation | Between | Behaviour |
|---|---|---|
| `skos:broader` | categories **inside** one catalog | hierarchy |
| `skos:closeMatch` | categories in **different** catalogs | similarity, symmetric, not transitive |
| `skos:exactMatch` | categories in **different** catalogs | interchangeability, symmetric and transitive |

- **No shared harm categories.** Sharing is stated by a mapping edge, never by multi-membership.
- Names stay local. `skos:prefLabel` is unique within a scheme, not across schemes. Two catalogs naming the same harm differently requires nothing.
- **`closeMatch` never holds inside one scheme** — enforced, not merely intended.
- **Convergence** is the connected component of `closeMatch`, counted in distinct catalogs. It is computed, has no IRI, carries no prose.
- If a single label is needed for display, that is a presentation choice, not a node.

## 5. Hub

**Hub = one `skos:Concept` that names a schema property across perspectives.** It has matches, not members. It belongs to no catalog. This is the only surviving sense of the word.

Why it survives: a property's equivalence is **forced** — one `ho:` IRI must serve every perspective or reasoning fragments. A category's equivalence is **chosen** — two concepts and an edge cost nothing. Hub-and-spoke was built for the forced case.

**No hub is minted for a harm category under any circumstance**, including `exactMatch`: the equivalence class already forms by transitivity.

## 6. What leaves the vocabulary layer

| Object | Defect | Disposition |
|---|---|---|
| `hovoc:V1HarmCatalog` | holds categories of mixed and unknown provenance; its existence asserts one perspective | leaves for `01_Harm_Ontology_Engine/v0.01.00/`; each re-homed category carries `prov:wasDerivedFrom` to its v1 IRI |
| `hovoc:MergedHarmCatalog` | same defect, one level up | not a scheme; a union query or published view |

Renaming either would preserve the defect. The container must go, not its label.

## 7. Enforceable rules (SHACL)

1. Every category is `usesHarmCategory`-linked by **exactly one** `PerspectiveType`.
2. That `PerspectiveType` `hasVocabulary` the scheme the category is `skos:inScheme` in.
3. `skos:inScheme` is generated from (1); never hand-edited; mismatch fails.
4. `closeMatch` and `exactMatch` never relate two concepts of the same scheme.
5. `skos:broader` never crosses a scheme boundary.
6. No scheme holds members from two perspectives — the governing invariant.
7. The three long narratives carry the profile's length bounds (`sh:minLength` / `sh:maxLength`); this belongs to the profile layer, not the vocabulary.

## 8. Prohibitions

- No `skos:ConceptScheme` for prose. Prose has no identity; that is why it is an annotation.
- No second scheme over the same members. `LegalPerspectiveVocab` and `LegalHarmCatalog` would have identical extent, which is duplication, not distinction.
- No `Council` in any range expecting an Agent.
- No subclass that restates a hierarchy.
- No root concept invented to answer a count; "all harms" is a union query.

---

## Still open

| # | Question | Blocks |
|---|---|---|
| 1 | **Adopt A** (one home, sharing by mapping) — this whole page is a proposal | everything below |
| 2 | Universal harm root, or per-catalog top concepts | final shape of the seven catalogs |
| 3 | Does a crossed property term need identity (source, scope, grade, per-discipline query), or is `skos:altLabel` + `scopeNote` enough? | whether any hub survives |
| 4 | May a perspective author its own **value classification** for a property (the Integral altitude case, recorded unresolved in HO-II.d.3)? | value schemes |
| 5 | `hov:` for hubs vs `hovoc:` for catalogs — split, or one prefix? | IRI convention |
| 6 | HD30: definitions unvetted | any `usesHarmCategory` link, any definition edit |

## Two amendments A requires

- **2026-11-28**, draft model line 231: *"Several perspectives may use one category."* Narrow to: single stored membership; one home per category.
- **2026-12-02**: *"alongside shared core concepts."* Supersede that clause only. The perspective-unique hierarchy and the omit-entirely point stand.

---

Say the word and I will write this as a terminology note under `03_Perspectives_and_Catalogs/`, with no ledger row, leaving positions 1–6 flagged as open.
[Timestamp: 2026/12/07 18:04:23]

**user**: please show me a text based vertical hierarchy tree display as an example of #2.  using legal as an example with a 3 level hierarchy
[Timestamp: 2026/12/07 18:10:51]

**ai**: 

# #2 — the root question, shown on the legal catalog

Illustrative only: categories drawn from the legal council run, none vetted (HD30). Tree is three levels deep, and not uniformly so — SKOS does not require balance, which is why branch/leaf is computed.

```
hovoc:LegalHarmCatalog                      skos:ConceptScheme
│
├── hovoc:BodilyAndDignitaryHarmCategory    L1  branch
│   ├── hovoc:PhysicalInjuryHarmCategory        L2  leaf
│   ├── hovoc:DeprivationOfLibertyCategory      L2  leaf
│   └── hovoc:DefamationHarmCategory            L2  leaf
│
├── hovoc:ContractualCommercialHarmCategory L1  branch
│   ├── hovoc:BadFaithBreachCategory            L2  branch
│   │   ├── hovoc:OpportunisticBreachCategory       L3  leaf
│   │   └── hovoc:UnconscionableTermsCategory       L3  leaf
│   └── hovoc:FiduciaryDisloyaltyCategory       L2  leaf
│
├── hovoc:ProceduralHarmCategory            L1  branch
│   ├── hovoc:NonCongruenceHarmCategory         L2  leaf
│   ├── hovoc:AccessToJusticeDenialCategory     L2  leaf
│   └── hovoc:EvidentiaryUnfairnessCategory     L2  leaf
│
└── hovoc:StructuralSubordinationCategory   L1  branch
    ├── hovoc:CoercedConsentCategory             L2  leaf
    └── hovoc:ExclusionaryClassificationCategory L2  leaf
```

Every node above, L1 through L3, carries the same 15 annotations. Position changes, kind does not:

```
hovoc:NonCongruenceHarmCategory  a  skos:Concept ;
    skos:inScheme   hovoc:LegalHarmCatalog ;
    skos:broader    hovoc:ProceduralHarmCategory ;
    skos:prefLabel  "Rule–Action Non-Congruence"@en ;
    skos:definition "Official action departs from the rule the same authority
                     declared, so the governed cannot know in advance what
                     conduct is permitted or punished."@en ;
    skos:scopeNote  "Covers indifference, misreading and inaccessibility, not
                     only bad faith. Excludes vagueness at enactment, which is
                     a notice defect, not an application defect."@en ;
    … and the remaining eleven .
```

Note the boundary being kept: this *category* is named after a failure of the property `ho:congruence`. The property is what an assessment records; the category is a harm a legal perspective recognises. Two IRIs, two jobs.

## The three shapes the open decision can take

**A — per-catalog top concepts. No universal root.** *(consistent with the rules as written)*

```
hovoc:LegalHarmCatalog     skos:hasTopConcept  hovoc:BodilyAndDignitaryHarmCategory
hovoc:LegalHarmCatalog     skos:hasTopConcept  hovoc:ContractualCommercialHarmCategory
hovoc:LegalHarmCatalog     skos:hasTopConcept  hovoc:ProceduralHarmCategory
hovoc:LegalHarmCatalog     skos:hasTopConcept  hovoc:StructuralSubordinationCategory
hovoc:ClassicalHarmCatalog skos:hasTopConcept  …its own, unrelated…
```

"All harms" is a union query across the seven catalogs. No concept is shared; catalogue boundaries stay queryable.

**B — one shared root above everything.** *(breaks the invariant)*

```
hovoc:HarmCategory                       a skos:Concept, in no catalog
├── hovoc:BodilyAndDignitaryHarmCategory     ← member of LegalHarmCatalog
├── hovoc:…                                  ← member of LegalHarmCatalog
└── hovoc:VirtueDeficitHarmCategory          ← member of ClassicalHarmCatalog
```

Here `skos:broader` crosses scheme boundaries. That contradicts enforceable rules 5 and 6 above, so B is not a variation of the design — it is an exception to it, and must be written as one: a structural node permitted outside every catalog. It also re-imports a concept whose meaning is not relative to any perspective, which is the thing `PerspectivalHarmCategory` exists to deny.

**B′ — one root per catalog, linked by `exactMatch`.** *(consistent, and still gives a "universal" node)*

```
hovoc:LegalHarmCategory          a skos:Concept, top concept of LegalHarmCatalog
hovoc:ClassicalHarmCategory      a skos:Concept, top concept of ClassicalHarmCatalog
hovoc:LogicHarmCategory          a skos:Concept, top concept of LogicHarmCatalog
        └── all three  skos:exactMatch  each other
```

Seven separate roots, one equivalence class. Each catalog stays closed, `broader` stays inside, and "the harm domain" exists as a computed class rather than a stored node. The cost is the same one `exactMatch` always has: seven labels for one idea, and no single IRI to point at from outside.

## Which to choose

- **A** if you want the minimum: nothing shared, nothing computed, counts by union.
- **B′** if you want a notional universal node without breaking the invariant — this is the option that satisfies both wishes, and it is the one I would take if a single "harm" handle is needed for display or export.
- **B** only if you deliberately want one shared concept, and then it must be logged as the single stated exception, with rules 5 and 6 amended to name it.

The decision is therefore not "is there a root" but **"do you want a single IRI that means harm across all perspectives, and are you willing to write the one exception that gives it a home?"**

For the record: A and B′ require no amendment. B requires three, and each one weakens the invariant that removed the `V1HarmCatalog` problem.
[Timestamp: 2026/12/07 18:10:51]

**user**: why is the question of root node even a question?  does it have to do with creating queries that do not necessitate Union?
[Timestamp: 2026/12/07 18:24:08]

**ai**: Mostly it isn't a question. Your guess is the stated reason, but it doesn't survive contact with the mechanics.

## The query argument fails on its own terms

- **"All categories" needs no root.** The class is the union: `?c a ho:PerspectivalHarmCategory` returns every category in all seven catalogs. No `UNION`, no path, no root.
- **Rendering a tree needs no shared root.** `skos:hasTopConcept` is per scheme; each catalog names its own tops. That is also what *partiality* requires — each catalog states what it can see, and a shared apex would assert that legal and classical share a frame.
- **Reasoning needs no root.** Since categories became individuals with `skos:broader`, nothing subsumes. `skos:broader` is not `rdfs:subClassOf`; no inference runs over it. A root would give the reasoner nothing to do.

So the query case reduces to aesthetics: one pattern looks tidier than `VALUES ?scheme {…}`. That is not a reason to shape an ontology. **Don't model for query syntax**; the query adapts.

## Where the question actually comes from

`hovoc:HarmCategory` is the root of `hovoc:V1HarmCatalog` — literally. The draft model, line 237: *"The v1 root `harm:Harm` becomes the root category `hovoc:HarmCategory`, which has no broader category."*

It exists because **v1 was a class hierarchy, and a class hierarchy needs a root**. Once v1's `rdfs:subClassOf` links were dropped and the categories became individuals, the root lost its only function and survived as a habit.

So the root question is the same artifact as the `V1HarmCatalog` problem — the same object's ghost, looking for a new home. If that scheme leaves the vocabulary layer, `HarmCategory` leaves with it, and the question evaporates.

## The one real question inside it

Not "is there a root" but **"is 'harm' a perspective-neutral concept in this ontology?"**

And there is a clean test:

> Write its `skos:definition` without naming a perspective.

- If you can, it is a real concept and deserves a home — as a deliberate single exception, with rules 5 and 6 amended to name it.
- If every attempt smuggles in a perspective ("a setback to interests that a *recognised* holder…"), then it is bookkeeping wearing a concept's clothes, and it should not exist.

Note how the test bites: a root carrying the 15 annotations is a category *claiming* universality. That is precisely what `PerspectivalHarmCategory` denies. A root with a definition is a metaphysical assertion, not a filing device.

## So

The root is not needed for queries, rendering, counting or reasoning. It is needed only if you can pass the definition test — and if you can, it is worth logging as the one exception rather than smuggling it in as a convenience.

Until then: **A. Per-catalog top concepts, one root per catalog via `skos:hasTopConcept`, and "all harms" as a union over the class.**
[Timestamp: 2026/12/07 18:24:08]

**user**: give me a counter example:  is there a harm for which a definition must be written with a perspective cue?  if yes, then this harm does not belong in the ontology or the ontology is flawed in the sense that it is not perspective neutral
[Timestamp: 2026/12/07 18:29:49]

**ai**: Yes, there are such harms. Three, of different kinds:

- **Ritual defilement.** A person in a state of impurity is barred from participation in the sacred. The harm is *constituted* by the ritual order; paraphrase it as "exclusion from a community practice" and you have replaced it with social exclusion, a different category.
- **Apostasy.** The harm consists in the renunciation itself. There is no secular restatement, because the harm is defined by the doctrine breached.
- **Subordination** (MacKinnon's sense). The harm lies in the maintenance of group hierarchy, not in any discrete act. A libertarian legal perspective does not recognise it as a harm at all. Its definition requires the framework that makes hierarchy the thing.

So the counter-example is real. But the dichotomy is false.

## The missing third option

> The harm belongs, **and** the ontology is deliberately not perspective-neutral.

`PerspectivalHarmCategory` asserts that categories are held by perspectives, not by the world. So a perspective cue in a category's definition is not a defect — it is the design working.

The confusion is between two senses of "neutral":

| Sense | Means | Required? |
|---|---|---|
| **Object-neutral** | the category's content contains no perspective | **No** — impossible for defilement, apostasy, subordination |
| **Meta-neutral** | the machinery represents any perspective's categories without endorsing or adjudicating any | **Yes** — and A satisfies it |

A is meta-neutral and explicitly not object-neutral. It must be *transparent about* perspective, not free of it. Those are opposite requirements, and only the first is real.

## My test was narrower than I made it sound

The definition test was for the **universal root**, not for categories. Applied to categories it is not merely wrong, it is backwards: a category that *cannot* be tied to a perspective is the suspicious one.

And the test is weaker than I implied even for the root, because you can pass it by paraphrase while the content stays perspective-bound — "defilement barring participation in the sacred" contains no proper noun and is still unintelligible outside a ritual framework. It is a heuristic, not a criterion. I should not have presented it as decisive.

## What the counter-example actually proves

It proves something about the **root**, and it strengthens A:

A single universal definition of harm must either empty itself into "any setback to interests" — which then fails to cover defilement, apostasy and subordination without distortion — or borrow one perspective's account and present it as universal. That is exactly the error the handoff names when it says a council-level ownership edge "would be the same species of error as v1's OWL harm classes."

So: those harms do not argue against the design. They argue against the root.

## The right exclusion test

Not "is it neutral?" — under A that question never arises. Instead:

1. **Is it held by a nameable perspective?** If nobody holds it, it is a fiction in a position reserved for real holders.
2. **Is it bounded?** Can you state its definition, scope note and exclusions without listing its children?
3. **Is it a category at all**, or a mechanism, a theory, or a cause wearing a category's name?

Note the consequence for your question's phrasing: under A there is no global membership question to ask. **Membership is always local** — "does this belong in *that* catalog, held by *that* perspective?" A harm is never evaluated for entry into "the ontology," only for entry into a named catalog with a named holder.
[Timestamp: 2026/12/07 18:29:49]

**user**: so is it fair to ask if you can produce the counter example by finding a harm that fails the most recent 1 thru 3?
[Timestamp: 2026/12/07 18:36:28]

**ai**: Fair, but only in one form.

- **"Can you name something that fails tests 1–3?"** Trivially yes, and uninformative. Exclusion tests are *supposed* to exclude; producing failures proves they run.
- **"Can you name something that fails a test yet clearly belongs?"** That is the real question — a **false negative** — and it is the only kind of counter-example that tests a test.

So run the second form. One candidate per test.

## Test 1 — "held by a nameable perspective"

**Candidate: a harm no tradition has a category for because it is new.** Model collapse. Sycophancy-induced epistemic dependence. Machine-unlearning residue.

These fail test 1 today. Do they belong? Yes — and that is a false negative, because the ontology's stated purpose includes *discovering* harms, not only recording inherited ones.

**Correction:** test 1 conflates *not yet held* with *never held*. It needs a second route:

> held by a nameable perspective, **or** minted by a named perspective through a recorded procedure.

The council pipeline is precisely that procedure. So the holder is the perspective; the council is the producer. That keeps the `Council ≠ Agent` rule intact while letting new categories enter honestly.

## Test 2 — "bounded"

**Candidate: structural injustice.** Can you state its exclusions without listing its children? Barely.

But look closer: every unbounded candidate I can construct also fails test 3. "Structural injustice" is not a category with a fuzzy boundary; it is a *family name* for a set of claims about mechanisms. So test 2 rarely fails alone. Two tests, one job.

## Test 3 — "is it a category at all"

**Candidate: surveillance. Colonialism. Platform capture.** These fail test 3 immediately.

But they are **not excluded from the ontology** — they are routed. `Factor`, `FactorAssembly`, `CausalCandidate`, `Norm`, `Institution` are all legitimate homes. A mechanism is a thing the model records; it is just not a category a perspective *classifies a case with*.

**Correction:** test 3 is a **routing** test, not an exclusion test. I stated it as "or a mechanism wearing a category's name," which implied a verdict of *out*. The correct verdict is *elsewhere*, and the test must name where.

## Net result

| Test | Verdict |
|---|---|
| 1 | Needs a second route (minted by a named perspective, procedure recorded) |
| 2 + 3 | Collapse into one: *is it a bounded category, or a name for a family of causes?* |
| 3 | Routing, not exclusion — must name the destination |

And one confirmation: the 31 v1 categories fail test 1 exactly as they should. Their holder is unknown, and the 11-28 session already recorded that the partition was "not evidence." Test 1 correctly refuses them — that is not a false negative, it is the answer.

## What this shows

Nothing here breaks A. What it breaks is my own sloppiness in two places: an exclusion test that assumed no new harms exist, and a test that issued a verdict where it should have issued a destination.

Which is the methodological point worth keeping: **a test is only as good as the false negatives you hunt for it.** Asking "what fails?" confirms the test runs. Asking "what fails and should not?" is the only question that improves it.
[Timestamp: 2026/12/07 18:36:28]

**user**: so.  ok. then have we settled all of the conflicting semantics and open dependencies? If yes, please display the proposed design and naming decisions that we have resolved. use only the specific and expressive language we have just agreed on
[Timestamp: 2026/12/07 18:47:27]

**ai**: 

## No — five remain

`#2`, the root, is now closed by argument. The exclusion tests are corrected, and the holder/producer distinction is settled — which answers the question this workstream opened with. Five dependencies are still open, listed at the end.

Everything below is **proposed; no ledger row**.

---

# Proposed design (analysis only)

## 1. Three objects, never conflated

| Object | Form | Holds |
|---|---|---|
| **Property** | `ho:congruence`, an `owl:ObjectProperty` | declared once, one meaning, one domain |
| **Value** | a literal, or a `skos:Concept` from a value scheme | what a record fills in |
| **Concept** | `hovoc:…Category`, `hov:…` | a named thing in a scheme; carries annotations |

"Attribute" is retired as a graph term; it survives only as a row in the PerspectiveStructure design note.

## 2. Catalog

A **catalog** is a `skos:ConceptScheme` whose members are harm categories, one perspective per catalog. A perspective may own other schemes; those are not catalogs.

> **Invariant.** No scheme in the vocabulary layer may contain categories from two perspectives.

One catalog ↔ one owning `PerspectiveType`, via `PerspectiveType hasVocabulary skos:ConceptScheme`.

| Scheme IRI | `skos:prefLabel` |
|---|---|
| `hovoc:ClassicalHarmCatalog` | Classical Philosophy Harm Category Catalog |
| `hovoc:EthicsHarmCatalog` | Ethics & Moral Philosophy Harm Category Catalog |
| `hovoc:LegalHarmCatalog` | Legal Theory & Jurisprudence Harm Category Catalog |
| `hovoc:LogicHarmCatalog` | Epistemology, Logic & Truth Harm Category Catalog |
| `hovoc:PhysicsHarmCatalog` | Applied Physics & Lateral Engineering Harm Category Catalog |
| `hovoc:SciFiHarmCatalog` | Speculative Futures & Science Fiction Harm Category Catalog |
| `hovoc:CognitiveHarmCatalog` | Cognitive Science & Theory of Mind Harm Category Catalog |

Short IRI local name, full `prefLabel`. `LegalPerspectiveVocab` is retired as an object name; "vocabulary layer" remains a layer name.

## 3. Category

A **category** is one `PerspectivalHarmCategory` — a `skos:Concept` — with exactly **one home catalog**. Home and origin are the same fact; origin history goes in `skos:historyNote`.

- **Branch category:** has at least one `skos:narrower`.
- **Leaf category:** has none.
- Position is **computed, never typed.** No subclass; a `BranchCategory` class would restate `skos:broader` and go stale.

All 15 annotation properties sit on every category, branch and leaf alike. They are annotation properties: no domain, no range, no entailment, attachable to any IRI. Completeness is a **report**, not a constraint — the three properties left empty until authored (2026-11-28) stay empty without failing validation.

## 4. Relations

| Relation | Between | Behaviour |
|---|---|---|
| `skos:broader` | categories **inside** one catalog | hierarchy |
| `skos:closeMatch` | categories in **different** catalogs | similarity; symmetric, not transitive |
| `skos:exactMatch` | categories in **different** catalogs | interchangeability; symmetric and transitive |

- No shared harm categories. Sharing is a mapping edge, never multi-membership.
- Names stay local. `skos:prefLabel` is unique within a scheme, not across schemes.
- `closeMatch` never holds inside one scheme — enforced, not intended.
- **Convergence** = the `closeMatch` component, counted in distinct catalogs. Computed, no IRI, no prose.
- A single label needed for display is a presentation choice, not a node.

## 5. Hub

**Hub = one `skos:Concept` naming a schema property across perspectives.** It has matches, not members, and belongs to no catalog. This is the only surviving sense of the word.

It survives because a property's equivalence is **forced** — one `ho:` IRI must serve every perspective or reasoning fragments. A category's equivalence is **chosen** — two concepts and an edge cost nothing. Hub-and-spoke was built for the forced case and was carried across to the chosen one by mistake.

**No hub is minted for a harm category under any circumstance**, including `exactMatch`: the equivalence class forms by transitivity.

## 6. Root *(new)*

**No universal harm root.** Each catalog declares its own top concepts via `skos:hasTopConcept`. "All harms" is a union over the class `ho:PerspectivalHarmCategory`, not a walk from a node.

- `hovoc:HarmCategory` was the root of `V1HarmCatalog`; it leaves with that scheme.
- No root is needed for queries (the class is the union), rendering (`hasTopConcept`), counting, or reasoning (`skos:broader` carries no subsumption, since categories are individuals).
- If a single handle is ever required for display or export, the shape is **B′**: one root per catalog, linked by `skos:exactMatch`.
- A **shared** root requires a stated exception, three amendments, and a definition that does not borrow one perspective's account. None of the candidates — defilement, apostasy, subordination — survives that.

## 7. Admission and exclusion *(new)*

Two routes into a named catalog:

| Route | Condition |
|---|---|
| **R1 — held** | a nameable perspective holds the category |
| **R2 — minted** | a named perspective mints it through a recorded procedure (a council run) |

R2 is what keeps new harms admissible. Test 1 without R2 excludes every newly discovered harm by definition.

Then: is it a **bounded category** — definition, scope note and exclusions statable without listing its children?

- If yes, it enters.
- If no, it is a **family name for causes**, and it is **routed**, not excluded: to `Factor`, `FactorAssembly`, `CausalCandidate`, `Norm` or `Institution`.

**Membership is always local.** Never "into the ontology" — always "into this catalog, held by this perspective."

## 8. Neutrality *(new)*

The ontology is **meta-neutral, not object-neutral.**

- **Meta-neutral:** it represents any perspective's categories without endorsing or adjudicating any. Required.
- **Object-neutral:** category content contains no perspective. Not required, and impossible for defilement, apostasy and subordination.

A definition that names its framework is correct, not defective. The test for a would-be universal root — *write its definition without a perspective cue* — is a heuristic, not a criterion, and applies only to that root.

## 9. Holder and producer *(new — answers the workstream's opening question)*

| Role | What it is | Example |
|---|---|---|
| **Holder** | the perspective | `hovoc:LegalPerspectiveType` |
| **Producer** | the council or model run that generated the prose | the 2026-12-07 legal council run |
| **Asserted by** | the real author and model | recorded as provenance |

A perspective is a `PerspectiveType`. A council is a procedure. **A council never holds, owns or asserts; it produces, and the production is recorded as provenance.** No `Council` may appear in any range expecting an Agent.

## 10. What leaves the vocabulary layer

| Object | Defect | Disposition |
|---|---|---|
| `hovoc:V1HarmCatalog` | holds categories of mixed and unknown provenance; its existence asserts one perspective | to `01_Harm_Ontology_Engine/v0.01.00/`; each re-homed category carries `prov:wasDerivedFrom` |
| `hovoc:HarmCategory` | its root; no function once categories are individuals | leaves with the scheme |
| `hovoc:MergedHarmCatalog` | same defect, one level up | not a scheme; a union query or published view |

Renaming either would preserve the defect. The container must go, not its label.

## 11. Enforceable rules (SHACL)

1. Every category is `usesHarmCategory`-linked by **exactly one** `PerspectiveType`.
2. That `PerspectiveType` `hasVocabulary` the scheme the category is `skos:inScheme` in.
3. `skos:inScheme` is generated from (1); never hand-edited; mismatch fails.
4. `closeMatch` and `exactMatch` never relate two concepts of the same scheme.
5. `skos:broader` never crosses a scheme boundary. *(Now needs no exception.)*
6. No scheme holds members from two perspectives — the governing invariant.
7. Each catalog declares at least one top concept.
8. Length bounds on the three long narratives belong to the profile layer, not the vocabulary.

## 12. Prohibitions

- No `skos:ConceptScheme` for prose. Prose has no identity; that is why it is an annotation.
- No second scheme over the same members; identical extent is duplication, not distinction.
- No subclass restating hierarchy.
- No `Council` in an Agent position.
- No root invented to satisfy a query or a count.
- No scheme containing two perspectives, whatever its name.

---

## Still open

| # | Question | Blocks |
|---|---|---|
| 1 | **Adopt A** — this entire page is a proposal | everything |
| 2 | Does a crossed **property** term need identity (source, scope, grade, per-discipline query), or is `skos:altLabel` + `scopeNote` sufficient? | whether any hub survives |
| 3 | May a perspective author its own **value classification** for a property (Integral altitude, unresolved in HO-II.d.3)? | value schemes |
| 4 | `hov:` for hubs vs `hovoc:` for catalogs — split, or one prefix? | IRI convention |
| 5 | **HD30** — definitions unvetted | any `usesHarmCategory` link, any definition edit |

## Amendments A requires

- **2026-11-28**, draft model line 231: *"Several perspectives may use one category."* → narrow to single stored membership, one home per category.
- **2026-12-02**: *"alongside shared core concepts."* → supersede that clause only. Perspective-unique hierarchy and omit-entirely stand.

---

Say the word and I will file this as a terminology note under `03_Perspectives_and_Catalogs/`, positions 1–5 flagged open, no ledger row.
[Timestamp: 2026/12/07 18:47:27]

**user**: expand on open items 1-5 with an intention the question serves, the rationale, an explanation and two examples for each respectively
[Timestamp: 2026/12/07 18:52:53]

**ai**: 

# Open items, expanded

---

## 1. Adopt A — one home per category

**The question.** Does a `PerspectivalHarmCategory` have exactly one home catalog, with cross-perspective sharing stated only by `closeMatch` or `exactMatch`? Or may one category be a member of several catalogs?

**Intention.** To make "which perspective holds this" a single, checkable fact, so that every downstream verb — holds, uses, classifies, compares — has one unambiguous subject. The question exists because "used by" and "held by" have been running together since 2026-11-28.

**Rationale.** Use is genuinely many; the 11-28 decision made `usesHarmCategory` many-to-many. Home is plausibly one. A separates the two and pays in duplication. D refuses the separation and pays in three ways at once: no queryable boundary, a `skos:inScheme` that cannot answer "where does this live", and a `skos:prefLabel` that must serve several perspectives.

**Explanation.** Under A, membership becomes structural and comparison becomes mapping: `usesHarmCategory` runs 1:1 with `skos:inScheme`, so the two records can no longer disagree. Under D, `usesHarmCategory` is the only reliable record and `inScheme` degrades to a hint.

**Examples.**

1. **Rule–action non-congruence.** A legal perspective holds a procedural category for it; a classical perspective holds *zhengming*, a different account of the same gap. Under A: two categories, one `closeMatch`, two definitions — each states what the other omits. Under D: one concept, one label, and the definition must be either generic (losing Fuller's enforcement test) or legal (silently making law the owner of a Confucian idea).
2. **Regulatory compliance.** An assessor needs "unenforceable obligation". Under A they cite a regulatory category that `closeMatch`es the legal one. Under D they cite the legal one directly — the tempting shortcut, and exactly the case 12-02 ruled out when it said perspectives must be able to hold categories others omit.

**What turns on it.** Everything below. Under D, items 2, 3 and 4 change meaning.

---

## 2. `skos:altLabel` or an identified term for crossed property names

**The question.** When a tradition names a schema property with its own term, is that term a bare `skos:altLabel` on the hub concept, or an identified `skos:Concept` in a discipline scheme, mapped to the hub at a grade?

**Intention.** To decide whether the reconciling apparatus — hub concept, discipline terms, graded mappings — earns its keep, or whether the entire attribute vocabulary collapses into annotation.

**Rationale.** `skos:altLabel` holds a string and nothing else. An identified term can carry four things a label cannot: a source, a scope difference, a mapping grade, and membership in a per-discipline scheme. If you need none of the four, altLabel is sufficient and the hub layer should not exist.

**Explanation.** The decisive point is not thinness but **falsehood**. `skos:altLabel` by convention asserts a synonym — another label for *the same* concept. When a tradition's term is narrower or broader, altLabel does not merely under-describe it; it states something untrue. A grade is not a label.

**Examples.**

1. **`phil:zhengming` (Confucius, *Analects* 13.3).** Needs a source, a scope difference (a name as a promise about function, not a fit between rule and action), and a grade: `closeMatch`. As altLabel, all three vanish and the reader is told Kant's, Fuller's and Confucius's accounts are interchangeable names for one thing.
2. **`pol:sprachregelung` (Arendt).** A specific technique of rule by euphemism — *narrower* than congruence, grade `narrowMatch`. This cannot be expressed as an altLabel at all: the relation being asserted is subsumption, not synonymy.

**What turns on it.** If altLabel wins, no hub exists, item 4 becomes trivial (only catalogs carry IRIs), and the attribute vocabulary is annotations on properties. If identified terms win, a small mapping-only scheme exists outside every catalog — which A permits at no cost.

---

## 3. Per-perspective value classification

**The question.** May a perspective supply its own classification of a property's *values* — its own scale — rather than drawing from a shared value scheme? (Recorded unresolved in HO-II.d.3: *"`int:altitude` and the Integral bands — spoke or scheme, unresolved."*)

**Intention.** To decide whether a perspective can bring a first-class taxonomy of a property's range, or whether all value vocabularies are shared furniture that every perspective draws from.

**Rationale.** Most values are genuinely cross-cutting: *deontic / consequentialist / aretaic* applies to any perspective. Some scales are authored by one tradition and are not neutral instruments — the Integral bands report Gebler and Gilligan through Wilber's synthesis. Treating such a scale as shared silently universalises one author, which is the v1 error committed at value granularity.

**Explanation.** Three placements are available: (i) one shared value scheme; (ii) a scheme keyed to the attribute, e.g. `CausalModelScheme`, holding values authored by several perspectives; (iii) a scheme inside the perspective's own vocabulary, with value-level mappings outward.

**Examples.**

1. **Integral altitude.** Wilber's bands, magic through rational. Under (i) they become the official scale of developmental altitude for every perspective — false. Under (iii) they are Integral's scale, and psychology's Kohlberg/Gilligan stages `closeMatch` it, with the scope difference recorded.
2. **`accountabilityLocus` values: {named agent · role · institution · Nobody}.** "Nobody" is a critical-theory contribution; a tort perspective has no such value and no use for it. So even a shared property's value set can be perspective-derived at one end — which means (i) is already false in miniature.

**What turns on it.** (iii) means value schemes multiply and comparison must be done at value level as well as category level. (i) means one tradition's scale becomes universal — precisely what the invariant forbids one level up.

---

## 4. `hov:` versus `hovoc:`

**The question.** Do hub concepts and catalogs share one prefix, or two — `hov:` for hubs, `hovoc:` for catalogs and categories?

**Intention.** To make the kind of object visible in the IRI, so a query result, a diff or an error message identifies what it is looking at without opening a file.

**Rationale.** The 2026-11-28 decision made `hovoc:` "the official prefix for the vocabulary layer (catalogs and their categories)". A hub is neither a catalog nor a category — it is a concept naming a property. Under one prefix, `hovoc:congruence` (hub) and `hovoc:CongruenceCategory` (a category, if one existed) differ by one character and mean entirely different things.

**Explanation.** Prefixes carry no semantics — no reasoner reads them. They are a naming convention, and their only job is human and mechanical legibility. The split is therefore cheap in logic and costly only in IRIs.

**Examples.**

1. **`grep` output.** `hov:congruence` beside `hovoc:LegalHarmCatalog` sorts which is which at a glance. One prefix forces the reader to check whether the IRI has members or matches.
2. **A SHACL failure.** "`hovoc:congruence` has no `skos:inScheme`" — under one prefix the reader must first determine whether that is a defect or a category that lost its home. Under two, the message names its own kind.

**What turns on it.** IRI churn now, against a permanent readability gain. Note the split half-exists already: the crosswalk uses `hov:` for hubs, the model uses `hovoc:` throughout.

---

## 5. HD30 — definitions vetted before anything is written

**The question.** Is every category definition vetted one by one before any `usesHarmCategory` link is written or any definition edited?

**Intention.** To stop the taxonomy being built on unverified definitions, which would make every match, every zero-hit, every gap and every count downstream wrong.

**Rationale.** On 11-28 the matrix was found to match council reviews to *definitions*, not to the reviews' own words. The definitions are therefore load-bearing evidence, and untested evidence. HD30's test is whether the matches change when the definitions change.

**Explanation.** The load grows under A in two directions: branch categories now need real definitions rather than child lists, and the 31 v1 categories need vetting *and* a holder. HD30 is therefore not only quality control — it is the only route to attributing the v1 legacy at all.

**Examples.**

1. **Non-congruence.** Definition A — "official action contradicts a declared rule" — matches Fuller and not Kant, making it a legal category. Definition B — "a lens fails to do what it says it does" — matches all five, making it a hub. The same label, two different objects, depending on prose nobody has vetted. That is the failure mode in one sentence.
2. **`hovoc:HedonicCategory`.** Defined as "harm consisting in unpleasant experience", it belongs to an experiential perspective. Defined as "harm to welfare measured by preference satisfaction", it belongs to an economics-adjacent one. Same label, two possible holders, and `V1HarmCatalog` never recorded which. No amount of structure can recover that; only the definition can.

**What turns on it.** HD30 blocks every `usesHarmCategory` link, every `skos:inScheme` generation, the broader-tree review and the v1 re-homing. Skipping it means the seven catalogs encode guesses as if they were findings.
[Timestamp: 2026/12/07 18:52:53]

**user**: I think we can go officially confirm #1 adopt A

you said it changes  2,3,4.  please restate 2,3,4
[Timestamp: 2026/12/07 19:08:50]

**ai**: A is logged. Here is what it does to 2, 3 and 4 — these are now restatements under A, not repeats.

## 2. `skos:altLabel` or an identified term for crossed property names

**What A changes.** The question becomes **property-only**. A removes every category-level need for a name to be identified: names are local, sharing is an edge, and `exactMatch` already forms the equivalence class without a node. So the only crossed names left are the `ho:` properties, whose equivalence is forced.

**The question now.** Does a tradition's term for a property become a bare `skos:altLabel` on the hub, or an identified `skos:Concept` in a discipline vocabulary, mapped at a grade?

**New constraint.** If identified, the terms live in a **non-catalog** scheme. The invariant forbids two perspectives' *categories* in one scheme; a scheme of property terms is a different member class and is permitted. So a perspective owns its catalog, and may additionally own discipline vocabulary schemes. "Catalog" is a role, not a synonym for "scheme".

**Examples.**

1. **`phil:zhengming`.** Needs source (*Analects* 13.3), scope difference (a name as a promise about function), grade (`closeMatch`). As an altLabel all three vanish.
2. **`pol:sprachregelung`.** `narrowMatch` — narrower than congruence. `skos:altLabel` asserts synonymy, so this is not merely thin, it is false.

**Stakes under A.** Low. Getting this wrong corrupts the mapping layer, not a catalog.

## 3. Per-perspective value classification

**What A changes.** The invariant governs **catalogs only**. A value scheme is keyed to a property, not a perspective, so it sits outside the invariant. But A forces a distinction that was previously invisible: a perspective may own **two kinds of scheme** — its catalog (categories) and one or more value schemes (values). `hasVocabulary` must reach both; "Catalog" names only the first.

**The question now.** May a perspective author its own value classification for a property, and if so, is that scheme keyed to the property, or owned by the perspective as a second scheme alongside its catalog?

**New constraint.** Without that distinction, a perspective's own scale would be dropped into its catalog, and the invariant would be broken by an object that is not a category.

**Examples.**

1. **`int:altitude`.** Wilber's bands. Under A this is a clean case: a value scheme owned by the Integral perspective, linked from the shared `developmentalAltitude` values by value-level `closeMatch`. Not a catalog; not a universal scale.
2. **`accountabilityLocus` — the value "Nobody".** Critical theory's contribution, sitting inside an otherwise shared value set. Under A you record its authorship as provenance on the value, and need no separate scheme. That is the cheap path, and it shows the gradient: provenance for one value, a whole scheme only when the classification itself is one tradition's.

## 4. `hov:` versus `hovoc:`

**What A changes.** The layer now has exactly **four** object kinds — catalog, category, hub, value scheme/value. The question is no longer "one prefix or two" but **"one prefix per kind, or one prefix plus per-kind naming conventions?"**

A also settles one thing outright: `hovoc:` no longer has to cover "a concept that names a property", because that is a hub. Its scope is exactly catalogs and categories. So giving hubs `hov:` becomes a readability choice, not a semantic rescue.

**New requirement.** Value schemes and values must be distinguishable from catalogs and categories — they share a namespace and obey a *different* invariant.

**Examples.**

1. `hovoc:LegalHarmCatalog` and `hovoc:SanctionValue` — same prefix, different kind, distinguished by suffix and by `a skos:ConceptScheme` versus `a skos:Concept`.
2. `hov:congruence` — obviously not a catalog, and under A it can no longer be mistaken for one.

---

## What changed in the record

One row added to [[Decisions_Log]] (2026-12-07), newest first. It records: one home per category; no shared categories; the container invariant; `V1HarmCatalog`, `HarmCategory` and `MergedHarmCatalog` leave the vocabulary layer; the narrow of draft-model line 231; the partial supersession of the 12-02 clause; `broader` and `closeMatch` never inside a catalog; `<Perspective>HarmCatalog` naming; no universal root.

Status: **Settled (design); migration blocked by HD30.**

Three things I deliberately did **not** touch:

- **The 12-02 row.** Vault convention is that history is not edited; the new row names the clause it supersedes instead.
- **The draft model, line 231.** It still reads "several perspectives may use one category". Narrowing it is a content edit, and HD30 bars those until definitions are vetted. The log now governs.
- **The handoff.** Its Status line still says "No decision was logged on 2026-12-07", which is now false. Want me to update that line and add the row reference?
<!-- copilot-message {"tools":["read (read): 00_Admin_and_Decisions/Decisions_Log.md"]} -->
[Timestamp: 2026/12/07 19:08:50]

**user**: #2.   please show a branch of  2 perspectives (if that is the holder of the properties that concern us) that shows the problem for 3 different examples that don't use non-english names
[Timestamp: 2026/12/07 19:17:05]

**ai**: Three branches, English terms only. Each shows the same property held by two perspectives, and why `skos:altLabel` cannot carry the second term.

## 1. `ho:congruence` — the term is narrower

```
ho:congruence                      property   (owl:ObjectProperty, on PerspectiveType)
└── hov:congruence                 hub        (skos:Concept, the plain-English name)
    ├── law:congruence             Legal Theory & Jurisprudence
    │     source  Fuller, The Morality of Law (1964)
    │     scope   rule systems and the officials who run them
    │     grade   closeMatch
    └── pol:doublespeak            Political Theory & Rhetoric
          source  Orwell, "Politics and the English Language" (1946)
          scope   deliberate concealment only; excludes indifference and misreading
          grade   narrowMatch
```

As an altLabel: `hov:congruence skos:altLabel "doublespeak"@en`. That asserts one concept with two names.

What is lost:

- **Direction.** `narrowMatch` says the term covers less than the hub. `altLabel` has no direction — it can only say "same".
- **Scope.** You can put a `scopeNote` on the hub, but it would then apply to *all* its names. You cannot say "this name is narrower" without narrowing the concept itself.
- **The exclusion.** Indifference, misreading and inaccessibility are exactly what distinguishes Fuller's congruence from Orwell's doublespeak. As a synonym, they become unstateable.

## 2. `ho:omission` — the terms are different kinds of thing

```
ho:omission
└── hov:omission                      hub
    ├── law:failureToWarn             Legal Theory & Jurisprudence
    │     source  duty doctrine; Restatement (Second) of Torts §388
    │     scope   a duty owed to a party who could have been warned
    │     grade   narrowMatch
    └── cog:inattentionalBlindness    Cognitive Science & Theory of Mind
          source  Neisser & Becklen (1975); Simons & Chabris (1999)
          scope   an empirical limit of attention; no duty, no agent failure
          grade   relatedMatch
```

One is a **normative duty** — someone owed something and did not get it. The other is an **empirical limit** — the world was visible and was not seen. Both are omissions; neither is another name for the other.

As altLabels, a legal obligation and a perceptual finding become interchangeable. Nothing in `skos:altLabel` can say "related, not equivalent", so the grade disappears and with it the only record that one is a claim about what is owed and the other a claim about what is possible.

## 3. `ho:accountabilityLocus` — the terms point opposite ways

```
ho:accountabilityLocus
└── hov:accountabilityLocus          hub
    ├── law:piercingTheVeil          Corporate & Commercial Law
    │     source  doctrine; Salomon v Salomon (1897) to Prest v Petrodel (2013)
    │     scope   a remedy: removes a shield, restores a named bearer
    │     grade   relatedMatch
    └── pa:problemOfManyHands        Public Administration Ethics
          source  Thompson, "Moral Responsibility of Public Officials" (1980)
          scope   a diagnosis: accountability disperses until no bearer remains
          grade   narrowMatch (the "Nobody" value of the locus)
```

Veil-piercing names the **fix**. Many-hands names the **failure**. They sit at the same property and describe movement in opposite directions.

As altLabels they become two names for one thing — which is the precise inversion of the truth. And note the second consequence: the value "Nobody" in `{named agent · role · institution · Nobody}` exists only because many-hands named it. Flatten the term to a label and the value loses its provenance.

## What each grade carries that a label cannot

| Need | Device |
|---|---|
| another name for the same concept | `skos:altLabel` |
| a name that is **narrower** | `narrowMatch` to an identified term |
| a name that is **broader** | `broadMatch` |
| a name for a **different kind** of thing | `relatedMatch` |
| **where the name comes from** | `dcterms:source` on the identified term |
| **what the name excludes** | `skos:scopeNote` on the identified term |

All three examples fail for one reason: **`altLabel` carries a string, and none of these terms is only a string.** Each is a claim — with a source, a boundary, and a direction.

## One dependency this display exposes

In examples 1 and 2 the second holder is a **discipline**, and in 3 it is one too. Whether disciplines are `PerspectiveType`s is open — S21 was deferred on 2026-11-26. So item 2 has a hidden prerequisite:

> The holder of a crossed term must be a `PerspectiveType`, or the discipline vocabulary needs a different owner relation.

If disciplines stay outside the model, then `pol:doublespeak` has no holder to point at, and the identified-term route in item 2 fails at its first step — not for lack of need, but for lack of a bearer.
[Timestamp: 2026/12/07 19:17:05]

**user**: why do you say that 
In examples 1 and 2 the second holder is a discipline, and in 3 it is one too. Whether disciplines are PerspectiveTypes is open — S21 was deferred on 2026-11-26. So item 2 has a hidden prerequisite:

The holder of a crossed term must be a PerspectiveType, or the discipline vocabulary needs a different owner relation.


who is the holder of "omission" do you mean rdfs:domain?
who or what is the second holder?  is that the recipient or victim or impacted party of the harmcategory?
[Timestamp: 2026/12/07 19:30:23]

**ai**: My sentence was wrong, in three ways at once. Answering your questions first.

## Is "holder" = `rdfs:domain`?

No. `rdfs:domain` is a schema constraint: it says the *subject* of a triple must instantiate a class. If `ho:omission` were declared with domain `PerspectiveType`, that means "whoever asserts an omission is a PerspectiveType". A constraint, not a holder.

## Who is "the holder of omission"?

Nobody. `ho:omission` is an `owl:ObjectProperty`. Properties have a domain and values; they are not held. What has a holder is a **perspective** — `heldBy` runs from a community or institution *to* a `PerspectiveType`. That is the only legitimate use of the word, and its domain kinds are open (S15/S22).

## What is "the second holder"?

It was my shorthand for **the second branch in the two-perspective display** — the discipline that coins the term. In example 2 that is `cog:inattentionalBlindness`, a `skos:Concept` in a discipline vocabulary.

It is **not** the recipient, victim or impacted party. That role is `hasBearer` on a `HarmDetermination`, one layer away: it names whose interests were set back in a case. Nothing in the vocabulary layer records a victim.

So the word did three jobs badly: domain, branch, and scheme ownership. Here they are, separated.

| Role | Where it lives | Example |
|---|---|---|
| **Domain** | `rdfs:domain` on the property | `ho:omission` — subject must be a `PerspectiveType` |
| **Subject** | the subject of an assertion | `hovoc:LegalPerspectiveType ho:omission _:o` |
| **Value** | the object of that assertion | `_:o` — what was left out, in a case type |
| **Scheme owner** | scheme → owning thing | who owns the `cog:` vocabulary |
| **Holder** | `heldBy`: holder → perspective | the profession that carries Legal Theory & Jurisprudence |
| **Affected party** | `hasBearer` on a determination | the person whose interests were set back |
| **Producer** | provenance | the council run that wrote the prose |

## What the prerequisite should have said

Not *"the holder of a crossed term must be a `PerspectiveType`."* That sentence mixes four of the seven roles.

Correctly:

> A crossed term is a `skos:Concept` in a discipline vocabulary. For the identified-term route in item 2 to work, that vocabulary needs an **owner**, and `hasVocabulary` must range over it as well as over the catalog. If disciplines are not `PerspectiveType`s (S21, deferred 2026-11-26), then the owner cannot be a perspective, and either a second owner relation is needed or the discipline vocabularies have no owner at all.

That is the real dependency: **scheme ownership**, not a property holder. And it is narrower than I made it sound — it bites only if item 2 answers "identified term". If item 2 answers "`skos:altLabel`", no discipline vocabulary exists and the prerequisite disappears.

Which is worth noting, because it puts a price on item 2 that I had not stated: choosing identified terms does not just add a scheme, it forces S21 to be answered.
[Timestamp: 2026/12/07 19:30:23]

**user**: please explain in more depth but as to an uninitiated newbie.
what scheme would need to be added? is this a concept scheme? for what purpose? containing what concepts? what does the price of this buy us in plain english
[Timestamp: 2026/12/07 19:35:25]

**ai**: 

# The scheme behind item 2, explained from scratch

Short answer first: **yes, it is a `skos:ConceptScheme` — but of a second kind.** Not a catalog. It holds *words*, not harms. Adding it breaks nothing that A settled, because A's invariant governs catalogs only.

---

## 1. Start with what a "concept scheme" even is

Forget the ontology for a second. A **concept scheme** is just *a bag of named ideas that are published together and belong together*. That's all SKOS gives you. A bag has:

- an IRI (a name for the bag),
- a label (what humans call it),
- members, each a `skos:Concept` with its own IRI, label and notes.

"A bag of the colours in our design system" is a concept scheme. "A bag of the job titles we use" is a concept scheme. There is nothing profound about the container. Everything interesting is in **which bag a thing is in** and **what each member carries**.

So the question "is this a concept scheme?" is easy. The real question is: *what goes in the bag, and what does a member carry that a bare label cannot?*

## 2. Two bags now, doing different jobs

Your layer currently has one kind of bag: the **catalog**. One perspective's harm categories, one perspective per bag.

Item 2 asks for a second kind:

| | Catalog | Discipline vocabulary |
|---|---|---|
| Is a `skos:ConceptScheme` | yes | yes |
| Members are | harm categories (`PerspectivalHarmCategory`) | **terms** — one tradition's name for a schema property |
| Example IRI | `hovoc:LegalHarmCatalog` | `law:` scheme |
| How many | one per perspective | one per discipline or tradition, as needed |
| Governed by the "no two perspectives" invariant | **yes** | **no** — it holds terms, not categories |
| Owner | the perspective | *open* — this is the price (see §7) |

The second bag does not contain a single harm category. That is why it can exist without touching the invariant you just adopted.

## 3. What is actually inside the second bag

One member, fully written out. This is the whole answer to "containing what concepts?":

```
law:congruence                        a  skos:Concept
    skos:inScheme    law:vocabulary
    skos:prefLabel   "congruence"@en
    skos:altLabel    "the eighth desideratum"@en
    skos:definition  "The requirement that officials actually apply
                      the rules the same authority declared."@en
    skos:scopeNote   "Rule systems and their officials. Excludes one
                      agent's private maxim, and excludes deliberate
                      concealment."@en
    dcterms:source   Fuller, The Morality of Law (1964)
    hov:congruence   skos:closeMatch  law:congruence
```

Read it as a **file card**, not a word:

- the word itself (`prefLabel`),
- other names it goes by (`altLabel`),
- what it means (`definition`),
- what it does *not* cover (`scopeNote`),
- who said it (`dcterms:source`),
- how close it is to the plain-English hub, and which direction the difference runs (`closeMatch`, `narrowMatch`, `relatedMatch`).

Six fields. A `skos:altLabel` on the hub can hold **one** of them: the word.

## 4. The one-line reason it cannot just be an `altLabel`

`skos:altLabel` has a fixed meaning in SKOS: *another label for the same concept*. It does not mean "a related word". It means **synonym**.

So if you write:

```
hov:congruence   skos:altLabel   "doublespeak"@en
```

you have not under-described doublespeak. You have **asserted something false** — that "doublespeak" and "congruence" are two names for one idea. They are not. Doublespeak is a *deliberate* sub-case; congruence also covers honest drift, indifference and bad drafting. The exclusion is the whole point of Fuller's version, and the `altLabel` erases it.

A grade is not a label. That is the entire argument in six words.

**Analogy.** `altLabel` is a second name on the same door. The discipline scheme is a separate address with a note: *same building, different floor, here's the lease*. If two things really are the same flat, the note is overkill. If they are not, the second name on the door is a lie that visitors will act on.

## 5. What the bag is *for* — four jobs, in plain English

1. **Say "close, not the same" without lying.** The mapping grade carries a direction: narrower, broader, related. SKOS gives you five of these and no way to express any of them in a label.
2. **Keep each tradition's own words.** The plain-English hub name is nobody's term. It stops any one discipline from owning the idea. The scheme is where each discipline keeps its own wording intact.
3. **Answer per-discipline questions.** *"Which legal terms name this property?"* is `?t skos:inScheme law:vocabulary`. With labels you can only ask *"does some string somewhere contain this word?"* — which is text search, not knowledge.
4. **Record provenance and boundary.** Where the term comes from and what it excludes. This is the difference between a vocabulary and a glossary.

Note what the bag does **not** do: it does not reconcile anything, rank anything, or choose a winner. It makes the disagreement *stateable and inspectable*. That is the whole product.

## 6. What it does not contain — worth saying explicitly

- **No harm categories.** Those live in catalogs. If a harm category ended up here, A's invariant would be broken by an object that is not a category.
- **No case records, no assessments, no victims.** Nothing about a particular harm event.
- **No second copy of the property.** `ho:congruence` stays in `ho:`, declared once. The bag holds *names for it*, never another property.
- **No universal scale.** A value scheme (item 3) is a third kind of bag. Do not merge them.

## 7. The price, itemised

Nothing about the price is hidden or large, but it is real:

| Cost | What it means |
|---|---|
| **One more bag per discipline** | with its own IRI and namespace (`law:`, `pol:`, `cog:`, `pa:`) |
| **A mapping edge per term** | plus a grade and a `scopeNote` each; this is authoring work, and grades are judgement calls |
| **An owner for the bag** | `hasVocabulary` currently runs perspective → catalog. A discipline vocabulary needs an owner too. If disciplines are not `PerspectiveType`s (S21, deferred 2026-11-26), either a second owner relation is needed or the bag has no owner |
| **Discipline vocabularies become visible as objects** | and item 4's prefix question becomes four kinds, not two |

That third row is the one I overstated last time. It is **not** "the holder of a crossed term must be a `PerspectiveType`." It is: *the bag needs an owner, and only `PerspectiveType` is currently able to be one.* The pressure on S21 is a consequence of the choice, not a premise of it. If you answer item 2 with `altLabel`, the pressure disappears entirely — and so does the bag.

## 8. What the price buys, in one paragraph of plain English

Right now the ontology can say two things about two traditions' words: *"these are the same word"* or *"these are different words."* It has no way to say **"these are nearly the same, and here is precisely where they part."** Nearly-the-same is where almost all real cross-disciplinary work happens. A legal duty to warn and a cognitive limit of attention are both omissions; neither is the other; and if you flatten them into two labels on one concept, you have quietly asserted that a claim about *what is owed* and a claim about *what is possible* are the same claim. Every reader downstream inherits that error and cannot see it.

The bag buys exactly one thing: **the ability to be honest at the point where two traditions almost agree.** You pay one scheme, a handful of fields per term, and a decision about who owns the scheme. You buy the difference between a thesaurus and a record of what people actually meant.

That is the whole trade. It is cheap in structure and expensive in judgement — which is why the grades need a human, and why item 2 is a real decision rather than a formality.

---

Two things I have **not** done: no ledger row, no note filed. Relevant background sits in [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] (the `hov:congruence` and `hov:omission` worked examples) and [[HO-II.d.3 Hub and Spoke Pattern]].

Want me to (a) answer item 2 as *identified terms, disciplines own their bags*, (b) take the `altLabel` route and close the hub layer down to annotations, or (c) hold at the explanation?
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Vocabulary Crosswalk - Concept Hubs and Discipline Schemes.md"]} -->
[Timestamp: 2026/12/07 19:35:25]

**user**: when you say term, do you mean property?  if not what term are you talking about?
how would you name this scheme? what is it intended to distinguish?  What are it's member concepts?

when you say one scheme a handfull of fields per term
do you mean one scheme per term or one scheme total and a handful of fields per term
[Timestamp: 2026/12/07 19:45:37]

**ai**: 

# 1. No — a term is not a property

That word has been doing two jobs in my replies, and the split is exactly what item 2 decides. Here is the disambiguation, then the fix.

| Word | What it names | IRI example | Kind |
|---|---|---|---|
| **property** | the thing an assessment records | `ho:congruence` | `owl:ObjectProperty` |
| **hub concept** | the plain-English name of a property, owned by no discipline | `hov:congruence` | `skos:Concept`, in no scheme |
| **discipline concept** | one tradition's name for that property, with its own scope | `law:congruence` | `skos:Concept`, in a discipline terminology scheme |
| **category** | a harm a perspective recognises | `hovoc:NonCongruenceHarmCategory` | `skos:Concept`, in a catalog |
| **value** | what a record fills in | `"named agent"` or a value concept | literal or concept |

`ho:congruence` and `law:congruence` are not two spellings of one thing. One is a slot in the structure; the other is a claim about how a tradition uses a word. An assessment writes `ho:congruence`; the reader who asks "what does law mean by that?" is answered by `law:congruence`.

**Where the ambiguity actually lives.** "Term" can mean the *string* ("congruence") or the *node that carries the string*. Under the `altLabel` route there is only a string. Under the identified route there is a node. So the sentence "a term needs a source, a boundary and a grade" is only true if "term" means node. That is item 2 in one sentence.

**Proposed fix.** Retire bare "term" as an object word. Keep it for the string only. Call the node a **discipline concept** — which is also the successor to "spoke", retired earlier. That gives four object kinds in the layer, matching item 4: catalog, category, hub concept, discipline concept.

# 2. What the scheme distinguishes

Four separations, and the third is the one people forget:

1. **This tradition's word from the plain name.** "Doublespeak" ≠ "congruence".
2. **This tradition's word from another's.** Legal congruence ≠ political doublespeak.
3. **A tradition's *name for a property* from a tradition's *category of harm*.** Both live with the same owner, in different bags, and never overlap. This is the distinction that stops a terminology scheme being mistaken for a second catalog.
4. **The scope of the word from the scope of the property.** The property is one thing; five traditions bound it five ways, each recorded.

Separation 3, concretely, inside one perspective:

```
Legal Theory & Jurisprudence
├── hovoc:LegalHarmCatalog          bag of categories
│   └── hovoc:NonCongruenceHarmCategory       a harm law recognises
└── law:LegalTerminology            bag of discipline concepts
    └── law:congruence                        law's name for ho:congruence
```

Two bags, one owner, different member classes. A category says *"this is a harm"*. A discipline concept says *"this is what a tradition calls the thing the property measures"*. No member appears in both.

# 3. Naming it

Following A's convention (`<Perspective>HarmCatalog`, short IRI, full label):

| Scheme IRI | `skos:prefLabel` |
|---|---|
| `law:LegalTerminology` | Legal Theory & Jurisprudence Terminology |
| `pol:PoliticalTerminology` | Political Theory & Rhetoric Terminology |
| `cog:CognitiveTerminology` | Cognitive Science & Theory of Mind Terminology |

**Not** `law:vocabulary`. We retired `LegalPerspectiveVocab` precisely because "vocabulary" is the **layer** name; reusing it as an object name repeats the error one level down. "Terminology" is the honest English for a body of terms, and it cannot be confused with a catalog.

# 4. Its members

One member per *(property, tradition)* pair where that tradition names the property — sparse, not a matrix:

```
law:LegalTerminology
├── law:congruence          → hov:congruence        closeMatch
├── law:failureToWarn       → hov:omission          narrowMatch
├── law:piercingTheVeil     → hov:accountabilityLocus  relatedMatch
├── law:willfulBlindness    → hov:omission          narrowMatch
└── law:negligence          → hov:omission          relatedMatch
```

Explicit **non-members**, since these are the likely confusions:

- `ho:congruence` — a property; lives in `ho:`, declared once.
- `hov:congruence` — a hub concept; belongs to no scheme.
- `hovoc:NonCongruenceHarmCategory` — a category; lives in the catalog.
- `hovoc:LegalHarmCatalog` — the other bag.

Read off [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]: if `law:` and `pol:` are separate bags, each can have a `congruence` member without collision, because `skos:prefLabel` is unique *within* a scheme. One global bag would force those two to be told apart by prose alone — which is the 2026-11-28 label-collision problem, back again.

# 5. One scheme per term, or one scheme total?

**One scheme per discipline. Many concepts per scheme. Fields per concept.**

| Quantity | Count |
|---|---|
| Schemes | one per discipline (≈11, not 7) |
| Concepts | many per scheme, one per *(property, tradition)* pair |
| Fields | six per concept — label, altLabel, definition, scopeNote, source, mapping grade |

So "a handful of fields per term" was sloppy of me too: it is a handful of fields **per concept**, and the number of schemes is the number of disciplines. Not one scheme per term — that would be thousands of one-member bags.

**Why not one global bag with a `discipline` field on each concept?** Because that is the `V1HarmCatalog` defect one level down: a single container asserting a unity that does not exist, with provenance demoted to a field. It also makes `prefLabel` globally unique, so two traditions' identical words collide. One bag per discipline, exactly as one catalog per perspective.

# 6. The dependency this exposes — and it is sharper than I said

Catalogs are per **perspective** (7). Terminology schemes are per **discipline** (≈11: law, ethics, philosophy, political theory, philosophy of science, cognitive science, physics, literature, sociology, psychology, Integral).

These are not the same partition, and the crosswalk already proves it:

| Discipline concept | Produced by |
|---|---|
| `pol:sprachregelung` | Logic Council |
| `sci:cargoCultScience` | Physics Council |
| `sci:anomaly` | Physics Council |
| `sci:agnotology` | Cognitive Council |
| `lit:omelas` | Sci-Fi Council |
| `soc:sacrificeZone` | Sci-Fi Council |

`sci:` alone spans two councils. One discipline's bag is filled by several.

So the owner of a terminology scheme cannot be "the perspective that produced it" — a council is a **producer**, and production is provenance, not ownership. Which means:

> **A discipline is not a `PerspectiveType`, and not a council. It needs to be a third kind of owner, or the terminology schemes have no owner at all.**

That is the real price, stated correctly this time. Item 2 does not merely force S21; it reveals that a `Discipline` class is missing from the model, independent of S21. Note the asymmetry with A: a catalog is one-per-perspective and its owner is never in doubt. A terminology scheme is one-per-discipline and has no owner class to point at.

---

So the three answers: **no, a term is not a property** — it is a `skos:Concept` in a discipline terminology scheme, and I should call it a discipline concept; **one scheme per discipline** named `<Discipline>Terminology`, distinguishing the tradition's word from the plain name, from other traditions' words, and from the tradition's own harm categories; members are one concept per *(property, tradition)* pair, sparse.

Still no file change and no ledger row. The open dependency is now explicit: does `Discipline` become an owner class, which is a model addition rather than a naming choice?
[Timestamp: 2026/12/07 19:45:37]

**user**: so law:failureToWarn seems to be a skos:narrower of law:failureOfDuty that could be skos:narrower of law:omission
law:omission (if it existed) could be skos:narrowMatch of hov:omission

is narrowMatch semanitcally similar to closeMatch to a narrower concept?
[Timestamp: 2026/12/07 19:55:09]

**ai**: 

# Short answer: no — they are duals, not synonyms

They are the two closest things SKOS has to each other, and they fail in opposite directions.

| | `A narrowMatch B` | `A closeMatch C`, where `C skos:narrower B` |
|---|---|---|
| What is compared | A to **the whole** of B | A to **one branch** of B |
| Direction | asserted: A is the more specific | none — `closeMatch` is symmetric |
| Does it claim "A is less than B" | **yes** | **no** |
| Where narrowness comes from | the relation | B's own hierarchy, which is not about A at all |
| Transitive | no | no |
| Needs B to have branches | no | yes, by construction |

One carries **direction without structure**. The other carries **structure without direction**. Neither carries both.

## Why they are not interderivable

Take your two statements:

- **P:** `law:omission narrowMatch hov:omission`
- **Q:** `law:omission closeMatch hov:blindSpot`, where `hov:blindSpot skos:narrower hov:omission`

**P does not imply Q.** The hub may have no branches at all, in which case Q cannot be written. Narrowness is a claim about two words; it needs nobody's hierarchy.

**Q does not imply P.** `closeMatch` is symmetric and says "interchangeable in some applications". A discipline concept can be *broader* than the branch and still close to it. Then Q is true and P is false. Substituting one for the other would silently reverse the direction.

So the answer to your question is: **semantically adjacent, logically independent.** They coincide only when the hub has exactly one branch, which is the case where neither is worth writing.

## What your chain gets right

The shape is correct, and it is already the vault's pattern:

> "each discipline term maps to the branch it fits, not to the hub directly" — [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]], line 41

That note does exactly what you describe, on the law side:

```
hov:omission
└── hov:blindSpot                      skos:narrower
    ├── hov:negligentBlindSpot         skos:narrower
    └── hov:suppressedBlindSpot        skos:narrower

law:negligence        ── relatedMatch ──▶  hov:negligentBlindSpot
law:willfulBlindness  ── narrowMatch  ──▶  hov:suppressedBlindSpot
```

Two law concepts, both about omissions, mapped to **two different branches**. The law hierarchy above them is not walked; each edge attaches where the meaning attaches.

So: yes, a discipline's own taxonomy should exist, and the mapping should attach at whichever of its concepts carries the distinct claim — not at the family head.

## One rule your chain would need

**`narrowMatch` must not be chained onto `skos:broader`.**

```
law:failureToWarn  skos:broader  law:failureOfDuty  skos:broader  law:omission
                                                                      │
                                                             narrowMatch
                                                                      ▼
                                                                hov:omission
```

Nothing may be inferred along that path. Specifically, it does **not** follow that `law:failureToWarn narrowMatch hov:omission`, and it emphatically does not follow that `law:failureToWarn skos:broader hov:omission` — that would put a legal concept inside a hub's hierarchy, which is the category error the whole design exists to prevent.

Children do not inherit their parent's mapping. If a child needs a different comparison, it gets its own edge. SKOS makes `narrowMatch` non-transitive for exactly this reason, and it states that mapping properties are not to be combined with the semantic relations.

## Where I would push back on the middle term

`law:failureToWarn ⊂ law:failureOfDuty ⊂ law:omission` mixes two axes.

- **`omission`** names a kind of **conduct** — nothing done where something was expected.
- **`failureOfDuty`** names a **breach** — a norm not met.
- **`failureToWarn`** names a **particular breach**.

A duty is not a narrower omission; it is a different sort of thing that an omission can violate. So `failureOfDuty` is probably not a genus of `failureToWarn` in the way `omission` is. Pick one axis — conduct, or breach — and let the other be a property of the record. This is the taxonomy question HD30 gates, and it is law's to answer, not the ontology's.

## And a grade worth re-checking

Your chain implies `law:omission narrowMatch hov:omission` — i.e. law's word for omission is a *narrower case of* the hub's word for it.

But the crosswalk graded `law:negligence` as **`relatedMatch`**, with the reason: *"a standard for judging conduct, not a property of a lens."* Same objection applies here. The hub's `omission` is *what a lens leaves out of its verdicts*. A legal duty to warn is *what a person failed to disclose to another person*. Those are related, not nested — one is about the frame an assessment uses, the other about a duty a defendant owed.

So `narrowMatch` is probably too strong at the top of the chain, and my earlier display of `law:failureToWarn → hov:omission narrowMatch` was the coarse form. The crosswalk's branch-level, `relatedMatch` habit is the better precedent, and it is the one I would keep.

---

To state the rule cleanly, as a candidate line for the ledger when you want it:

> A mapping edge attaches to the most specific concept whose scope note justifies it. Mapping edges never chain through `skos:broader`, and no discipline concept ever acquires membership in a hub's hierarchy. Where a discipline concept spans several branches, the edge targets the hub concept above them; where it names one branch, the edge targets the branch.

Still no file change, no ledger row.
[Timestamp: 2026/12/07 19:55:09]

**user**: ok. still not getting the whole idea
you are using the word hub again:

P: law:omission narrowMatch hov:omission
Q: law:omission closeMatch hov:blindSpot, where hov:blindSpot skos:narrower hov:omission
P does not imply Q. The hub may have no branches at all, in which case Q cannot be written. Narrowness is a claim about two words; it needs nobody's hierarchy.

Q does not imply P. closeMatch is symmetric and says "interchangeable in some applications". A discipline concept can be broader than the branch and still close to it. Then Q is true and P is false. Substituting one for the other would silently reverse the direction.

So the answer to your question is: semantically adjacent, logically independent. They coincide only when the hub has exactly one branch, which is the case where neither is worth writing.






when you say one concept per property, tradition pair ... is it true that it would only be one per property in a given scheme?  since there is one scheme per tradition?
[Timestamp: 2026/12/07 20:18:44]

**ai**: 

## First, the map I never laid out

That's probably why it isn't landing. Here are all the bags in the vocabulary layer, side by side:

| Bag | Members | How many | Owner |
|---|---|---|---|
| Catalog | harm categories | 7, one per perspective | the perspective |
| Terminology scheme | discipline concepts — a tradition's name for a property | ~11, one per discipline | unresolved |
| Hub scheme | hub concepts — plain names for properties | 1, `hov:hubs` | no perspective |
| Value scheme | value concepts — types, bands, levels | as needed | unresolved |
| Value classification | one perspective's own scale | per perspective, if item 3 says yes | the perspective |

So "term" was only ever **one row** of this table: a discipline concept, a member of a terminology scheme. Every time I said "hub" I meant row three. And row three is a real scheme — `hov:hubs` — which I had not said out loud. See [[HO-II.d.3 Hub and Spoke Pattern]], line 41.

## Your question: yes, the pair collapses

One scheme per tradition means the tradition is already fixed by the scheme. So:

> "at most one concept per (property, tradition) pair" **is identical to** "at most one concept per property per scheme"

The pair adds no dimension; it names the one the scheme already carries. The count is simply:

$$|\text{members}| = \sum_{\text{tradition}} \bigl(\text{properties that tradition names}\bigr)$$

Upper bound is properties × traditions; in practice sparse, because `standardOfProof` only law names, altitude only some, and so on.

**Why I still write it as a pair.** Because the pair is the rule and the scheme is one way of implementing it. If S21 resolves so that a discipline is not an owner, or if one tradition's words end up spread over two schemes, the pair survives and "(scheme, property)" does not. It is the invariant; the scheme is the current encoding.

**The exception to watch for.** One tradition with *two* words for one property. Two answers, and only one is safe:

- The two words are `skos:narrower` of each other inside the tradition's scheme, and only the more specific one carries the mapping. *(Recommended — it is the tradition's own hierarchy doing the work.)*
- They are two independent concepts with different scope notes. *(Signal that either the property should be split, or the second word names a different property.)*

The rule to state is therefore: **at most one discipline concept per property per scheme**, and a second word is expressed as a narrower concept inside that scheme, not as a second member mapping to the same hub.

Asymmetry worth noting: the constraint runs *from properties to concepts*, not the other way. A concept may carry one primary mapping plus occasional `relatedMatch` cross-references to other hubs.

## Now the bit I was hiding when I said "hub"

You were right to stop me. Three things.

**1. `hov:hubs` is a scheme, and "hub" names both it and its members.** That is the same defect as `V1HarmCatalog` — one word, two referents — and the note already flags it as an open question (line 41, line 48). The fix is the pattern we already used:

> catalog : category :: hub scheme : hub concept

Scheme named for the set; member named for the thing. Never one word for both.

**2. `hov:blindSpot` is not a hub.** A hub names a **property**. There is no property called blind spot. On the crosswalk's own wording the hub documents `ho:omission` *"typed by branch and kind"* (line 155) — typing is a **value** operation. So `hov:blindSpot` is a value concept, or it should be. There is no property for it to name.

**3. That makes my P/Q comparison compare two different kinds of thing.** `hov:omission` is a hub. `hov:blindSpot` is a value. So:

- **P** — `law:omission narrowMatch hov:omission` — compares a discipline concept to a **property's plain name**. A compositional claim: law's word covers less than the property.
- **Q** — `law:omission closeMatch hov:blindSpot` — compares a discipline concept to a **value**. Not a compositional claim at all: it says law's word lands on *this particular kind*.

Which is why P does not imply Q, and it's a stronger reason than the one I gave. Not just "logically independent" — **different target kinds**.

And it explains the crosswalk's grades, which had looked inconsistent to me. `law:negligence` is `relatedMatch` to `hov:negligentBlindSpot` not because the match is weak, but because it is a **value-level landing**, and `narrowMatch` would be the wrong vocabulary for that. `narrowMatch` belongs on edges to the hub; `relatedMatch`/`closeMatch` belong on edges to a value.

| Target | Kind of edge | What it says |
|---|---|---|
| `hov:omission` | hub, property-level | law's word is close to, or less than, the property |
| `hov:blindSpot` | value-level | law's word names this kind of omission |
| `hov:negligentBlindSpot` | value-level, finer | ditto, more specifically |

## What is still undeclared

The crosswalk draws branches under `hov:omission` but never says which of two things they are:

- **values** of `ho:omission` — the reading its own wording supports, or
- **narrower hubs**, each naming a property — impossible today, because no such properties exist.

Until that is declared, any mapping to a branch has an ambiguous target, and the grade cannot be checked. That is a concrete piece of work, and it sits inside item 3 (value classification) rather than item 2.

---

So, to close the loop on your question: **yes**, one scheme per tradition makes it one concept per property per scheme, and the pair is just the scheme dimension written out explicitly. And the reason the whole picture kept slipping is that the illustrations put a hub and its values in one tree without labelling which node was which.

Want me to draw the whole layer once, with all five bags and one labelled node of each kind, so there is a single reference to point at?
<!-- copilot-message {"tools":["grep (search): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs"]} -->
[Timestamp: 2026/12/07 20:18:44]

**user**: not yet.  now i think i understand catalog "bag" well  and the terminology scheme "bag" as well.
i do not understand yet what the term hub in your table of bags above.   
what is this hub specifically intended to do?  what problem does it solve? rationale for why its needed? explanation? 2 examples (english)
[Timestamp: 2026/12/07 20:24:56]

**ai**: 

## What it is, in one sentence

**A hub concept is the concept that stands in for a shared property.**

The property is `ho:congruence`. It is not a concept — it is a slot in the structure. The hub is `hov:congruence`: a `skos:Concept` whose whole job is to *be* the concept version of that slot, so that the property has something concept-shaped to be compared against and written about.

That's the whole object. Everything else follows from that one sentence.

## Why a property needs a stand-in at all

This is the part that isn't obvious, so here are the three reasons, in order of force.

**1. A property cannot be a mapping target.** SKOS declares `closeMatch`, `narrowMatch`, `broadMatch`, `relatedMatch` with `skos:Concept` as both domain and range. Point one at an `owl:ObjectProperty` and nothing errors — which is worse. The reasoner quietly infers that the property *is* a concept, and the two things collapse back into one IRI. That collapse is already recorded as a defect in your own notes:

> "One local name, three elements. `developmentalAltitude` is the schema property (`ho:`), the hub concept (`hov:`), and an untyped `rdf:Description` on the property's IRI… They are different things with the same label." — [[HO-II.d.3 Hub and Spoke Pattern]], line 40

The hub exists so that those two stay apart. `ho:congruence` is the slot; `hov:congruence` is the concept; two IRIs, no punning.

**2. The property is shared, and no tradition's word may name it.** There is exactly one `ho:congruence`, and every perspective's assessment uses it — it cannot be split per perspective without fragmenting the queries and the profiles. But then what is it *called*? Not "congruence", because that is Fuller's word, and naming the shared slot after law silently makes law the owner of a Confucian and a Kantian idea too. So you need a name that is nobody's technical term: a plain-English handle. That handle is the hub.

**3. Prose needs somewhere to live that is not the schema file.** The hub carries the definition, the explanation, the scope note about the whole family. Put that on the property and every edit touches the `.owl` file, which ripples into every profile and every assessment instance. The hub is in the vocabulary layer; the ontology file stays stable.

## The metaphor is literal

The word comes from the wheel in the passage the crosswalk itself quotes — *Daodejing* chapter 11, thirty spokes sharing one hub:

- Many **spokes**: each tradition's discipline concept, `law:congruence`, `pol:doublespeak`, `phil:…`.
- One **centre**: the hub concept, which every spoke points at.
- **The centre is empty.** A hub concept has no members. It is a target, not a container. All the content is in the spokes, and all the structure is in their edges.

That's why "hub" was the right word for the *node* and the wrong word for the *scheme* (`hov:hubs`). A hub is the centre of a wheel, not the wheel.

## What it solves, stated as failures

Three ways to do without it. Each breaks differently.

| Without the hub | What goes wrong |
|---|---|
| **Name the property after one tradition** (`ho:lawCongruence`) | Law owns a five-tradition idea. The other four must map to a word that isn't theirs, and the definition states Fuller's scope as universal |
| **Hang the mappings on the property** | SKOS retypes the property as a concept. The separation in line 40 is undone |
| **Keep only pairwise edges** (`law:congruence closeMatch phil:zhengming`) | No centre, so no place for the shared definition, and no way to say "these five are one family". A clique asserts that every tradition is equally close to every other, which is false — Arendt's term is much closer to Fuller's than Kant's is. And the edges multiply: five traditions need ten instead of five |

The hub replaces a clique with a star. Each tradition is compared to **one** thing — the idea — not to every other tradition.

## What it does not do

Four negatives, because these are the confusions the word invites:

- **Not a class.** Assessments are not `a hov:congruence`. It types nothing.
- **Not a category.** It carries no harm, is not in any catalog, and has no bearer.
- **Not a scheme.** `hov:hubs` is the bag; `hov:congruence` is a member.
- **Not needed for every property.** Mint a hub when a property is *contested* — named differently, or scoped differently, by two or more traditions. `standardOfProof` is law's alone; it needs a good definition, not a hub. Hubs are for the properties where the cross-tradition argument actually exists, which is why the bag is small.

## Example 1 — `ho:congruence` → `hov:congruence`

```
ho:congruence     owl:ObjectProperty     "how far a lens's official action
                                          matches its declared rule"
                  domain PerspectiveType, with assessedBy, a degree
```

That is all the structure needs, and it is deliberately thin. It cannot say *"law calls this its eighth desideratum; political theory calls the deliberate version doublespeak; that one is narrower"* — a property has no scope note for a family of names, and it cannot receive a `narrowMatch`.

```
hov:congruence    skos:Concept           "The fit between what a lens says
                                          it does and what it actually does."
```

Now five edges land on a concept-shaped centre, each with a grade and a scope note. Without the hub: you either rename the property after law, or you put five similarity edges on a slot and lose its type, or you drop the record that five traditions name one gap. The last is the real loss — it is the finding the whole note exists to state.

## Example 2 — `ho:accountabilityLocus` → `hov:accountabilityLocus`

The property asks *where responsibility comes to rest*: a named agent, a role, an institution — or nowhere. Its value set includes **Nobody**, which is a critical-theory contribution, not a neutral option.

Two traditions approach that locus from opposite ends:

- `law:piercingTheVeil` — a **remedy**. It removes a shield so a named bearer reappears.
- `pa:problemOfManyHands` — a **diagnosis**. It shows accountability dispersing until no bearer is left.

Both are `relatedMatch` to `hov:accountabilityLocus`, and they sit at opposite ends of it. The hub is what makes that statable: *one locus, two traditions pointing in opposite directions across it.* Remove the hub and the only available edge runs between the two terms, which asserts they are related *to each other* — true but useless, and it loses the thing that matters, namely that they are two answers to the same question. It also orphans the value **Nobody**: with no hub, there is no place to record that the empty case is critical theory's finding rather than a default.

## The reason categories never get one

This is the line that makes the whole design cohere:

> A property's equivalence is **forced** — one `ho:` IRI must serve every perspective.
> A category's equivalence is **chosen** — two concepts and an edge cost nothing.

The hub exists to repair a forced sharing. Under A, categories are not shared, so there is nothing to repair. `hovoc:NonCongruenceHarmCategory` and its classical counterpart are two concepts with one `closeMatch` between them; no third thing is needed, and minting one would recreate the multi-membership `V1HarmCatalog` was retired for.

**No sharing, no hub.** That is the test.

---

So the bag row means: one scheme, `hov:hubs`, holding a small number of hub concepts, each standing in for one contested property. Still no file change. Say when you want the drawing.
[Timestamp: 2026/12/07 20:24:56]

**user**: what you are describing is what i thought the terminology scheme "bag" was for.
so the terminology scheme enables a "perspective/discipline" to talk meaningfully and in its own vocabulary about its own properties
what need does the "hub" meet that the terminology scheme does not?
[Timestamp: 2026/12/07 20:39:30]

**ai**: 

## You've found the real overlap — and one of my three reasons was wrong

Let me concede the weak part first. My three reasons were:

1. A property cannot be a mapping target.
2. The property is shared and no tradition's word may name it.
3. Prose needs a home outside the schema file.

**Reason 3 is duplicated.** The neutral definition could sit on `ho:congruence` as an annotation and be perfectly fine. It isn't a reason for the hub on its own. What forces the hub is reasons 1 and 2 together, and 2 is the one that matters.

So your instinct is right: the terminology scheme does carry the prose. It just can't carry *that* prose.

## The premise worth correcting

> "the terminology scheme enables a perspective/discipline to talk meaningfully and in its own vocabulary about **its own** properties"

Half right, and the wrong half is the load-bearing half.

The terminology scheme is exactly what you say: a tradition's voice, its word, its source, its scope, its grade. That's row two of the table, working.

But the properties are **not its own**. There is one `ho:congruence`, in `ho:`, used by every perspective's assessment, and it cannot be split per perspective without fragmenting the queries and profiles. Law does not own it; law only *names* it — and so do four others.

**If the properties were each tradition's own, the terminology scheme would be sufficient and the hub would be superfluous.** The hub exists precisely because they are not. That's the whole gap, and it is created by the sharing, not by the prose.

## The failure, written out

Two traditions, one property, no hub. To relate their words you must pick one as the target:

```
pol:doublespeak  skos:narrowMatch  law:congruence
```

Read that sentence in plain English: *"doublespeak is narrower than congruence."*

That installs **law as the definition of the family** and makes Arendt the deviation from Fuller. The Confucian term and Kant's term must then be graded against law as well, because law is the only available target. The yardstick has become a party to the comparison — silently, with nothing in the graph recording that a choice was made.

That is the exact error the design forbids one level up: `V1HarmCatalog` asserted one perspective as the container of all. Same species, smaller scale.

Now with the hub:

```
law:congruence    skos:closeMatch   hov:congruence
pol:doublespeak   skos:narrowMatch  hov:congruence
phil:...          skos:closeMatch   hov:congruence
eth:...           skos:closeMatch   hov:congruence
```

"Narrower" now means *narrower than the idea*, not *narrower than law*. No tradition is the measure, because the measure is nobody's word. The grades are comparable to each other, because they are all distances from the same point.

**That is the need the hub meets: it is the common yardstick.** A grade is a judgement of closeness *to something*. If the something varies by pair, the grades don't compose — and a star is the only shape in which they do.

## Two consequences of that

**A count needs a referent.** Convergence is "five disciplines name one gap". That is a number, and numbers attach to things. Without a hub there is no node to count edges into; you have ten pairwise similarities and no way to say *five agree*, only *ten pairs are somewhat alike*. The book's central claim is the former.

**The vocabulary needs one edge back into the schema.** `hov:congruence` documents `ho:congruence`. That single link is where a plain-English idea is tied to the slot an assessment actually fills. Strip the hub and the terminology schemes become eleven thesauri with no connection to the ontology — words about nothing in particular, unable to answer *"what does an assessment of `ho:congruence` measure?"* in any tradition-neutral voice.

## The distinction, compressed

| | Terminology scheme | Hub scheme |
|---|---|---|
| Answers | *"what does this tradition mean by its word?"* | *"what is the thing they all mean?"* |
| Member is | owned, sourced, partial, biased | unowned, plain, neutral |
| Count | ~11, one per discipline | 1 |
| Voice | **a** tradition speaking | **no one** speaking |
| Without it | one tradition becomes the yardstick | no common measure, no count, no anchor |

A terminology scheme is where ten traditions each describe the same gap from their own side. A hub is the point they are all describing. Ten descriptions with no common point give you ten descriptions and no object.

## Why no other construction avoids it

The hub is the **minimal** object satisfying three constraints at once:

- a **concept**, because mapping grades require one (a property gets retyped),
- **neutral**, because a tradition's word would privilege that tradition (the failure above),
- **anchored to the property**, because otherwise the vocabulary floats free of the schema.

Any alternative you build satisfies those three and *is* the hub under another name — a class instead of a concept, or the property re-typed. That is why it's a separate bag rather than a convention.

---

So your summary needs one word changed: the terminology scheme lets a tradition talk about the properties **it shares**. The hub is where nobody talks, so that everyone's talk can be measured.

Still no file change. And this sharpens why the hub bag stays small: it is one node per *contested* property, not one per property.
[Timestamp: 2026/12/07 20:39:30]

**user**: so is it fair to say that the hub is a "terminologyHub" that connects out to each of the DisciplineTerminologySchemes?
[Timestamp: 2026/12/07 20:46:25]

**ai**: Almost. The direction is right, the target is wrong, and the name would cost you a distinction you've just paid for.

## What's right

The shape. One centre, many edges landing on it. A star, not a container. That intuition is correct and it is the whole reason the metaphor was chosen.

## What's wrong: the edges land on **concepts**, not on schemes

The hub does not connect to `law:LegalTerminology`. It connects to `law:congruence`, which happens to sit inside that scheme.

A hub-to-scheme edge would say *"law has a word for this idea"* — and throw away the two things that carry all the content:

- **which word** — the tradition's term, its source, its scope note;
- **how close** — the grade.

Neither survives at scheme level. And you would have to invent the relation, because no SKOS mapping property goes from a concept to a scheme. You would mint a non-standard edge for the sole purpose of losing information.

There's also a number to notice. The hub's degree is not "one per terminology scheme". It is **one per tradition that names that property** — and most properties are named by one or two traditions, not eleven. `standardOfProof` is law's alone. If it warranted a hub at all, the hub would have exactly one edge.

## And the hub is not *above* the schemes

They are siblings. Three kinds of bag, side by side:

```
hov:HubScheme                     one scheme, no owner
└── hov:congruence ◀── closeMatch ── law:congruence       [law:LegalTerminology]
                  ◀── narrowMatch ── pol:doublespeak      [pol:PoliticalTerminology]
                  ◀── closeMatch ── eth:operativeMaxim    [eth:EthicsTerminology]
```

Edges cross between the hub scheme and the terminology schemes. That is consistent with the rule that a mapping edge never relates two concepts of the same scheme — which is why the hub needs a scheme of its own rather than living loose.

## On the name `terminologyHub`

Two objections, one small and one structural.

The small one: `hub` is already a member word and `scheme` a container word. `terminologyHub` puts a third noun in front, and reads as *"a hub belonging to the terminology layer"* — which is the one thing it isn't. Hub concepts and discipline concepts are different rows.

The structural one: you assigned `Terminology` to the discipline bag one message ago (`law:LegalTerminology`). Reusing it here means one word, two rows — the `LegalPerspectiveVocab` mistake and the `hov:hubs` mistake, a third time. Your own rule, applied: name the member for what it is, and keep the word unique to the row.

If a descriptive name is wanted, the honest one is **`property concept`** — it names what the thing *is* (a concept standing for a property) rather than what it *does* in a diagram. If the wheel metaphor is worth keeping, keep **hub concept** and nothing else.

## The corrected sentences

Formally:

> A hub concept is the common target of graded mapping edges coming from discipline concepts in other schemes.

Or, for a diagram caption, where connecting-to-schemes is a harmless shorthand:

> A hub concept gathers each discipline's own term for one shared property, measured against a definition that belongs to none of them.

## The one thing this leaves standing

The diagram above is clean only because `hov:congruence` has no branches. The moment you draw `hov:omission` with `hov:blindSpot` beneath it, the edges no longer all land on hub concepts — some land on values. That is still undeclared, and it is item 3's territory, not a naming problem.

No file change.
[Timestamp: 2026/12/07 20:46:25]

**user**: you say
	hub concepts — plain names for properties

please show this as a diagram for a hub and five vocabulary entries from 3 DisciplineTerminologySchemes for 5 distinct shared properties
[Timestamp: 2026/12/07 20:55:30]

**ai**: One correction before the diagram, because it changes what to draw: **one hub concept stands for one property.** So "a hub … for five distinct shared properties" is five hub concepts, all members of the single hub scheme. A hub never gathers several properties.

Here it is, five properties, three terminology schemes, sparse edges:

```
hov:HubScheme                                   1 scheme · no owner · no members
│
├── hov:congruence                    "fit between what a lens says and what it does"
│      ◀ closeMatch     law:congruence                 [law:LegalTerminology]
│      ◀ closeMatch     phil:rectificationOfNames      [phil:ClassicalTerminology]
│      ◀ narrowMatch    pol:doublespeak                [pol:PoliticalTerminology]
│
├── hov:accountabilityLocus           "where responsibility comes to rest"
│      ◀ relatedMatch   law:piercingTheVeil             [law:LegalTerminology]
│      ◀ narrowMatch    pol:problemOfManyHands          [pol:PoliticalTerminology]
│
├── hov:socialScope                   "how many the verdict is meant to cover"
│      ◀ closeMatch     law:jurisdictionalReach        [law:LegalTerminology]
│      ◀ narrowMatch    pol:theDemos                    [pol:PoliticalTerminology]
│      ◀ narrowMatch    phil:theCosmopolis              [phil:ClassicalTerminology]
│
├── hov:whoseVoice                    "whose account is admitted into the verdict"
│      ◀ closeMatch     law:standingToSue               [law:LegalTerminology]
│      ◀ narrowMatch    pol:silencing                   [pol:PoliticalTerminology]
│      ◀ closeMatch     phil:exclusionOfTheStranger     [phil:ClassicalTerminology]
│
└── hov:moralCircle                   "which kinds of being count at all"
       ◀ closeMatch     phil:theCapacityToSuffer        [phil:ClassicalTerminology]
       ◀ relatedMatch   law:legalPersonhood             [law:LegalTerminology]
```

| Hub | degree | law | phil | pol |
|---|---|---|---|---|
| `hov:congruence` | 3 | ✓ | ✓ | ✓ |
| `hov:accountabilityLocus` | 2 | ✓ | · | ✓ |
| `hov:socialScope` | 3 | ✓ | ✓ | ✓ |
| `hov:whoseVoice` | 3 | ✓ | ✓ | ✓ |
| `hov:moralCircle` | 2 | ✓ | ✓ | · |

13 edges of 15 possible.

**How to read it**

- The right-hand column is a **footnote**, not a target. Nothing points at `law:LegalTerminology`; the edges land on `law:congruence`, which happens to live there.
- The hub labels are **sentences, not terms**. That is what "plain name" means: a phrasing that belongs to no tradition, so no tradition is the yardstick.
- **Degree varies, 2 or 3, not 3 always.** Two holes are visible: no classical word for accountability locus, no political word for moral circle. Those are findings, not gaps to fill.
- **No `broadMatch` appears**, and that is typical. A tradition's word is almost always narrower than the schema property; a word wider than the slot itself is rare.

Illustrative spokes: `socialScope`, `whoseVoice` and `moralCircle` entries are invented for this diagram. `congruence` and `accountabilityLocus` come from [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]], with `phil:zhengming` shown under its English name.

**One deliberate absence.** `hov:omission` is not in the diagram, even though it is the vault's best-worked hub, because its spokes land on `hov:blindSpot`, `hov:negligentBlindSpot` and so on — which are values, not hub concepts. Drawing it here would mix the two levels the diagram is meant to keep apart. That is still undeclared and belongs to item 3.

Want this rendered as Mermaid for a note, or is the monospace version clearer for you to read?
[Timestamp: 2026/12/07 20:55:30]

**user**: so a HubScheme is a collection of member HubConcepts that describe similarity relationships (or none) between how different disciplines define or use shared properties. there would be one HubConcept representing each property shared accross 2 or more disciplines
[Timestamp: 2026/12/07 21:06:50]

**ai**: Right in outline, four corrections — one of them internal to your own sentence.

## The corrected paragraph

> A **hub scheme** is one scheme holding **hub concepts**, at most one per property that two or more traditions name. Each hub concept carries that property's plain-English account — a sentence, not a term — and is the **target** of graded mapping edges from the discipline concepts that name it. It is owned by no perspective, which is what makes it neutral. It is not a container: it holds no members, and the number of edges into it is computed, never stored.

## Where your version drifts

| You said | Corrected | Why |
|---|---|---|
| Hub concepts "describe similarity relationships" | Hub concepts **are the target** of those relationships | The edges live on the discipline concepts (`law:congruence skos:closeMatch hov:congruence`). The hub carries a label and a definition and nothing else. Degree is a query, not a property |
| "similarity relationships" | **graded mapping** — exchangeability, containment, association | Only `exactMatch` and `closeMatch` are similarity. `narrowMatch` and `broadMatch` are containment; `relatedMatch` is association. "Similarity" flattens five grades into one and loses direction |
| "between how different disciplines define…" | each tradition compared **to the hub**, never to another tradition | There are no discipline-to-discipline edges in the layer at all. That is the point of the star: `law:` and `pol:` never touch |
| "shared across 2 or more" **and** "similarity relationships (or none)" | strike "(or none)" | Your two clauses contradict. Zero edges is a node with nothing to measure; one edge is a hub carrying a definition any property could carry itself. Both are *unearned*, not designed-for |
| "each property shared" | **at most one** hub per property | Guards the real failure mode: two hubs for congruence, each holding half the spokes, neither being the common measure |

## Two things your paragraph gets exactly right

- **"member HubConcepts"** — members belong to the *scheme*, not to the hub. A hub has no members. That was the trap in the old `hov:hubs` naming and you avoided it.
- **One hub per property, not per discipline-pair.** That is why the graph is a star rather than a mesh: five traditions need five edges, not ten.

## The one thing to add

Ownership. Your paragraph is silent on it, and it is the whole reason the hub works:

> The hub scheme is owned by **no perspective**. A terminology scheme is owned by one discipline; a catalog by one perspective. Neutrality is not a style of writing, it is the absence of an owner.

## What follows, and is worth saying out loud

- **A hub is passive.** Its content is a definition and a plain label. Every judgement — how close, in which direction — is recorded on the other end of an edge, by the tradition that made it.
- **Convergence is computed.** "Five disciplines name one gap" is `COUNT` over incoming edges. Nothing on the hub asserts it, which is why it cannot go stale.
- **An unearned hub is a reportable defect**, not an invalid state: a hub with fewer than two spokes means either a tradition's vocabulary was not imported, or the hub should be retired and its definition moved to the property.

So: yes to the shape, no to "describes", no to "similarity", no to "(or none)", and add "no owner". With those five words changed, your sentence is the definition.

Want it recorded as a line in the design note, or still holding?
[Timestamp: 2026/12/07 21:06:50]

**user**: in your example diagram for the 5 HubConcepts above  I don't see a definition and a label on each.  I see what looks like a literal label containing what looks like a definition text.  I see several graded skos: mappings between properties in distinct disciplines and the single concept that is the HubConcept for each
[Timestamp: 2026/12/07 21:18:26]

**ai**: You're right on both counts, and the first one is my error.

## Defect 1: that was a definition wearing a label

I wrote `prefLabel "fit between what a lens says and what it does"`. That is not a label. A `skos:prefLabel` is a **short name**; that sentence is a `skos:definition`. The diagram collapsed the two, which is exactly the kind of conflation this whole exercise is meant to eliminate.

Here is the same hub, correct:

```
hov:congruence                                   a  skos:Concept
│  skos:inScheme          hov:HubScheme
│  skos:prefLabel         "congruence"@en
│  skos:altLabel          "word–deed fit"@en
│  skos:definition        "The degree to which what a lens says it is and does
│                          matches what it actually does in practice."@en
│  skos:scopeNote         "Neutral by construction: this account belongs to no
│                          tradition. Each tradition's scope difference is
│                          recorded on its own discipline concept, not here."@en
│  hov:documentsProperty  ho:congruence
│
├──◀ skos:closeMatch      law:congruence            "congruence"          Fuller 1964
├──◀ skos:closeMatch      phil:rectificationOfNames "rectification of names" Confucius
└──◀ skos:narrowMatch     pol:doublespeak           "doublespeak"         Orwell 1946
```

## Defect 2: the left-hand items are not properties

You read the left column as "properties in distinct disciplines". They are **concepts**:

| | Kind | Example |
|---|---|---|
| left column | `skos:Concept`, in a terminology scheme | `law:congruence` |
| middle | `skos:Concept`, in the hub scheme | `hov:congruence` |
| the property | `owl:ObjectProperty`, in `ho:` | `ho:congruence` |

`law:congruence` is not a property. It is law's *word* for the property `ho:congruence`, and the property appeared in my diagram exactly zero times — which is why the hub looked like it was merely grouping rows. The edge `hov:documentsProperty ho:congruence` above is the one my diagram omitted, and it is the hub's entire reason for existing.

Note also: all three edges cross scheme boundaries. That isn't layout choice. It is the rule that no mapping edge may relate two concepts of the same scheme.

## The five, with label and definition separated

| Hub | `skos:prefLabel` | `skos:definition` |
|---|---|---|
| `hov:congruence` | congruence | The degree to which what a lens says it is and does matches what it actually does in practice |
| `hov:accountabilityLocus` | accountability locus | Where responsibility comes to rest when an outcome is attributed |
| `hov:socialScope` | social scope | How many the verdict is meant to cover, independently of how widely concern extends |
| `hov:whoseVoice` | whose voice | Whose account is admitted into the verdict, and whose is not |
| `hov:moralCircle` | moral circle | Which kinds of being count at all |

Labels are names. Definitions are sentences. A reader can scan the first column; a machine can quote the second.

## Three things this exposes

**1. `hov:documentsProperty` is invented.** Nothing in the model yet says how a hub points at its property. The crosswalk says a hub "documents one ontology property (or class)" but never names the relation. It needs one, and it is the most important edge in the bag.

**2. The hub's plain name can collide with a tradition's technical term.** The hub is `"congruence"` and law's term is also `"congruence"`. That is legal under SKOS — uniqueness is per scheme — but it makes law the default reader's guess, which is a mild version of the privilege the hub exists to prevent. `altLabel "word–deed fit"` is a partial fix. Whether the rule should be *"a hub's prefLabel may not be any tradition's technical term"* is a live question, and I don't think it has an obvious answer.

**3. A hub carries a smaller set than a category.** Categories carry all 15 annotations, branch and leaf alike. A hub carries only the ones that make sense for it: label, altLabel, definition, scopeNote, history, provenance. It has no bearer, no affected party, no admission route, and belongs to no catalog — because it names a property, not a harm.

---

No file change. If it helps, the standing rule this earns is: **a label is a name; a definition is a sentence; never render one as the other.** That is worth a line when the design note is written.
[Timestamp: 2026/12/07 21:18:26]

**user**: a HubConcept is a neutral concept (representing a shared property) that describes itself and aligns meaning across multiple disciplines use of that property
[Timestamp: 2026/12/07 21:30:01]

**ai**: One word in that is wrong, and it is the word doing the most work.

## "describes itself" — keep it, and make it a test

That clause is better than it looks. Read strictly it is a virtue, not a tautology:

> A hub concept must be intelligible without opening any discipline concept.

If you cannot understand `hov:congruence` without first reading Fuller, the hub has failed — it has borrowed law's framing and is neutral only in name. Self-description is the operational form of neutrality. Every concept carries annotations; only the hub must be *sufficient on its own*.

## "aligns meaning" — that is the one thing it must not do

The word has two senses and they are opposites.

- **Technical:** an *alignment* is a set of correspondences between two vocabularies. In that sense your sentence is defensible.
- **Everyday:** to align means to bring into agreement. In that sense it describes precisely what the design forbids.

If a hub aligns two traditions' meanings, one of them has lost its scope note. The differences *are* the product. `pol:doublespeak` is narrower than `hov:congruence`, and the moment the hub "aligns" them, that narrowing disappears and Arendt becomes a synonym for Fuller.

And note the agency problem inside the word: *aligns across* makes the hub the actor. It isn't. Each tradition maps **to** it; it maps to nothing except the single `documentsProperty` edge back to `ho:`. The hub only receives.

So:

> It **measures** the traditions' meanings. It does not reconcile them.

Convergence — "five disciplines name one gap" — is *counted* from the incoming edges, never *produced* by the hub. If the hub produced it, it could not be audited.

## The sentence, corrected

> A hub concept is a neutral `skos:Concept` standing for one schema property that two or more traditions name. It carries a definition that must be intelligible without opening any tradition's term, and it serves as the common measure to which each tradition's discipline concept maps at a graded closeness. It measures the traditions' meanings; it never reconciles them.

Changes from yours: **aligns → measures**, and "describes itself" promoted from an aside to a stated test.

## Why this matters beyond wording

"Aligns" is how the v1 defect would re-enter. `V1HarmCatalog` and `MergedHarmCatalog` both promised a container in which perspectives were reconciled into one membership. A hub that "aligns meaning" is the same promise at property scale: one neutral account into which the traditions are absorbed.

The hub's neutrality is real precisely because it **refuses** the merge. It sits beside the traditions, not above them, and its only claim is: *this is the idea; here is how far each of you is from it, in your own words.*

---

No file change. Still holding on the note.
[Timestamp: 2026/12/07 21:30:01]

**user**: so im going to try some more expressive naming  

A NeutralLanguageScheme is a collection of NeutralLanguageConcepts that stand for one scheme property that two or more traditions name.  It carries a definition that must be intelligible without opening any tradition's term, and it serves as the common measure to which each tradition's discipline concept maps at a graded closeness. It measures the traditions' meanings; it never reconciles them.

is it fair to say that the function of the hub is to measure and document differences in how tradition disciplines hold/use shared properties.  doess it have/serve any other function?
[Timestamp: 2026/12/07 21:42:44]

**ai**: 

## The naming: right instinct, wrong axis

Two good moves and one collision.

**Good:** you dropped the wheel metaphor. `hov:hubs` naming both a scheme and a member was a real defect, and "hub" only worked because the metaphor happened to be in the text being modelled. And naming by the invariant — `Neutral…` — is exactly the house style: `PerspectivalHarmCategory` names its own constraint too. If the invariant breaks, the name becomes false, which is useful.

**Collision:** `Language`. The terminology scheme is already the words. Calling the other one "Neutral **Language**" puts two linguistic nouns on two different rows, and a reader has to work out which is which. `law:LegalTerminology` and `hov:NeutralLanguageConcept` sound like siblings; they are not.

**Second collision:** "**scheme** property". `skos:ConceptScheme` owns that word. The thing being stood for is a **schema property** — `ho:congruence`, layer 1.

### What I would use

| Option | Scheme | Member | Trade |
|---|---|---|---|
| **Recommended** | `NeutralAccountScheme` | `NeutralAccount` | "Account" says what it is: one description among several, not *the* definition. Keeps your "neutral" |
| Function-named | `CommonMeasureScheme` | `CommonMeasure` | Names the job rather than the virtue; loses the humility |
| Continuity | `hov:HubScheme` | hub concept | No IRI churn; keeps a dead metaphor alive |

A caveat the name invites, so state it: **neutral here means "belongs to none of the represented traditions", not "written from nowhere."** The account is authored — by a council run — and that authorship is provenance. If "neutral" is read as objectivity, the first critic wins.

## Also: your paragraph changes subject mid-way

> "A NeutralLanguageScheme **is a collection** of NeutralLanguageConcepts… **It carries a definition**…"

The scheme is a collection. The *concepts* carry definitions. Split them, or the sentence says a bag has a definition.

## The function sentence: two fixes

> "measure and document differences in how tradition disciplines hold/use shared properties"

- **"differences" under-describes.** A hub also records *identity* — `exactMatch` is a hub edge with zero distance. What it measures is **distance, including zero**. Say "how far, and in which direction", not "differences".
- **"hold/use" → "name".** Properties are not held. Holder is a perspective, and it holds categories. A discipline *names* a property. "Use" is the word that let "hub" drift last time.

Corrected:

> To measure and record how far each tradition's name for a schema property lies from a neutral account of it, and in which direction.

## Does it do anything else?

One justification, four deliverables, six refusals.

| | Function | Independent? |
|---|---|---|
| **Justification** | **Common measure** — the point from which every tradition's distance is taken, so grades are comparable and convergence is countable | this is the only one that forces the object to exist |
| Deliverable | **A plain name for the property** — `ho:congruence` can only be pointed at, never called anything, without it | real, but the definition alone could sit on the property as an annotation; what makes a *concept* necessary is the mapping target |
| Deliverable | **The anchor from vocabulary back to schema** — `documentsProperty ho:congruence` is the only edge from the words to the thing assessments fill | structural; without it the terminology schemes are thesauri about nothing |
| Deliverable | **The referent that makes a count possible** — "five disciplines agree" needs a node to count into | consequence of the first, but it is what turns an impression into a claim |
| Deliverable | **A home for the family-level scope note** — *"these five differ in these ways, and the differences are the finding"* | distinct from any per-tradition note, which is always one tradition speaking |

**What it refuses:** aligning or reconciling; ranking traditions; typing anything; holding members; carrying harms or bearers; deciding which tradition is right.

## The test this leaves you with

> If a hub could be replaced by a `skos:definition` on the property and nothing would be lost, it has not earned existing.

That is why the bag stays small: one member per **contested** property — two or more traditions naming it — never one per property.

---

So: `NeutralAccountScheme` / `NeutralAccount` if you want the naming to state the invariant; `HubScheme` if IRI stability matters more right now. Item 4 was already open on prefixes, and this decision sits inside it.

No file change.
[Timestamp: 2026/12/07 21:42:44]

**user**: wait.  a discipline doesn't just name a property (with an altLabel) it also defines a property - it is some measure of similarity in both the labeling and defining that is captured in the NeutralAccount correct?
[Timestamp: 2026/12/07 21:48:24]

**ai**: Yes on the substance — and the location of the comparison needs one correction.

## A discipline concept carries an account, not a name

What sits on `law:congruence`:

| Field | Content |
|---|---|
| `skos:prefLabel` | "congruence" |
| `skos:altLabel` | "the eighth desideratum" |
| `skos:definition` | "The requirement that officials actually apply the rules the same authority declared" |
| `skos:scopeNote` | "Rule systems and their officials. Excludes one agent's private maxim; excludes deliberate concealment" |
| `dcterms:source` | Fuller, *The Morality of Law* (1964) |

The grade attaches to that whole concept. It is not a judgement about the string.

## But the similarity is not captured *in* the NeutralAccount

It is captured in two places, both on the discipline side:

- the **grade** on the edge, and
- the **scope note**, which is the written reason for the grade.

The NeutralAccount is the **fixed end** of the comparison, not the record of it. It contributes one account and receives many edges. Nothing on it says "law is at distance `closeMatch`" — that would be a stored count, and stored counts go stale.

So the honest picture is **two definitions facing each other**:

```
hov:congruence                            law:congruence
  prefLabel  "congruence"       ≡           prefLabel  "congruence"
  definition "fit between…"     ≠           definition "officials apply…"
  scopeNote  "belongs to no                 scopeNote  "rule systems; excludes a
              tradition"                                 private maxim; excludes
                                                         deliberate concealment"
                                            source     Fuller 1964
                       ▲
                       └──── closeMatch, not exactMatch
```

Same label. Different accounts. Grade: close, not exact.

## That is the proof that labels carry no evidential weight

Both directions, from the same hub:

| Pair | Labels | Grade |
|---|---|---|
| `hov:congruence` ↔ `law:congruence` | **identical** — "congruence" | `closeMatch`, not `exactMatch` |
| `hov:congruence` ↔ `phil:rectificationOfNames` | **nothing in common** | `closeMatch` |

So label similarity is neither necessary nor sufficient. The label is a handle. The **definitions** are what is being compared, and the scope note is where the difference is written down.

## What each field does in the comparison

| Field | Role |
|---|---|
| `prefLabel` | handle — no evidential weight |
| `altLabel` | more handles — no evidential weight |
| `definition` | **one side of the comparison** |
| `scopeNote` | **the recorded reason for the grade** |
| `dcterms:source` | provenance — not compared; a grade does not measure a source's age or authority |
| the grade itself | the verdict |

## The consequence you should want flagged

This makes `skos:definition` **load-bearing**, and it moves HD30 from a quality gate to a logical one:

> If the definitions are unvetted, the grades are unvetted — because a grade is a judgement *about* definitions.

HD30 was already blocking categories. It also blocks every mapping edge in the layer. That is a stronger claim than the ledger currently states, and it is worth a line of its own when the status is written.

## One honest limit

A grade is **ordinal, not a metric**. There is no 0.73. Five grades, assigned by a reader, and their comparability depends entirely on the graders applying the same standard twice. A hub with five `closeMatch` edges means five judgements made the same way — which is exactly the thing HD30 is meant to test.

---

So: yes, defining is part of what is compared, and `closeMatch` is a claim about concepts, not words. The correction is only that the similarity is recorded on the edge and in the scope note, never on the neutral account.

No file change.
[Timestamp: 2026/12/07 21:48:24]

**user**: if we were not interested in the measuring and counting functions or the scope note, the only thing that remains load bearing is  anchoring the vocabulary back to the scheme.  are there alternative ways to do that with less complexity and overhead?
[Timestamp: 2026/12/07 21:55:46]

**ai**: Yes — and cheaper than you'd expect. But first, one challenge to the premise.

## Is the anchor actually load-bearing?

Two things could consume it:

1. **Validation** — "every discipline concept must point at a property that exists." Without the anchor, a typo in a term leaves nothing to check against.
2. **The explain-my-record query** — "this assessment used `ho:congruence`; what do the traditions call that?" Without the anchor, the words are unreachable from the assessment.

If neither runs — if the anchor exists so a reader can find their way around — then it is **documentation**, and documentation does not need a scheme. It needs a link.

## Three ways, ascending cost

**1. `rdfs:seeAlso` — one triple, no semantics**

```
law:congruence  rdfs:seeAlso  ho:congruence .
```

Nothing can be validated or inferenced from it. But a human, or a graph browser, can follow it. If the anchor is only for reading, this is the whole job.

**2. One custom property — one triple, one declaration (recommended if you want semantics)**

```
hov:namesProperty  a  owl:ObjectProperty ;
    rdfs:label    "names property" ;
    rdfs:comment  "Links a discipline concept to the schema property it names." .

law:congruence  hov:namesProperty  ho:congruence .
```

Constraint goes in **SHACL, not the OWL range** — which keeps the ontology free of property/individual punning:

```
hosh:TermNamesPropertyShape
    a sh:NodeShape ;
    sh:targetSubjectsOf hov:namesProperty ;
    sh:property [ sh:path hov:namesProperty ; sh:maxCount 1 ;
                  sh:class owl:ObjectProperty ] .
```

**3. Let the property *be* the concept** — `ho:congruence` typed as both `owl:ObjectProperty` and `skos:Concept`, so standard `closeMatch` works with no hub at all.

Rejected. That is exactly the defect already recorded: *"One local name, three elements… They are different things with the same label"* — [[HO-II.d.3 Hub and Spoke Pattern]], line 40. It is the cheapest in triples and the most expensive in confusion, and Protégé will show them as one thing no matter what the triples say.

## The actual cost, honestly

| Design | New schemes | New nodes | Triples |
|---|---|---|---|
| Hub scheme | 1 | ~11 hub concepts, ~6 fields each | ~130 |
| `namesProperty` | 0 | 0 | ~58 |
| `seeAlso` | 0 | 0 | ~55 |

So the graph savings are roughly half — not dramatic. **The real overhead is editorial.** The hub design requires ~11 neutral definitions to be authored and defended, one per contested property. Those are the expensive objects, not the triples. And with HD30 still open, they are 11 new unvetted definitions sitting on top of the ones already blocking you.

If nothing is measuring, those 11 accounts have no consumer. That is the strongest argument for dropping them.

## What you lose, stated precisely

- **The neutral name.** Without a hub, `ho:congruence` is called nothing, or called by whatever tradition's word a reader happens to see first.
- **The yardstick.** No common measure, so no grades — and therefore no `narrowMatch`/`broadMatch`, and no way to say Arendt's term is *narrower* rather than merely related.
- **The count stops meaning agreement.** This one is worth noticing: `COUNT` still works —

```
SELECT (COUNT(?t) AS ?n) { ?t hov:namesProperty ho:congruence }
```

— but it now counts **how many words**, not how much convergence. Five names, no idea whether they are five names for one thing or five things lumped under one property. The counting function survives the hub's removal; its meaning does not.

- **The scope note loses its job.** It existed chiefly to justify a grade ("deliberate concealment only, so `narrowMatch`"). Remove grades and a term needs a label, a source, and a `namesProperty` edge. The simplification cascades: the terminology scheme gets thinner too.

## The decision, restated

It is not "hub or no hub". It is:

> **Does anything need to ask how close two traditions' accounts are?**

- **No** → one custom property, one triple per term, one SHACL shape. The layer becomes a labelled index from words to properties, which is all an anchor requires.
- **Yes** → you need a common measure, and the hub is the minimal object that provides one. Not because the graph is expensive, but because comparing requires a neutral account to compare *against*, and a neutral account is an authored artefact.

The measuring function is the hub's only non-replaceable justification. Everything else it does is documentation that a single property can carry.

---

No file change. If you want, I can lay the two designs side by side with a worked record for `law:congruence` under each, so the difference is visible as data rather than as argument.
[Timestamp: 2026/12/07 21:55:46]

**user**: why do you say only 11 hub concepts wouldnt there be 1 concept per shared property
[Timestamp: 2026/12/07 22:04:04]

**ai**: You're right, and it's a clean error on my part: **11 is the discipline count, not the hub count.** I put a number from one slot into another.

## The three cardinalities are independent

| Quantity | Counts | Derived from |
|---|---|---|
| Catalogs | 7 | perspectives |
| Terminology schemes | ~11 | disciplines |
| **Hub concepts** | **H** | **properties named by two or more traditions** |
| Discipline concepts | T (terms) | (property, tradition) pairs where that tradition names it |

So H = |{ p : degree(p) ≥ 2 }|, bounded by the schema's property count, which is a different number entirely. `standardOfProof` is law's alone, so it never gets a hub; `congruence` has five, so it always does.

The fact that 11 is *numerically* close to a plausible H is what makes the mistake dangerous — it would have survived review. The derivation was wrong even though the magnitude wasn't absurd.

## Cost, as a formula rather than a figure

Let H = hubs, T = terms, and assume ~7 triples per hub:

| Design | Triples |
|---|---|
| Hub scheme | `7H + T` |
| `namesProperty` | `T + 3` |

The ratio is `(7H + T) / (T + 3)`, so it turns on **average degree, T/H**, not on H alone. At degree 5 the hub is nearly free; at degree 2 it costs around three and a half times the cheap design. My "roughly half" was also off, for the same reason.

Which yields an observation worth keeping: **the hub's cost is amortised by degree.** The properties that most clearly justify a hub — `congruence` with five, `omission` with five — are exactly the ones where the hub is cheapest per edge.

## The limiting case

If no property is named by two or more traditions, **H = 0 and there is no hub scheme at all.** The design collapses into the cheap one: `namesProperty`, one triple per term, done.

That is the honest status of the hub scheme. It is **conditional** — it exists iff H ≥ 1 — whereas the anchor exists unconditionally, because a terminology scheme with no anchor is a thesaurus about nothing. Your question last message was whether the anchor could be cheaper; the answer stands, and this is the reason: the anchor is the constant, the hub is the variable.

## What this does to your decision

The overhead you'd be avoiding is **H neutral definitions**, and H is shaped like the properties, not like the disciplines. So the saving depends on how many properties are genuinely contested — a count nobody has taken yet.

Which means the cheapest next move isn't choosing a design. It's counting: for each schema property, how many traditions name it. That single column decides H, T, the ratio, and whether a hub scheme is worth building at all.

No file change.
[Timestamp: 2026/12/07 22:04:04]

**user**: how would we discover how many properties are contested
[Timestamp: 2026/12/07 22:06:33]

**ai**: 

## First, define the quantity or the count is meaningless

You need **two** thresholds per property, not one:

> **H = |{ p : more than one tradition names p, and at least one of those namings differs }|**

- One naming → no hub (nothing to measure).
- Two or more namings, all identical → no hub (an `exactMatch` class already does the work).
- Two or more, at least one differing → hub.

Both thresholds matter, and the second one is invisible until definitions are vetted. So a count of *labels* is a **floor**, not the answer: `moralCircle` is named the same everywhere and contested everywhere, because traditions draw the boundary differently.

## The population is much larger than I've been implying

I have been saying "on the order of a dozen". Wrong. The property population is the tree in [[PerspectiveStructure (revised)]], groups 0–12 plus the two profiles — **roughly 85–95 leaves**, some multi-valued (line 51–164). That changes the exercise from a glance to a survey.

## Three passes, increasing cost

| Pass | Scope | Checks | Gives |
|---|---|---|---|
| **0 — desk** | existing drafts only | minutes | a lower bound |
| **1 — ★ tier** | ~23 starred entries × 7 reviews | ~160 row-checks, one sitting | the decision-relevant number |
| **2 — full** | all ~85 × 7 reviews | ~600 row-checks | exact H and T |

**Pass 0, already done for you.** The crosswalk has three worked hubs — `congruence` (5 spokes), `omission` (8 spokes), `developmentalAltitude` (4 spokes) — and line 23 names `accountability locus` as the third strongest convergence. So **H ≥ 4**, today, with no new work. That is the floor, and it is not zero, which is why the hub scheme can't be dismissed out of hand.

**Pass 1 is the one worth running.** The ★ tier is the population that matters: attributes outside it are thin bookkeeping that few traditions address at all, so they will almost never reach degree 2. Twenty-three properties across seven reviews is one sitting, and it gives H★.

**Pass 2 only if H★ lands near the threshold.**

## What the corpus gives you, and what it doesn't

The reviews are row-indexed by attribute — the crosswalk cites them that way: *"Legal review, `proceduralIntegrity` row"*, *"Ethics review, `normativeForm: deontic` row"*. So for each property you get seven rows, one per council. That yields a matrix:

| property | law | phil | eth | pol | sci | cog | phys | lit | soc | psy | int | degree |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| congruence | ● | ● | ● | ● | ● | | | | | | | 5 |
| standardOfProof | ● | | | | | | | | | | | 1 |
| moralCircle | | ● | ● | | | | | | | | ● | 3 |

Two hazards, both already documented:

- **Councils ≠ disciplines.** `pol:sprachregelung` came from the Logic council; `sci:` terms from Physics and Cognitive; `lit:` and `soc:` from Sci-Fi. So a row count measures **perspective coverage**, not discipline degree. You must extract the term from each row and assign its discipline prefix.
- **The 11-28 finding.** The matrix was found to match reviews to *definitions*, not to the reviews' own words. Some rows may yield no usable term, which means extraction fails and the property's degree is undercounted.

## The output, and the decision it feeds

Pass 1 produces one row per ★ property with a degree and the terms found. Then:

- **H★ ≤ ~12** → author neutral accounts; the hub design is viable, and the properties with the highest degree are also the cheapest per edge.
- **H★ ≥ ~20** → the editorial cost is 20+ neutral definitions to write and defend, and `namesProperty` is the answer.
- **In between** → decide per property: hub where degree is high, `namesProperty` where it is 2 and the difference is trivial.

The threshold is your editorial capacity, not a number I can pick.

---

I can run Pass 1 now: pull the ★ list from the structure tree, grep each name across the seven reviews, and hand you the matrix with the terms as they appear, plus the caveats marked per row. It is read-only and produces no file. Want me to?
<!-- copilot-message {"tools":["glob (search)","grep (search): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/PerspectiveStructure/PerspectiveStructure (revised).md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/PerspectiveStructure/PerspectiveStructure (revised).md"]} -->
[Timestamp: 2026/12/07 22:06:33]

**user**: yes
[Timestamp: 2026/12/07 22:09:34]

**ai**: Running it. First I need the row inventory per review — the reviews are organised by *proposed attribute*, not by the schema's property names, so a keyword search alone would be misleading.Done — read-only, nothing written. And the pass turned up something that changes the method.

## What the corpus actually is

The reviews are **not** tables of "discipline term for property X". Each is a list of attributes *that council proposed*, in its own vocabulary. The Legal review proposes `recognitionStatus`, `openTexture`, `proceduralIntegrity`; the Logic review proposes `falsifiers`, `immunizingMoves`, `calibration`. Almost none of those are the schema's property names.

So the mapping review-row → schema property is interpretive, one-to-many, and that mapping *is* the work. I built it by hand from the row inventories.

## H★ for the 23 starred properties

`●` = that review proposed a term for the property. Count is **reviews**, not disciplines.

| ★ Property | Cl | Cog | Eth | Leg | Log | Phy | SF | c |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| `foundationalCommitments` | ● | ● | | ● | ● | ● | | **5** |
| `method` | ● | ● | ● | | ● | ● | | **5** |
| `congruence` | ● | | | ● | ● | ● | | **4** |
| `effectOnHolder` | ● | | ● | | | ● | ● | **4** |
| `omission` | ● | ● | | | | ● | ● | **4** |
| `divergesFrom/convergesWith` | ● | ● | | | | ● | | 3 |
| `moralCircle` | | | ● | ● | | | ● | 3 |
| `whoseVoice` | | ● | ● | ● | | | | 3 |
| `unitOfMeasure` | | | ● | | | ● | | 2 |
| `consentToBeSeen` | | | ● | | | | ● | 2 |
| `costBearer` | | | ● | ● | | | | 2 |
| `accountabilityLocus` | | | | | ● | | ● | 2 |
| `canonicalSource` | | | | ● | | | | 1 |
| `name` | ● | | | | | | | 1 |
| `objectOfAttention` | ● | | | | | | | 1 |
| `normativeForm` | | | ● | | | | | 1 |
| `intentWeighting` | | ● | | | | | | 1 |
| `standingOfSubjects` | | | ● | | | | | 1 |
| `performativity` | | | | | ● | | | 1 |
| `interiority` | | | | | | | | **0** |
| `collectivity` | | | | | | | | **0** |
| `statedPurpose` | | | | | | | | **0** |
| `whoseInterests` | | | | | | | | **0** |

**H★ = 12 candidates; 8 with degree ≥ 3.** Against the threshold I set (≤12 viable, ≥20 not), this lands at the top of the viable band.

## Five things the numbers say

**1. The method reproduces the known result.** `congruence` and `omission` — the two properties the crosswalk already worked up — come out at 4 each, and their mapped rows are exactly the spokes the crosswalk records (`proceduralIntegrity`, `calibration`, `languageRules`, `cargoCult`; `blindSpot`, `suppressors`, `acceptedHarm`, `anomalies`). A sanity check that passed.

**2. Two properties are contested that nobody has noticed.** `foundationalCommitments` and `method` tie for the highest degree, and neither has a drafted hub. Their terms are genuinely different words for one idea:

- `foundationalCommitments`: assumption · priors · principles · invariants · frameDefaults
- `method`: elenchus · endoxa · reflective equilibrium · methodical doubt · instrumentResponse · active sampling

**3. Four ★ properties have zero coverage — and that is a corpus gap, not agreement.** `interiority` and `collectivity` are the Wilber quadrant axes; no council was ever asked about them. `whoseInterests` and `statedPurpose` appear only inside other rows. Zero here means *unreviewed*, not *uncontested*.

**4. Degree 2 is a filter, not a verdict.** `accountabilityLocus`'s second row is `accountabilityLaundering` — a mechanism acting *on* the locus, not a rival name for it. Same for `moralCircleOverTime`, a variant rather than a contest. Of the four degree-2 candidates, only `unitOfMeasure` (commensurability vs order-of-magnitude) and `costBearer` (cost bearer vs differential burden) look like real naming contests.

**5. `normativeForm` shows why discipline-count and value-count are different numbers.** Ethics proposed it, so degree 1 — but proposed five values for it (deontic, consequentialist, aretaic, relational, contractualist). That is a value-scheme question (item 3), not a hub.

## Caveats that must travel with the table

- **Reviews are not disciplines.** `pol:` terms came from the Logic council, `sci:` from Physics *and* Cognitive, `lit:`/`soc:` from Sci-Fi. Council coverage is a proxy, and in this corpus `pa:` (public administration) has no council at all — which is why `accountabilityLocus` looks weak here despite being one of the crosswalk's three strongest convergences.
- **Absence is not evidence.** A council that stayed silent may simply have had nothing to add, or been asked the wrong question.
- **Two slots are bundles.** `divergesFrom/convergesWith` is two relations; `method + instrumentResponse` is two things. Their degrees are inflated by packaging.

## What I'd do next

The count says the hub design is viable at ★ scale — 8 strong candidates, 12 plausible. But the table is **perspective coverage**, and the design needs **discipline degree**. Closing that gap means one term-level pass: for each of the 12, take the rows and write out the actual term each council supplied, then assign a discipline prefix.

That is roughly 46 rows to read, not 600. Want me to do that pass, or stop at this?
<!-- copilot-message {"tools":["Get-ChildItem \"01_Harm_Ontology_Engine\\v0.03.01\\03_Perspectives_and_Catalogs\\Council_Reviews\\*.md\" | ForEach-Object { \"{0}: {1} lines\" -f $_.Name, (Get-Content $_.FullName | Measure-Object -Line).Lines } (execute)","grep (search): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 LegalCouncil Review of - PerspectiveStructure 0.01.md","Get-ChildItem \"01_Harm_Ontology_Engine\\v0.03.01\\03_Perspectives_and_Catalogs\\Council_Reviews\\*.md\" | Sort-Object Name | ForEach-Object { $name = $_.Name -replace '^v-0\\.01 ', '' -replace 'Council Review of - PerspectiveStructure 0\\.01\\.md$', '' \"=== $name\" Get-Content $_.FullName -Encoding UTF8 | Where-Object { $_ -match '^\\|\\s*[^|\\-][^|]*\\|' } | ForEach-Object { $cells = $_ -split '\\|' if ($cells.Count -gt 2) { $cells[1].Trim() } } | Where-Object { $_ -ne 'Proposed attribute' -and $_ -ne 'Attribute' -and $_ -ne 'Field' -and $_ -ne '' } | Select-Object -Unique \"\" } (execute)"]} -->
[Timestamp: 2026/12/07 22:09:34]

**user**: yes
[Timestamp: 2026/12/07 22:23:29]

**ai**: I'll run the term-level pass now. Reading all seven reviews in full so the actual terms come from the rows, not from my earlier summary.Ran it — 49 rows read across the seven reviews' gap lists *and* their vocabulary tables, extracting the term each council actually supplied rather than the schema property it was filed under. Discipline is assigned from the term, not from the council that voiced it.

## Corrected discipline degree

| Property | Terms found — `discipline: term` | Degree | Δ vs Pass 1 |
|---|---|---|:-:|
| `congruence` | `phil:` rectification of names · `law:` procedural integrity · `pol:` language rules · `phys:` cargo cult · `eth:` operative maxim | **5** | +1 |
| `effectOnHolder` | `phil:` affective effect · `eth:` character formation · `phys:` observer cost · `lit:` cognitive alteration · `cog:` governing analogies | **5** | +1 |
| `method` | `phil:` Socratic refutation *and* reputable opinion · `log:` methodical doubt · `phys:` Fermi estimation · `cog:` active sampling | **4** | −1 |
| `omission` | `phil:` constitutive blind spot · `cog:` suppressors · `lit:` accepted harm · `phys:` anomaly / noise floor | **4** | 0 |
| `foundationalCommitments` | `phil:` first principles · `law:` principles · `log:` hard core | **3** | **−2** |
| `divergesFrom/convergesWith` | `phil:` defined-against · `cog:` degeneracy · `phys:` complementarity | **3** | 0 |
| `accountabilityLocus` | `pol:` rule of Nobody · `pa:` problem of many hands | **2** | 0 (different two) |
| `whoseVoice` | `eth:` whose voice · `law:` standing | **2** | −1 |
| `moralCircle` | `eth:` moral circle · `law:` legal personhood | **2** | −1 |
| `unitOfMeasure` | `eth:` commensurability · `phys:` order of magnitude | **2** | 0 |
| `consentToBeSeen` | `eth:` informed consent · `lit:` consent under asymmetry | **2** | 0 |
| `costBearer` | `eth:` cost bearer · `law:` differential burden | **2** | 0 |

## The four corrections

**`congruence` goes up, 4 → 5.** Pass 1 missed the Ethics row because it is filed under `purpose`, not `congruence` — Kant's operative maxim. And the Legal council states the convergence in its own words: *"three councils have now reached the same point"* (Confucius, Kant, Fuller). So the corpus confirms 3 independently; `pol:` and `phys:` are my term-level extraction on top. `sci: calibration` would make a sixth, but it is a *measure* of congruence, not a name for it — I left it out.

**`effectOnHolder` goes up, 4 → 5.** The Cognitive council addresses it in section 3 (analogies and stances shape what holders perceive) and I had not counted it. Five disciplines, five terms.

**`foundationalCommitments` falls, 5 → 3, and this is the most important row.** Two of the five rows are not namings:
- `cog: frameDefaults` is slot defaulting — a fill-in heuristic, not a commitment about what matters.
- `phys: invariants` is what *survives* between lenses, which is the opposite of one lens's bedrock.

**`whoseVoice` and `moralCircle` fall to 2** because their third row was a mechanism or a variant, exactly as flagged:
- `cog: precision weighting` is the Ethics review's own mechanism *for* whose voice — "a lens that assigns low precision to complaints simply doesn't hear them." Mechanism, not rival account.
- `lit:` on moral circle is *moral circle over time*, a variant, not a second name.

## Your two questions

**Does it confirm the eight strong candidates?** No. It confirms **six at degree ≥3**, and the two that fall are the two whose third row could not survive the term test. That is the filter doing its job: Pass 1 counted *councils that addressed the property*; this counts *traditions that name it*.

**Does `accountabilityLocus` recover?** Yes — and by the opposite route to everything else. Pass 1 gave it 2 (Logic, SciFi), but the SciFi row is explicitly "a specific, deliberate mechanism" for the same locus. At term level it is still 2, but the pair changes: Arendt is `pol:`, Thompson is `pa:`. **One council, two disciplines.** The council count undercounted it; term extraction recovers it. This is the cleanest proof in the corpus that council coverage and discipline degree are different measurements.

## What the numbers now say about cost

- **H = 12** (every candidate still has degree ≥ 2)
- **T ≈ 37** rival names, excluding the four mechanisms and variants
- **T/H ≈ 3.1**, so `(7H + T)/(T + 3) ≈ 3.0`

Three times the cheap design, for twelve neutral definitions to author. The editorial cost is unchanged in shape; what changed is that four of the twelve now look *unearned*.

## The finding that matters more than the count

**Degree ≠ coherence, and the two properties at degree 5 are opposite cases.**

- `congruence`'s five names are five attempts at **one idea**. That is a hub.
- `effectOnHolder`'s five names are **five different things**: an emotion, a trained disposition, an occupational injury, an alteration of memory, and a perceptual frame. That is a family, not a contested concept.

A hub measures distance to one account. It cannot host a family — if you wrote a neutral definition of `effectOnHolder` wide enough to cover all five, the grades would be meaningless; if narrow enough to grade, four traditions would be graded as "narrower" when they are simply talking about something else.

Same problem, smaller, at `foundationalCommitments`: first principles, weighted principles and a hard core are not three names for one thing. That property needs **splitting before it needs a hub**, and it is probably why it scored so high.

So H = 12 is a ceiling, not a target. The properties that survive a coherence check are the real H, and only `congruence` is currently certain.

## The rows that supplied nothing usable

Four of forty-nine, about 9% — far below the 11–28 rate feared:
- Ethics on `method` (no row)
- Cognitive on `foundationalCommitments` (`frameDefaults`)
- Physics on `foundationalCommitments` (`invariants`)
- Cognitive on `moralCircle` (adjacent)

No file change. Still holding the note.

Two ways forward, and they are different in kind:

1. **Coherence pass** on the top six — for each, decide whether its names denote one concept or several. That converts H from a ceiling into a number, and it is the only thing standing between you and a defensible hub budget.
2. **Stop counting** and take the result as the answer: twelve contested properties, six strong, one certain — enough to say the hub design is viable and the cost is about three-fold.
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 LegalCouncil Review of - PerspectiveStructure 0.01.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 ClassicalCouncil Review of - PerspectiveStructure 0.01.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 EthicsCouncil Review of - PerspectiveStructure 0.01.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 LogicCouncil Review of - PerspectiveStructure 0.01.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 PhysicsCouncil Review of - PerspectiveStructure 0.01.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 SciFiCouncil Review of - PerspectiveStructure 0.01.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Council_Reviews/v-0.01 CognitiveCouncil Review of - PerspectiveStructure 0.01.md"]} -->
[Timestamp: 2026/12/07 22:23:29]

**user**: i would think you could craft neutral names and definitions.yes?  of course they would still need to be vetted
[Timestamp: 2026/12/07 22:36:39]

**ai**: Yes. And the drafting is not a preliminary to the coherence check — **it is the coherence check.** A property that will not accept a neutral sentence is telling you it is not one concept. So let me just do it, and let the failures show.

## Six that accept an account

Each is a short name plus one sentence. The sentence must be intelligible without opening any tradition's term, or the account has borrowed a framing.

| Hub | `prefLabel` | `skos:definition` |
|---|---|---|
| `congruence` | congruence | The extent to which a lens's account of itself — what it claims to do — matches what it actually does when applied. |
| `costBearer` | cost bearer | Where the costs a lens imposes come to rest, and whether they fall on the same parties who benefit from it. |
| `consentToBeSeen` | consent to be seen | Whether those a lens observes or records have agreed to being seen, and whether that agreement was a real choice. |
| `accountabilityLocus` | accountability locus | Whether a lens's verdicts can be traced to a party who must answer for them, and where that tracing stops. |
| `whoseVoice` | whose voice | Whose account of their own situation a lens admits as evidence about them, and whose it discounts. |
| `moralCircle` | moral circle | Which kinds of being a lens treats as capable of being harmed at all. |

## Why these six and not the other six

The test is practical: **can a tradition's scope note be graded against the sentence?** Watch it work on `costBearer`.

- Mill's term answers *who pays* → `closeMatch`: the neutral account asks that, plus one more thing.
- Ginsburg's answers *whether payment tracks protected groups* → `narrowMatch`: a narrower question inside the same idea.
- Both can be graded. Neither is privileged. The definition is doing real work.

Now `effectOnHolder`. Every draft fails:
- *"The effect a lens has on those who hold or are subject to it"* — vacuous. Grades nothing, because everything is an effect.
- *"The dispositions a lens trains in its holders"* — arbitrary. It picks Aristotle and grades Epicurus, Curie and Chiang as narrower when they are talking about emotion, injury and memory.

There is no third option. That is what "family, not concept" means in practice, and it is why `effectOnHolder` at degree 5 is the *weakest* candidate, not the strongest.

The other five refusals:

| Property | Why no account |
|---|---|
| `effectOnHolder` | Five names, five different things (emotion · disposition · injury · memory · perception). Split first. |
| `foundationalCommitments` | First principles ≠ weighted principles ≠ hard core. Three concepts in one slot. |
| `omission` | Accepted harm is *seen and tolerated*; a blind spot is *unseen*. One is not a kind of the other. Partly a family. |
| `divergesFrom/convergesWith` | Two relations packaged as one. You cannot write one account for two things. |
| `method` | The four terms are *instances* of method (Socratic refutation, Fermi estimation, active sampling), not rival accounts of what method is. A hub would grade "is this a method" — true of all four, informative of none. |
| `unitOfMeasure` | Commensurability and order-of-magnitude are different questions. Weak pairing, not a contest. |

## The economic result, which is the real answer

You asked whether I could craft them. I can — and doing it **reduces H from 12 to 6**, not by changing any data but by exposing which properties aren't concepts.

So the earlier cost estimate was wrong in the right direction:

| | Before drafting | After |
|---|---|---|
| Hubs to author | 12 | **6** |
| Neutral definitions to defend | 12 | 6 |
| Bundles or families to split first | 0 | 4 |

Six accounts, six vetoes, four splits. That is a much better position than twelve of either, and it took one pass to find out — which is the argument for drafting early rather than after the survey is complete.

## On vetting — agreed, and it is heavier than it sounds

Drafting is cheap and reversible; defending is the cost, for one structural reason already established: **a grade is a judgement about a definition.** If the neutral account is unvetted, every edge into that hub is unvetted — so HD30 blocks the six grades, not just the notes.

Three things vetting has to check, in order:

1. **Sufficiency** — can a reader understand the sentence without opening any tradition's term? (If not, it has borrowed a framing.)
2. **Non-privilege** — does the sentence's vocabulary come from one tradition? "Congruence" as a `prefLabel` collides with law's own term; that ambiguity is a mild privilege and is why `altLabel` exists.
3. **Gradeability** — can each tradition's scope note be placed at a distance from it? A sentence that accepts no grade has failed as a hub, whatever its merits as prose.

And the standing caveat, because the name invites it: **neutral means "belongs to none of the represented traditions," not "written from nowhere."** These six were authored by me, in this session, from the corpus. That authorship is provenance, not objectivity.

No file change — still holding the note. If you want, I can file these six as a draft with the four split candidates listed beneath, or keep them in chat until the coherence pass is settled.
[Timestamp: 2026/12/07 22:36:39]

**user**: i am concerned in general by this result.  I think that the exercise was done on a vault collection of properties needed by a lens that would be much larger if a more comprehensive generating mechanism was employed rather than just gaps.  would you agree or pushback?  do you think there are enough properties in perspective to comprehensively discover and assess harm from that perspectives lens
[Timestamp: 2026/12/07 22:51:12]

**ai**: I agree with the diagnosis, with one correction of magnitude and one reframe of the question. The correction matters because it changes what you do next.

## The diagnosis is right, and the corpus diagnoses itself

The method was **gap accretion**: seven councils each read the current draft and proposed what *they* found missing. That is not a generating mechanism, it is a review process, and its shape is path-dependent by construction.

Three places where the corpus admits it:

- The Logic council opens its pruning argument with *"you now have more than seventy proposed attributes across four councils"* — the number is a running total of additions, nothing more.
- The Classical council names its own method **endoxa** — begin from what the reputable already believe, collect the puzzles, keep what survives — and then states the cost plainly: *"the method is conservative. 'Reputable' is decided by those already respected, so marginal, lay and affected-community perspectives may never qualify."*
- Descartes and Peirce argue for **fewer** attributes. That is a council reacting to accretion as a defect.

So the property population measures **the draft's gaps**, not the domain's requirements. Your concern is not a suspicion; it is a documented property of the method.

## The correction: magnitude is roughly right, distribution is wrong

I would push back on "much larger" — for the *lens* branch specifically, not for the ontology.

A lens must declare identity, aim, scope, relations, epistemics, normative core, consequence, provenance, trust, stance, and the subject's side. Ten facets at eight to twelve slots each lands at 80–120. **~90 is roughly the right size for a facet-complete lens spec.** The count is not obviously too small.

What is demonstrably wrong is the **distribution**:

| Symptom | What it shows |
|---|---|
| Four ★ properties at zero coverage (`interiority`, `collectivity`, `statedPurpose`, `whoseInterests`) | Nobody was asked. Zero here means *unvisited*, not *agreed*. |
| `pa:` arrived only because Thompson sat inside the Logic council | A discipline enters by accident of persona casting |
| `soc:` exists only as a by-product of the Sci-Fi council | Same |
| Sci-Fi's own finding: *"the structure is written entirely from the lens-holder's side"* | A structural omission, fixed by adding a group — not by adding count |

Law and epistemology got many slots because three councils were legal and logical. Power, infrastructure, ecology and collective harm got few. That is the artefact you are pointing at, and it is real — but it is a **skew**, not a shortfall.

There is a second defect underneath it: the tree conflates two different kinds of property. `lineage` is descriptive — a fact about the lens. `foundationalCommitments` is a **requirement** — something a lens must specify to be auditable. Mixing "what a lens is like" with "what a lens must declare" is why the set is lumpy, and why the coherence pass failed on exactly the requirement-shaped entries.

## Your second question: no — and the reason is not fixable by more properties

**Are there enough properties to comprehensively discover and assess harm through a lens?** No, for three reasons, only one of which is about count.

1. **The set describes the instrument, not the object.** A complete specification of a telescope does not contain the stars. Perspective properties are the instrument spec; the harm lives in the other layer — Factor, CausalRole, CausalAssembly, Effect, Patient. A perfectly complete lens facet still finds nothing if the object model is thin, and the object model is thinner than the lens facet.
2. **Discovery is exploratory; the set is exploit-shaped.** Gopnik's distinction lands here: a fixed attribute list is settled categories applied efficiently. New harms arrive through anomalies, exploration and affected communities. You cannot enumerate discovery.
3. **Completeness is forbidden by the ontology's own premise.** HO-004: scope is never complete. So "are there enough" has a designed answer — no — and asking it as a yes/no question is already off the model.

Which forces the reframe, and I think this is the useful part:

> The adequacy criterion is not *"enough properties to find all harm."* It is *"enough properties to make what this lens cannot find legible."*

That is the book's actual thesis, not a concession. A lens spec's job is to expose **systematic omission** — and that requires the set to be *declareable*, not exhaustive.

## The sharper version of your worry

The ontology's own premise is that harm is assessed from a perspective. Hofstadter's `selfInstance` says the structure is itself a lens. If so:

> You cannot ask a lens whether it is comprehensive. You can only ask what it omits.

And the corpus has already answered that question about itself: the four zero-coverage quadrants, the holder-side bias, the missing public-administration and sociological voice, the absence of collective and structural harm that the Classical council flagged in `objectOfAttention` ("a lens whose material is individual acts cannot register structural harm") and never resolved.

That is a **better** result than a completeness claim. The structure's omissions are now nameable, which is exactly what it claims to do for other lenses.

## What a generating mechanism would look like — two small ones

Not a redesign; a checklist you can run in one sitting.

**A. Facet grid.** Ten facets × three questions each: *what must be specified / what can be observed / what can be contested.* Empty cells are missing properties. Bounded, generative, and it produces requirements rather than observations.

**B. Failure-mode × discipline matrix.** Rows are the ~ten failure modes the councils already named — misnaming, immunizing, omission, category imposition, accountability laundering, compression loss, normalisation of deviance, standing exclusion. Columns are **disciplines, not personas**. Empty cells are under-generated properties.

I would run B, because both axes already exist in the vault, and because it answers your question directly: the `pa:`, `soc:` and ecology columns will come up nearly empty, and you will see the skew as a picture rather than an argument.

## Consequence for the hub work — and it reverses one recommendation

`H = 6` is a count over an artefact. It is still useful — it says which properties *these* traditions contest — but it is a **lower bound on a population that is under-generated**, and that caveat has to travel with the number.

More importantly, it changes the build order, and I should say so plainly because I argued the other way earlier:

| | Robust to a changing property population? |
|---|---|
| `hov:namesProperty` anchor | **Yes** — one triple per term, survives additions |
| Six neutral hub definitions | **No** — authored against a set that will likely grow and re-shape |

Six definitions written now may be fourteen in a year, and each one is a load-bearing object that grades depend on. The cheap anchor is the only part of the layer that is **stable under revision**. That is a stronger argument for building the anchor first than anything I gave you before, and it comes from your concern, not from the cost arithmetic.

So: build the anchor, hold the hubs, and treat `H = 6` as a floor rather than a budget.

No file change. Two ways to go: run the failure-mode × discipline grid (read-only, one sitting, produces the hole-map), or accept the artefact caveat and move to the anchor. I would run the grid first — it is the thing that would tell you whether the property set needs to grow before any definition is worth authoring.
[Timestamp: 2026/12/07 22:51:12]

**user**: ending chat.  write session note.  update handoff - hub and spoke ,,,
[Timestamp: 2026/12/07 23:02:24]

**ai**: Done (no ledger rows added, no ontology/design-note edits).

- Wrote session note: [[00_Admin_and_Decisions/Admin/Sessions/2026-12-07 Hub and Spoke Vocabulary Layer Session]] (status `archived`, harvested through `2026/12/07 23:02`, source = this chat).
- Updated handoff: [[01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Handoff - Hub and Spoke Tradition Vocabulary]] (now points to that session as `latest_session`; stale “No decision was logged on 2026-12-07” status replaced).

Caveat surfaced while closing: the chat adopted A, but **no 2026-12-07 row is present in `Decisions_Log.md` on disk**. I did not add it (you only asked for the session note + handoff). The handoff and session note flag it for verify/restore as the next admin step.
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Handoff - Hub and Spoke Tradition Vocabulary.md","read (read): 00_Admin_and_Decisions/Admin/Sessions/2026-12-07 Hub and Spoke Catalogs and Council Ownership Session.md","grep (search): 00_Admin_and_Decisions/Decisions_Log.md","read (read): 00_Admin_and_Decisions/Decisions_Log.md","grep (search)","glob (search)","git status --porcelain; git log --oneline -3 (execute)","read (read): copilot/copilot-conversations/agent__read_handoff_and_continue@20261207_151904.md","grep (search): copilot/copilot-conversations/agent__read_handoff_and_continue@20261207_151904.md","read (read): 00_Admin_and_Decisions/Templates/Session.md","read (read): 00_Admin_and_Decisions/Templates/Handoff.md","Get-ChildItem \"00_Admin_and_Decisions\\Admin\\Sessions\" -Filter *.md | ForEach-Object { $h = Get-Content $_.FullName -TotalCount 12 | Select-String '^status:'; \"{0} :: {1}\" -f $_.Name, ($h -join ';') } (execute)","write (edit): 00_Admin_and_Decisions/Admin/Sessions/2026-12-07 Hub and Spoke Vocabulary Layer Session.md","edit (edit): 00_Admin_and_Decisions/Admin/Sessions/2026-12-07 Hub and Spoke Vocabulary Layer Session.md","write (edit): 01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Handoff - Hub and Spoke Tradition Vocabulary.md"]} -->
[Timestamp: 2026/12/07 23:02:24]