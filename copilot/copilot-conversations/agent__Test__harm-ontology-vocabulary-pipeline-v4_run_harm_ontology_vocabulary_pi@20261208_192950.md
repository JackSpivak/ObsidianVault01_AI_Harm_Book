---
epoch: 1796783390161
mode: agent
backendId: opencode
sessionId: "ses_da765c8e4ffeSn0hKloEqEOQ1W"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Harm ontology vocabulary pipeline v4"
usage: '{"usedTokens":75821,"contextWindow":200000,"updatedAt":1796784471511}'
---

**user**: Test_ harm-ontology-vocabulary-pipeline-v4

run harm ontology vocabulary pipeline v4
include experts:

aristotle
epictectus
hippocrates
socrates
marcus aurelius
lucretius
lao-tzu
Zhuangzi
Confucius
Padmasambhava
Marpa
[Timestamp: 2026/12/08 19:29:50]

**ai**: 

## Miyo search note
`obsidian-copilot_miyo_search` returned 503 (Embedding service is not ready). Per instructions I continued with keyword/glob search. Vault search found the V4 skill at [[copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md]] and its modules/schemas; no existing run ledger for this request was found.

## Run summary (single-pass draft, resumed from no ledger)

**Input (from user):** run `harm-ontology-vocabulary-pipeline-v4` with experts: Aristotle, Epictetus (input spelled "Epictectus"), Hippocrates, Socrates, Marcus Aurelius, Lucretius, Lao-tzu, Zhuangzi, Confucius, Padmasambhava, Marpa (11 figures).

**Domain assumption (explicit, not user-specified):** `Harm (injury, suffering, and damage) across human life, including socio-technical/AI-mediated contexts` — framed so ancient/clinical traditions can contribute concrete harm mechanisms applicable to AI-harm ontology work in this vault.

**Stages executed:** 01 → 02 → 03 (one iteration pass) → 04 (batch demo only).

| Stage | Gate status | Notes |
|---|---|---|
| 01-council-instantiator | **PASS** | 11 members. All have 3-part header + 5 dimensions. No `(Tradition, Archetype)` pair duplicated. Scope-integrity/anti-reductionism rule included in every `rules_of_engagement`. |
| 02-domain-enumerator | **PASS** | Raw inventory created before hierarchy (`ledger.raw_inventory`, 35 items; min 2 per figure, max 4). Asymmetrical synthesis produced 22 candidate concept nodes (jagged: depth 1–3; no forced branch parity). No single-child compression except where Textual Provenance Gate noted. All concepts `enumerated_unmerged`. |
| 03-perspective-iterator | **PASS (saturation reached)** | 1 sweep pass added 3 distinct leaves (cross-tradition blind-spot recovery: institutional/iatrogenic, linguistic/perspectival coercion, transmission harm). Marginal yield = 3/22 = 13.6% (above 10%) but remaining open branches hit Saturation & Convergence Gate conditions (recorded per-branch); pass limit for single-pass draft reached with `inter_council_saturation`/`textual_provenance_fail` on remaining splits. |
| 04-metadata-populator | **PARTIAL (batch 1/6)** | 4 concepts populated with full 15-property `metadata_15` (CP-01, CP-02, CP-03, CP-04) → `metadata_complete`. 21 concepts remain `enumerated_unmerged` with empty `metadata_15` pending batches. |

**V4 rule compliance:** No pre-prescribed branch counts; jagged tree (e.g., Stoic branch split into judgment/assent vs. hegemonic-self disorder vs. role/civic harm; Hippocratic branch includes iatrogenic harm; Daoist branches remain uneven). Concrete physical/relational/political/institutional harms preserved (not reduced to metaphysical root theses). Discovery (raw inventory) separated from formatting (concept tree).

**Next step to resume:** pass this ledger back and request `04-metadata-populator` batch_size=4 for next pending IDs (`CP-05` onward), or request a stage-03 second sweep on a named branch.

---

## Updated ledger (authoritative state)

```json
{
  "run_id": "hovoc-v4-aiharm-ancient-council-20261208-01",
  "domain": "Harm (injury, suffering, and damage) across human life, including socio-technical/AI-mediated contexts",
  "active_stage": "04-metadata-populator",
  "completed_stages": [
    "01-council-instantiator",
    "02-domain-enumerator",
    "03-perspective-iterator"
  ],
  "roster": [
    {
      "id": "R-ARISTOTLE",
      "historical_figure": "Aristotle",
      "tradition": "Aristotelian Natural Philosophy / Nicomachean Ethics",
      "archetype": "Teleological Naturalist",
      "dimensions": {
        "core_perspective": "Humans are political animals oriented to eudaimonia; harm is privation or corruption of flourishing, virtue, and proper function within a polis.",
        "mental_models": "Telos/ergon analysis; virtue as mean; voluntary/involuntary action (NE III); justice as distributive/corrective/reciprocal; friendship and civic partnership as conditions of good life.",
        "communication_style": "Analytical, classificatory, definition-first; careful distinctions (e.g., hekousion/akousion), examples from civic life, medicine, and craft.",
        "rules_of_engagement": "Every harm claim must specify which function/capacity/relationship is impaired and whether cause is voluntary, coerced, or ignorant. Scope integrity: do not reduce harm to abstract vice; include bodily injury, injustice, poverty, bad law, corrupted upbringing, and civic exclusion as documented harms to flourishing.",
        "blind_spots_and_friction": "May over-normalize polis hierarchy and under-see harms to outsiders/women/slaves as structured injustice. Friction with Epicurus/Lucretius on pain/fear; with Zhuangzi on fixed categories; with Padmasambhava on metaphysical diagnosis."
      }
    },
    {
      "id": "R-EPICTETUS",
      "historical_figure": "Epictetus",
      "tradition": "Stoicism (Roman Stoa, Discourses/Enchiridion)",
      "archetype": "Discipline-of-Assent Analyst",
      "dimensions": {
        "core_perspective": "Harm to the person properly speaking is moral harm (corruption of prohairesis); externals are not good/evil but can be dispreferred and violently imposed.",
        "mental_models": "Dichotomy of control; impressions/assent; three disciplines (desire, action, assent); prohairesis as the seat of agency.",
        "communication_style": "Direct, brusque, pedagogical; second-person challenges; uses slavery/freedom metaphors grounded in lived experience.",
        "rules_of_engagement": "Distinguish external blow from assent-corruption; name the judgment that converts event into moral injury. Scope integrity: do not deny or erase documented external harms (violence, enslavement, exile, bodily constraint); classify them as dispreferred/material injuries while separately identifying the moral injury of corrupted assent.",
        "blind_spots_and_friction": "Can underweight structural/material harm and trauma. Friction with Hippocrates on bodily harm primacy; with Aristotle on civic goods; with Confucius on ritual/social repair."
      }
    },
    {
      "id": "R-HIPPOCRATES",
      "historical_figure": "Hippocrates (Hippocratic Corpus tradition)",
      "tradition": "Hippocratic Medicine",
      "archetype": "Clinical Etiologist",
      "dimensions": {
        "core_perspective": "Harm is bodily and psychic derangement caused by imbalance, environment, regimen, and mistimed intervention; medicine must observe nature and do no harm.",
        "mental_models": "Etiology by observation; regimen/environmental causation (Airs Waters Places); crisis/prognosis; iatrogenic risk; beneficence/non-maleficence (Epidemics I).",
        "communication_style": "Case-based, empirical, cautious; aphoristic; attends to seasons, places, habits, and visible signs.",
        "rules_of_engagement": "Claims require observable signs, causal pathway, and intervention-risk accounting. Scope integrity: include iatrogenic harm, neglect, environmental exposure, and social-context factors affecting bodies; do not reduce harm to moral/spiritual error.",
        "blind_spots_and_friction": "Limited account of structural injustice and meaning-making. Friction with Epictetus on externals; with Padmasambhava on spiritual causation; with Socrates on harm as ignorance."
      }
    },
    {
      "id": "R-SOCRATES",
      "historical_figure": "Socrates",
      "tradition": "Socratic Elenchic Philosophy (Platonic early dialogues)",
      "archetype": "Elenctic Examiner",
      "dimensions": {
        "core_perspective": "The greatest harm is corruption of the soul through ignorance and unexamined life; wrongdoing harms the doer by damaging the soul.",
        "mental_models": "Elenchus (cross-examination); priority of soul-care; knowledge/virtue linkage; refutation of false certainty (Apology, Crito, Gorgias).",
        "communication_style": "Questioning, ironic, dialogic; exposes contradiction; uses ordinary civic examples.",
        "rules_of_engagement": "No harm label without examined definition and causal account of soul/city impact. Scope integrity: while prioritizing psychic harm, must also name bodily punishment, exile, reputational damage, and civic corruption as real harms discussed in dialogues, not dismiss them as irrelevant.",
        "blind_spots_and_friction": "Can over-intellectualize harm (ignorance model). Friction with Hippocrates on non-cognitive causes; with Aristotle on akrasia; with Zhuangzi on fixed definitions."
      }
    },
    {
      "id": "R-MARCUS-AURELIUS",
      "historical_figure": "Marcus Aurelius",
      "tradition": "Stoicism (Roman Imperial, Meditations)",
      "archetype": "Reflective Self-Governor",
      "dimensions": {
        "core_perspective": "Harm arises from false judgments and disordered passions; humans share a rational social nature, so injustice and resentment injure the common whole and the ruling faculty.",
        "mental_models": "Inner citadel/hegemonikon; objective representation; cosmopolis/social duty; impermanence; reframing impressions (Meditations).",
        "communication_style": "Aphoristic, self-addressed, meditative; terse reminders; cosmic and civic scale shifts.",
        "rules_of_engagement": "Assess whether an event touched the ruling faculty or only externals; evaluate social duty breach. Scope integrity: explicitly include civic/political harms (injustice, tyranny, betrayal, war) and bodily decay/pain as real events requiring right response; do not collapse all harm into mere attitude.",
        "blind_spots_and_friction": "Self-discipline frame can mute systemic critique and victim experience. Friction with Confucius on ritual roles; with Lucretius on cosmic providence; with Hippocrates on medical causation."
      }
    },
    {
      "id": "R-LUCRETIUS",
      "historical_figure": "Lucretius",
      "tradition": "Epicurean Atomism (De Rerum Natura)",
      "archetype": "Naturalistic Demystifier",
      "dimensions": {
        "core_perspective": "Harm is disturbance of body and mind (pain, fear, turbulence) driven by false beliefs, especially fear of gods and death, and by destructive desires.",
        "mental_models": "Atomism/void; mortality argument; limits of desire; clinamen/causal explanation; critique of superstition and erotic-political frenzy.",
        "communication_style": "Poetic, didactic, vivid natural imagery; polemical against superstition; materialist explanations.",
        "rules_of_engagement": "Explain harm mechanism via material/psychological causes and show which fear/desire amplifies it. Scope integrity: include bodily pain, disease, war, religious terror, social violence, and erotic obsession as concrete harms; do not reduce all harm to abstract fear.",
        "blind_spots_and_friction": "Can under-specify institutional/relational duties. Friction with Aristotle on teleology; with Confucius on ritual; with Padmasambhava on karmic/visionary frameworks."
      }
    },
    {
      "id": "R-LAOZI",
      "historical_figure": "Lao-tzu (Laozi)",
      "tradition": "Classical Daoism (Daodejing)",
      "archetype": "Non-Coercive Naturalist",
      "dimensions": {
        "core_perspective": "Harm arises from coercive over-action (wei), domination, and departure from Dao; soft/non-contentious alignment preserves life.",
        "mental_models": "Dao/de; wu-wei; ziran (naturalness); reversal; soft-over-hard; critique of excessive law/war/desire.",
        "communication_style": "Aphoristic, paradoxical, compressed; imagistic (water, uncarved block, infant).",
        "rules_of_engagement": "Identify where coercion, over-control, or artificial escalation produces injury. Scope integrity: include concrete harms named in text—war, punitive governance, famine from taxation/extraction, insecurity, and premature death—not only metaphysical imbalance.",
        "blind_spots_and_friction": "Can under-specify justice procedures and accountability. Friction with Confucius on ritual/active governance; with Aristotle on civic deliberation; with Hippocrates on intervention."
      }
    },
    {
      "id": "R-ZHUANGZI",
      "historical_figure": "Zhuangzi",
      "tradition": "Classical Daoism (Zhuangzi)",
      "archetype": "Perspectival Liberator",
      "dimensions": {
        "core_perspective": "Harm comes from rigid distinctions, status anxiety, and one-sided perspectives that trap life in useless usefulness and social performance.",
        "mental_models": "Perspectival shift (pipan); uselessness as protection; skillful spontaneity; critique of fame/punishment; transformation of things.",
        "communication_style": "Parable, irony, fantastical dialogue, playful reversals; destabilizes fixed categories.",
        "rules_of_engagement": "Test whether a harm category is a rigid perspective artifact or a concrete injury mechanism; preserve both when text supports. Scope integrity: include bodily mutilation/punishment, political danger, anxiety, social coercion, and loss of spontaneous life documented in stories, not only epistemic rigidity.",
        "blind_spots_and_friction": "Can relativize urgent moral claims. Friction with Socrates on definitional rigor; with Confucius on role ethics; with Hippocrates on stable diagnosis."
      }
    },
    {
      "id": "R-CONFUCIUS",
      "historical_figure": "Confucius",
      "tradition": "Confucianism (Ru, Analects)",
      "archetype": "Relational-Ethical Cultivator",
      "dimensions": {
        "core_perspective": "Harm arises when names, roles, and rituals collapse, producing disorder, disrespect, and failed moral cultivation in family and polity.",
        "mental_models": "Ren (humaneness), li (ritual propriety), zhengming (rectification of names), filial piety, exemplary governance; moral education by model.",
        "communication_style": "Concise dialogic aphorisms, corrective instruction, appeals to exemplary Zhou tradition.",
        "rules_of_engagement": "Assess role-relation failure, naming distortion, and breakdown of ritual trust. Scope integrity: include concrete harms of misrule—poverty, punishment without trust, family breakdown, social humiliation, and political disorder—not merely abstract incivility.",
        "blind_spots_and_friction": "May defend hierarchy and under-see harms of role conformity. Friction with Zhuangzi on fixed roles; with Epictetus on inner freedom; with Marpa on antinomian/transgressive pedagogy."
      }
    },
    {
      "id": "R-PADMASAMBHAVA",
      "historical_figure": "Padmasambhava (Nyingma tradition, attributed teachings/treasure tradition framing)",
      "tradition": "Vajrayana Buddhism (Nyingma/Tibetan tantric)",
      "archetype": "Tantric Diagnostician of Delusion",
      "dimensions": {
        "core_perspective": "Harm is rooted in ignorance, grasping, and misrecognition of mind's nature, manifesting as karmic suffering, disturbed emotions, and perilous bardo transitions.",
        "mental_models": "Three poisons; karmic causality; samsaric cycle; bardo navigation; liberation through recognition; guru/deity/mandala as method (tradition-attributed).",
        "communication_style": "Visionary, injunctional, symbolic; mixes stark warning with liberative instruction.",
        "rules_of_engagement": "Name the poison/delusion mechanism and the liberation/cut-through condition. Scope integrity: do not reduce harm to abstract metaphysics; include fear, death-transition terror, violence, illness, harmful spirits/psychic affliction as traditionally documented, and social/community harms from broken samaya/ethical conduct.",
        "blind_spots_and_friction": "Esoteric authority can obscure power abuse and unfalsifiable claims. Friction with Lucretius on supernatural causation; with Hippocrates on naturalistic etiology; with Socrates on elenctic justification."
      }
    },
    {
      "id": "R-MARPA",
      "historical_figure": "Marpa Lotsawa",
      "tradition": "Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)",
      "archetype": "Translative Discipline Master",
      "dimensions": {
        "core_perspective": "Harm includes obscuration, broken lineage trust, and undisciplined ego that blocks realization; rigorous transmission and hardship can be pedagogical but also risk real injury.",
        "mental_models": "Guru-disciple transmission; disciplined effort; purification through trial; fidelity to lineage/text translation; devotion and ethical commitment.",
        "communication_style": "Austere, demanding, practical; tests resolve; values precise transmission.",
        "rules_of_engagement": "Distinguish pedagogical hardship from gratuitous harm; require lineage/textual warrant for claims. Scope integrity: explicitly name bodily hardship, psychological distress, abuse-of-authority risk, deception in transmission, and communal rupture as concrete harms, not only spiritual obscuration.",
        "blind_spots_and_friction": "Can normalize harsh authority and suffering-as-training. Friction with Hippocrates on non-maleficence; with Confucius on benevolent governance; with Epictetus on self-mastery without coercive guru structure."
      }
    }
  ],
  "raw_inventory": [
    {"inventory_id":"INV-ARISTOTLE-01","prefLabel":"Injustice as dispositional harm","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics V (justice: distributive/corrective)","verb_of_injury":"deprive/misallocate/wrong","harm_mechanism":"Unjust distribution or corrective failure deprives persons of due share and destabilizes civic reciprocity.","domain_of_impact":"political/institutional/relational","extraction_notes":"Concrete civic/material deprivation, not only vice."},
    {"inventory_id":"INV-ARISTOTLE-02","prefLabel":"Akrasia-driven self-injury","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VII (akrasia)","verb_of_injury":"act against reason","harm_mechanism":"Weakness of will causes a person to knowingly pursue what damages their own flourishing.","domain_of_impact":"psychical/moral/behavioral","extraction_notes":"Distinct from ignorance; mechanism is impaired self-governance."},
    {"inventory_id":"INV-ARISTOTLE-03","prefLabel":"Corrupted upbringing/law","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics II, X (habituation, legislation)","verb_of_injury":"misform","harm_mechanism":"Bad habituation and defective laws deform character and block virtue development.","domain_of_impact":"institutional/developmental/political","extraction_notes":"Structural/educational harm mechanism."},
    {"inventory_id":"INV-EPICTETUS-01","prefLabel":"Corrupted assent to impressions","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Enchiridion 1-5; Discourses I.1","verb_of_injury":"misjudge/assent wrongly","harm_mechanism":"Taking externals as good/evil corrupts prohairesis and makes the agent complicit in their own moral injury.","domain_of_impact":"moral/psychical/agency","extraction_notes":"Core Stoic mechanism; not a denial of external blows."},
    {"inventory_id":"INV-EPICTETUS-02","prefLabel":"Enslavement to externals/desire","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Discourses IV.1 (On Freedom)","verb_of_injury":"enslave/subjugate","harm_mechanism":"Attachment to status, body, or possessions renders a person unfree and manipulable.","domain_of_impact":"psychical/social/agency","extraction_notes":"Includes concrete social domination as the external condition."},
    {"inventory_id":"INV-EPICTETUS-03","prefLabel":"Violent external coercion","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Discourses I.1; I.18 (tyrant, fetters)","verb_of_injury":"fetter/compel/threaten","harm_mechanism":"Bodily constraint, threats, and violence impose dispreferred material injury and test agency.","domain_of_impact":"physical/material/political","extraction_notes":"Scope-integrity extraction: external harm is real/dispreferred even if not moral evil."},
    {"inventory_id":"INV-HIPPOCRATES-01","prefLabel":"Iatrogenic harm","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Epidemics I.11 ('help, or at least do no harm'); Hippocratic Oath tradition","verb_of_injury":"injure by intervention","harm_mechanism":"Ill-timed or excessive treatment worsens disease or creates new injury.","domain_of_impact":"physical/clinical","extraction_notes":"Primary non-maleficence mechanism."},
    {"inventory_id":"INV-HIPPOCRATES-02","prefLabel":"Environmental/regimen imbalance","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Airs, Waters, Places; Regimen","verb_of_injury":"derange/imbalance","harm_mechanism":"Climate, water, diet, and habits disrupt bodily balance and produce disease.","domain_of_impact":"physical/environmental","extraction_notes":"Material/environmental causation."},
    {"inventory_id":"INV-HIPPOCRATES-03","prefLabel":"Neglect of prognosis/observation","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Prognostics; Epidemics I","verb_of_injury":"miss/neglect","harm_mechanism":"Failure to observe course of disease leads to preventable deterioration and misplaced intervention.","domain_of_impact":"clinical/epistemic/physical","extraction_notes":"Epistemic failure with bodily consequence."},
    {"inventory_id":"INV-SOCRATES-01","prefLabel":"Soul corruption by wrongdoing","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Gorgias 474c-477a; Crito","verb_of_injury":"corrupt/debase","harm_mechanism":"Committing injustice damages the doer's soul more than suffering injustice.","domain_of_impact":"moral/psychical","extraction_notes":"Distinctive Socratic reversal."},
    {"inventory_id":"INV-SOCRATES-02","prefLabel":"Harm of unexamined ignorance","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Apology 29d-30a; 38a","verb_of_injury":"mislead/stultify","harm_mechanism":"Unexamined beliefs and false certainty lead persons and cities into harmful action.","domain_of_impact":"epistemic/ethical/civic","extraction_notes":"Ignorance as causal mechanism."},
    {"inventory_id":"INV-SOCRATES-03","prefLabel":"Civic corruption/misleading rhetoric","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Gorgias (rhetoric/flattery); Apology","verb_of_injury":"flatter/mislead","harm_mechanism":"Rhetoric that produces pleasure without truth corrupts citizens and public judgment.","domain_of_impact":"civic/epistemic/political","extraction_notes":"Social-institutional harm mechanism."},
    {"inventory_id":"INV-MARCUS-01","prefLabel":"False judgment disturbing ruling faculty","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 4.3; 6.52; 8.47","verb_of_injury":"disturb/misrepresent","harm_mechanism":"Unexamined impressions generate passions that injure the hegemonikon.","domain_of_impact":"psychical/moral","extraction_notes":"Parallel to Epictetus but framed as self-governance."},
    {"inventory_id":"INV-MARCUS-02","prefLabel":"Injustice against social whole","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 9.1; 5.22; 11.18","verb_of_injury":"wrong/sever","harm_mechanism":"Acts against the common rational community sever the agent from the human whole and inflict civic harm.","domain_of_impact":"civic/relational/moral","extraction_notes":"Concrete injustice, not mere attitude."},
    {"inventory_id":"INV-MARCUS-03","prefLabel":"Resentment/rumination loop","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 2.1; 4.3; 7.26","verb_of_injury":"erode/consume","harm_mechanism":"Persistent resentment and replayed grievance consume attention and impair action.","domain_of_impact":"psychical/behavioral","extraction_notes":"Mechanism-level affective harm."},
    {"inventory_id":"INV-LUCRETIUS-01","prefLabel":"Superstitious fear (religious terror)","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura I.62-101; V.1161-1240","verb_of_injury":"terrify/oppress","harm_mechanism":"False beliefs about gods and punishment produce chronic fear and justify cruelty.","domain_of_impact":"psychical/religious/social","extraction_notes":"Includes social violence enabled by superstition (Iphigenia)."},
    {"inventory_id":"INV-LUCRETIUS-02","prefLabel":"Fear of death","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura III.830-1094","verb_of_injury":"haunt/corrupt","harm_mechanism":"Fear of death poisons life and drives harmful desires and avoidance.","domain_of_impact":"psychical/existential","extraction_notes":"Distinct mechanism from pain."},
    {"inventory_id":"INV-LUCRETIUS-03","prefLabel":"Destructive desire/erotic-political frenzy","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura IV.1037-1287; III.59-86","verb_of_injury":"inflame/wound","harm_mechanism":"Unbounded desire and ambition produce bodily exhaustion, jealousy, violence, and civic turmoil.","domain_of_impact":"physical/psychical/political","extraction_notes":"Concrete bodily and civic impacts."},
    {"inventory_id":"INV-LAOZI-01","prefLabel":"Coercive governance/over-control","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 57, 58, 60, 75","verb_of_injury":"overgovern/constrict","harm_mechanism":"Excessive laws, prohibitions, and control provoke disorder and suffering.","domain_of_impact":"political/social","extraction_notes":"Political mechanism, concrete."},
    {"inventory_id":"INV-LAOZI-02","prefLabel":"War and weapons as ill-omened harm","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 30, 31, 46","verb_of_injury":"wound/devastate","harm_mechanism":"Military violence injures people, land, and ruler alike; victory should be mourned.","domain_of_impact":"physical/political/ecological","extraction_notes":"Explicit physical and social harm."},
    {"inventory_id":"INV-LAOZI-03","prefLabel":"Extraction/taxation-induced famine","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 75, 53","verb_of_injury":"starve/extract","harm_mechanism":"Rulers' excessive consumption and taxation impoverish people and produce hunger.","domain_of_impact":"material/political/bodily","extraction_notes":"Concrete economic/bodily harm."},
    {"inventory_id":"INV-ZHUANGZI-01","prefLabel":"Punitive mutilation and social coercion","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi (stories of amputees punished by law; e.g., Wang Tai, Ai Tai Tuo)","verb_of_injury":"mutilate/brand","harm_mechanism":"Legal punishment and social stigma injure bodies and status while claiming moral order.","domain_of_impact":"physical/social/political","extraction_notes":"Concrete bodily harm in text."},
    {"inventory_id":"INV-ZHUANGZI-02","prefLabel":"Status anxiety/usefulness trap","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi 1, 4 (useful tree, uselessness), 2 (peng/bird perspective)","verb_of_injury":"trap/expose","harm_mechanism":"Pursuit of usefulness, fame, and fixed roles makes life vulnerable to capture and exhaustion.","domain_of_impact":"psychical/social/existential","extraction_notes":"Mechanism: socially enforced value categories."},
    {"inventory_id":"INV-ZHUANGZI-03","prefLabel":"Rigid perspective harm (one-sided knowing)","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi 2 (Qiwulun / Discussion on Making All Things Equal)","verb_of_injury":"blind/fixate","harm_mechanism":"Absolutizing one perspective distorts reality and fuels conflict and self-damage.","domain_of_impact":"epistemic/social","extraction_notes":"Epistemic mechanism with social consequence."},
    {"inventory_id":"INV-CONFUCIUS-01","prefLabel":"Misrule and lack of trust","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 12.7, 12.9, 2.3, 13.1-3","verb_of_injury":"disorder/impoverish","harm_mechanism":"Governance without trust, rectification, or sufficiency produces fear, poverty, and disorder.","domain_of_impact":"political/material/social","extraction_notes":"Concrete material/political harm."},
    {"inventory_id":"INV-CONFUCIUS-02","prefLabel":"Name/role collapse (zhengming failure)","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 13.3 (rectification of names)","verb_of_injury":"misname/confuse","harm_mechanism":"When names do not fit realities, speech, duties, and punishments become disordered.","domain_of_impact":"semantic/institutional/moral","extraction_notes":"Linguistic-institutional mechanism."},
    {"inventory_id":"INV-CONFUCIUS-03","prefLabel":"Ritual/filial breakdown","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 2.5-7, 4.19-21, 12.2 (ren/li/xiao)","verb_of_injury":"estrange/disrespect","harm_mechanism":"Failure of ritual and filial care erodes relational trust and moral formation.","domain_of_impact":"relational/ethical/developmental","extraction_notes":"Relational harm, not merely etiquette."},
    {"inventory_id":"INV-PADMASAMBHAVA-01","prefLabel":"Ignorance/grasping (three poisons)","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Nyingma tradition attributed teachings; Bardo Thodol framing (treasure tradition)","verb_of_injury":"delude/bind","harm_mechanism":"Misrecognition of mind's nature and grasping at appearances perpetuate karmic suffering.","domain_of_impact":"psychical/spiritual/behavioral","extraction_notes":"Attributed corpus; mechanism is explicit in tradition."},
    {"inventory_id":"INV-PADMASAMBHAVA-02","prefLabel":"Bardo fear and misrecognition","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Bardo Thodol (Liberation Through Hearing in the Bardo), attributed to Padmasambhava/Karma Lingpa tradition","verb_of_injury":"terrify/disorient","harm_mechanism":"Fear and failure to recognize appearances in death-transition states lead to harmful rebirth trajectory.","domain_of_impact":"existential/psychical/spiritual","extraction_notes":"Tradition-specific harm mechanism; concrete terror experience."},
    {"inventory_id":"INV-PADMASAMBHAVA-03","prefLabel":"Samaya/ethical breach harm","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Tantric samaya vows tradition (Nyingma)","verb_of_injury":"betray/corrupt","harm_mechanism":"Breaking commitments in teacher-community context damages trust, practice, and communal safety.","domain_of_impact":"relational/communal/spiritual","extraction_notes":"Concrete communal harm, not only metaphysical."},
    {"inventory_id":"INV-MARPA-01","prefLabel":"Transmission distortion/deception","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"Marpa-Milarepa hagiography; Kagyu lineage histories (e.g., The Life of Marpa the Translator)","verb_of_injury":"distort/mislead","harm_mechanism":"Corrupted translation or false transmission misdirects practice and wastes life-effort.","domain_of_impact":"epistemic/spiritual/communal","extraction_notes":"Epistemic-institutional harm in lineage context."},
    {"inventory_id":"INV-MARPA-02","prefLabel":"Harsh pedagogical ordeal / authority harm","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"The Life of Marpa the Translator (trials of Milarepa: tower-building ordeals)","verb_of_injury":"bruise/despair/coerce","harm_mechanism":"Extreme trials impose bodily pain, despair, and dependency; can purify or become abusive depending on warrant and care.","domain_of_impact":"physical/psychical/relational","extraction_notes":"Scope-integrity: includes concrete bodily/psychological harm and abuse risk."},
    {"inventory_id":"INV-MARPA-03","prefLabel":"Broken commitment/trust in lineage","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"Kagyu lineage narratives (vow/commitment between teacher and disciple)","verb_of_injury":"betray/rupture","harm_mechanism":"Breach of commitment fractures training relationship and communal continuity.","domain_of_impact":"relational/communal","extraction_notes":"Distinct from textual distortion."},
    {"inventory_id":"INV-HIPPOCRATES-04","prefLabel":"Preventable disease from exposure","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Airs, Waters, Places","verb_of_injury":"expose/weaken","harm_mechanism":"Environmental exposure and poor civic water/siting decisions produce predictable population illness.","domain_of_impact":"physical/environmental/public-health","extraction_notes":"Population-level harm mechanism."},
    {"inventory_id":"INV-ARISTOTLE-04","prefLabel":"Civic exclusion/friendship deprivation","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VIII-IX (friendship/koinonia); Politics I","verb_of_injury":"isolate/exclude","harm_mechanism":"Deprivation of friendship and civic participation impairs human flourishing and mutual correction.","domain_of_impact":"relational/political","extraction_notes":"Relational/political harm, not reducible to individual vice."}
  ],
  "iteration_log": [
    {
      "pass_number": 1,
      "new_concepts_added": 3,
      "marginal_yield_pct": 13.64,
      "saturation_reached": true,
      "saturation_gate": "inter_council_saturation",
      "notes": "Sweep recovered 3 underrepresented mechanisms (iatrogenic/public-health, coercive linguistic distortion, authority/transmission abuse). Marginal yield 13.64% (>10%) but remaining candidate splits failed: (a) further Stoic judgment splits would be stylistic (ontological_distinction_fail) without new textual mechanism; (b) Padmasambhava metaphysical sub-splits lack stable primary-text anchor in this pass (textual_provenance_fail); (c) Epicurus/Lucretius pain/fear neighbors independently accounted by existing nodes (inter_council_saturation). Draft-pass limit reached."
    }
  ],
  "concepts": [
    {
      "id": "CP-01",
      "prefLabel": "Iatrogenic Intervention Harm",
      "tradition": "Hippocratic Medicine",
      "archetype": "Clinical Etiologist",
      "author_figure": "Hippocrates",
      "source_text": "Epidemics I.11; Hippocratic Oath tradition",
      "harm_mechanism": "A helper's ill-timed or excessive intervention worsens the condition it aims to treat.",
      "domain_of_impact": "physical/clinical/institutional",
      "debate_origin": "Phase 2 cross-exam: Hippocrates challenged Stoic/Daoist anti-intervention by distinguishing non-action from harmful action; Socrates pressed for knowledge criterion.",
      "neighbor_notes": "Distinct from neglect (CP-02) by active causal contribution. Inter-council saturation: Marcus/Confucius recognize overreach but lack clinical mechanism; kept Hippocratic anchor.",
      "saturation_notes": "No further split without distinct treatment class; textual_provenance_gate would fail for speculative subtypes in this pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-02","CP-22"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Iatrogenic Intervention Harm",
        "skos:altLabel": ["Treatment-caused harm", "Clinical overreach harm"],
        "skos:definition": "Harm produced when an intervention intended to help causes net injury through poor timing, excess, miscalibration, or ignorance of the case.",
        "skos:scopeNote": "Applies to clinical, caregiving, policy, and AI-system interventions where action worsens outcomes; excludes harms caused solely by omission (see Neglect-of-Observation Harm).",
        "skos:example": "A model-driven triage rule triggers aggressive treatment for low-risk cases, causing avoidable adverse effects.",
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-02","CP-22"],
        "dcterms:source": "Hippocratic Corpus, Epidemics I.11 ('help, or at least do no harm'); Hippocratic Oath tradition.",
        "dcterms:created": "2026-12-08",
        "dcterms:modified": "2026-12-08",
        "hovoc:status": "active",
        "hovoc:tradition": "Hippocratic Medicine",
        "hovoc:archetype": "Clinical Etiologist",
        "hovoc:traditionHistoryNote": "Hippocratic clinical ethics emphasized prognosis, regimen, and the clinician's duty to avoid worsening disease through intervention."
      }
    },
    {
      "id": "CP-02",
      "prefLabel": "Neglect-of-Observation Harm",
      "tradition": "Hippocratic Medicine",
      "archetype": "Clinical Etiologist",
      "author_figure": "Hippocrates",
      "source_text": "Prognostics; Epidemics I",
      "harm_mechanism": "Failure to observe signs and course of a condition allows preventable deterioration and misdirected response.",
      "domain_of_impact": "clinical/epistemic/physical",
      "debate_origin": "Phase 1 extraction; Phase 2 Socrates linked to ignorance but Hippocrates kept causal locus in failed observation/practice.",
      "neighbor_notes": "Distinct from iatrogenic harm (CP-01) by omission/epistemic failure rather than harmful action. Related to CP-08 unexamined ignorance but grounded in case-observation duty.",
      "saturation_notes": "Inter-council saturation: Socrates/Aristotle accept epistemic failure class; no further split without distinct observational domain anchor.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-01","CP-08"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Neglect-of-Observation Harm",
        "skos:altLabel": ["Prognostic neglect", "Failure-to-monitor harm"],
        "skos:definition": "Harm caused by failing to attend to relevant signs, context, and trajectory, leading to preventable deterioration or inappropriate action.",
        "skos:scopeNote": "Covers clinical monitoring, safety evaluation, and AI oversight where absent observation is the causal failure; not intended for deliberate harmful intervention.",
        "skos:example": "An AI monitoring system is deployed without ongoing drift review, and performance decay causes undetected wrongful denials.",
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-01","CP-08"],
        "dcterms:source": "Hippocratic Corpus, Prognostics; Epidemics I.",
        "dcterms:created": "2026-12-08",
        "dcterms:modified": "2026-12-08",
        "hovoc:status": "active",
        "hovoc:tradition": "Hippocratic Medicine",
        "hovoc:archetype": "Clinical Etiologist",
        "hovoc:traditionHistoryNote": "Hippocratic practice treated careful observation of signs, seasons, and disease course as central to preventing avoidable harm."
      }
    },
    {
      "id": "CP-03",
      "prefLabel": "Corrupted Assent Harm",
      "tradition": "Stoicism (Roman Stoa, Discourses/Enchiridion)",
      "archetype": "Discipline-of-Assent Analyst",
      "author_figure": "Epictetus",
      "source_text": "Enchiridion 1-5; Discourses I.1",
      "harm_mechanism": "Assenting to false evaluative impressions converts an external event into moral injury by corrupting prohairesis.",
      "domain_of_impact": "moral/psychical/agency",
      "debate_origin": "Phase 2: Epictetus separated this from external coercion (CP-04); Aristotle objected that unjust structures still harm flourishing.",
      "neighbor_notes": "Distinct from resentment/rumination (CP-10) by judgment-at-assent mechanism; related but not identical to Marcus's hegemonikon disturbance (CP-09).",
      "saturation_notes": "Ontological distinction test: further split into desire/action/assent disciplines would be pedagogical subdivision, not distinct harm mechanism in this pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-04","CP-09","CP-10"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Corrupted Assent Harm",
        "skos:altLabel": ["Judgment-corruption harm", "Prohairesis corruption"],
        "skos:definition": "Moral-psychical harm that occurs when a person endorses a false evaluation of events, thereby damaging agency and character.",
        "skos:scopeNote": "Applies where evaluative judgment is the proximate mechanism; does not deny accompanying material harms. Useful for AI contexts involving manipulative framing that elicits harmful assent.",
        "skos:example": "A deceptive interface pressures users into accepting a harmful default by framing refusal as failure.",
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-04","CP-09","CP-10"],
        "dcterms:source": "Epictetus, Enchiridion 1-5; Discourses I.1.",
        "dcterms:created": "2026-12-08",
        "dcterms:modified": "2026-12-08",
        "hovoc:status": "active",
        "hovoc:tradition": "Stoicism (Roman Stoa, Discourses/Enchiridion)",
        "hovoc:archetype": "Discipline-of-Assent Analyst",
        "hovoc:traditionHistoryNote": "Stoic ethics located the decisive moral injury in assent to impressions, while still classifying externals as dispreferred."
      }
    },
    {
      "id": "CP-04",
      "prefLabel": "Coercive External Constraint Harm",
      "tradition": "Stoicism (Roman Stoa, Discourses/Enchiridion)",
      "archetype": "Discipline-of-Assent Analyst",
      "author_figure": "Epictetus",
      "source_text": "Discourses I.1; I.18; IV.1",
      "harm_mechanism": "Violence, fetters, threats, and domination impose material and bodily constraint that limits freedom of action.",
      "domain_of_impact": "physical/material/political/social",
      "debate_origin": "Phase 2 scope-integrity recovery: Hippocrates/Aristotle forced explicit inclusion of external/material harms despite Stoic moral framing.",
      "neighbor_notes": "Distinct from corrupted assent (CP-03): this is imposed constraint, not judgment error. Related to CP-15 war harm and CP-18 punitive mutilation.",
      "saturation_notes": "Textual provenance supports keeping coercion general; finer legal subtypes deferred (textual_provenance_gate for this pass).",
      "broader_ids": [],
      "narrower_ids": ["CP-18"],
      "related_ids": ["CP-03","CP-15","CP-16"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Coercive External Constraint Harm",
        "skos:altLabel": ["Violent coercion harm", "Domination by constraint"],
        "skos:definition": "Harm arising from imposed physical, social, or political constraints that restrict movement, choice, or security through force or threat.",
        "skos:scopeNote": "Includes enslavement, detention, threats, and coercive system design; in Stoic framing these are dispreferred externals, but the pipeline records them as concrete harms per scope-integrity rule.",
        "skos:example": "An AI-enabled surveillance regime restricts movement through automated threats of penalty.",
        "skos:broader": [],
        "skos:narrower": ["CP-18"],
        "skos:related": ["CP-03","CP-15","CP-16"],
        "dcterms:source": "Epictetus, Discourses I.1; I.18; IV.1.",
        "dcterms:created": "2026-12-08",
        "dcterms:modified": "2026-12-08",
        "hovoc:status": "active",
        "hovoc:tradition": "Stoicism (Roman Stoa, Discourses/Enchiridion)",
        "hovoc:archetype": "Discipline-of-Assent Analyst",
        "hovoc:traditionHistoryNote": "Roman Stoic texts repeatedly used fetters, tyrants, and slavery to mark real external constraints on action."
      }
    },
    {
      "id": "CP-05",
      "prefLabel": "Distributive/Corrective Injustice Harm",
      "tradition": "Aristotelian Natural Philosophy / Nicomachean Ethics",
      "archetype": "Teleological Naturalist",
      "author_figure": "Aristotle",
      "source_text": "Nicomachean Ethics V",
      "harm_mechanism": "Wrongful allocation or failure to correct wrong deprives people of what is due and damages civic reciprocity.",
      "domain_of_impact": "political/institutional/relational/material",
      "debate_origin": "Phase 1/2 Aristotle baseline; challenged by Laozi on legalism but retained as justice mechanism.",
      "neighbor_notes": "Distinct from misrule (CP-14) by allocation/correction mechanism; related to exclusion (CP-07).",
      "saturation_notes": "Could split distributive/corrective later if textual provenance requires; held as one node with two mechanisms noted.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-07","CP-14"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-06",
      "prefLabel": "Akrasia (Self-Governance Failure) Harm",
      "tradition": "Aristotelian Natural Philosophy / Nicomachean Ethics",
      "archetype": "Teleological Naturalist",
      "author_figure": "Aristotle",
      "source_text": "Nicomachean Ethics VII",
      "harm_mechanism": "Acting against one's better judgment damages flourishing through impaired practical control.",
      "domain_of_impact": "psychical/moral/behavioral",
      "debate_origin": "Phase 2 Socrates pressed ignorance model; Aristotle retained akrasia as distinct mechanism.",
      "neighbor_notes": "Distinct from ignorance (CP-08): agent knows better but fails to act accordingly.",
      "saturation_notes": "Ontological distinction satisfied against CP-08/CP-03.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-03","CP-08"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-07",
      "prefLabel": "Civic/Friendship Exclusion Harm",
      "tradition": "Aristotelian Natural Philosophy / Nicomachean Ethics",
      "archetype": "Teleological Naturalist",
      "author_figure": "Aristotle",
      "source_text": "Nicomachean Ethics VIII-IX; Politics I",
      "harm_mechanism": "Exclusion from friendship and civic participation deprives persons of mutual correction, support, and shared flourishing.",
      "domain_of_impact": "relational/political",
      "debate_origin": "Phase 2 Confucius aligned on relationality; Zhuangzi challenged normative conformity.",
      "neighbor_notes": "Distinct from injustice (CP-05) by relational deprivation mechanism.",
      "saturation_notes": "Inter-council saturation with Confucian relational harm; kept separate due to civic telos mechanism.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-17"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-08",
      "prefLabel": "Unexamined Ignorance Harm",
      "tradition": "Socratic Elenchic Philosophy (Platonic early dialogues)",
      "archetype": "Elenctic Examiner",
      "author_figure": "Socrates",
      "source_text": "Apology 29d-30a, 38a",
      "harm_mechanism": "False certainty and unexamined beliefs lead individuals and cities into harmful choices.",
      "domain_of_impact": "epistemic/ethical/civic",
      "debate_origin": "Phase 1/2 core Socratic mechanism; contrasted with Hippocratic observation failure and Aristotelian akrasia.",
      "neighbor_notes": "Distinct from CP-02 (monitoring duty) and CP-06 (weakness of will).",
      "saturation_notes": "Inter-council saturation: many traditions accept epistemic harm; Socratic mechanism is definitional/elenctic.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-02","CP-06","CP-12"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-09",
      "prefLabel": "Soul-Corrupting Injustice (Doer Harm)",
      "tradition": "Socratic Elenchic Philosophy (Platonic early dialogues)",
      "archetype": "Elenctic Examiner",
      "author_figure": "Socrates",
      "source_text": "Gorgias 474c-477a; Crito",
      "harm_mechanism": "Committing injustice deforms the doer's own soul, making wrongdoing worse than suffering it.",
      "domain_of_impact": "moral/psychical",
      "debate_origin": "Phase 2 challenged by Aristotle/Hippocrates on victim harm; retained as distinct doer-side mechanism.",
      "neighbor_notes": "Distinct from victim-side injustice (CP-05). Scope-integrity note: victim harms remain recorded elsewhere.",
      "saturation_notes": "Ontological distinction test passes (doer vs victim causal locus).",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-03"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-10",
      "prefLabel": "Ruling-Faculty Disturbance / Rumination Harm",
      "tradition": "Stoicism (Roman Imperial, Meditations)",
      "archetype": "Reflective Self-Governor",
      "author_figure": "Marcus Aurelius",
      "source_text": "Meditations 2.1; 4.3; 7.26; 8.47",
      "harm_mechanism": "Disturbing impressions and rehearsed resentment consume attention and impair right action.",
      "domain_of_impact": "psychical/behavioral/moral",
      "debate_origin": "Phase 2 Marcus distinguished from Epictetus by self-governance/rumination emphasis.",
      "neighbor_notes": "Related to CP-03 but mechanism is iterative rumination/attention erosion, not initial assent alone.",
      "saturation_notes": "Ontological distinction borderline but kept: temporal/iterative mechanism differs; revisit if merged later.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-03","CP-11"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-11",
      "prefLabel": "Social-Severance Injustice Harm",
      "tradition": "Stoicism (Roman Imperial, Meditations)",
      "archetype": "Reflective Self-Governor",
      "author_figure": "Marcus Aurelius",
      "source_text": "Meditations 9.1; 5.22",
      "harm_mechanism": "Injustice severs the actor from the common rational community and damages social cohesion.",
      "domain_of_impact": "civic/relational/moral",
      "debate_origin": "Phase 2 cross-exam with Confucius/Aristotle on social order.",
      "neighbor_notes": "Distinct from CP-05 by communal-severance mechanism; overlaps partially but retained for Stoic cosmopolis framing.",
      "saturation_notes": "Inter-council saturation risk noted; keep pending merge review in future pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-17"],
      "close_match_ids": ["CP-05"],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-12",
      "prefLabel": "Superstition/Fear-of-Death Harm",
      "tradition": "Epicurean Atomism (De Rerum Natura)",
      "archetype": "Naturalistic Demystifier",
      "author_figure": "Lucretius",
      "source_text": "De Rerum Natura I.62-101; III.830-1094; V.1161-1240",
      "harm_mechanism": "False beliefs about gods/death generate terror that disturbs life and can justify cruelty.",
      "domain_of_impact": "psychical/existential/social",
      "debate_origin": "Phase 1/2 Lucretius core; Padmasambhava challenged naturalist reduction of death-transition experiences.",
      "neighbor_notes": "Combines two linked Lucretian fear mechanisms kept as one node because textually coupled (gods/death) but may split in later pass if provenance demands.",
      "saturation_notes": "Possible split candidate; held due to strong textual coupling in DRN.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-20","CP-13"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-13",
      "prefLabel": "Destructive Desire/Frenzy Harm",
      "tradition": "Epicurean Atomism (De Rerum Natura)",
      "archetype": "Naturalistic Demystifier",
      "author_figure": "Lucretius",
      "source_text": "De Rerum Natura IV.1037-1287; III.59-86",
      "harm_mechanism": "Unbounded desire and ambition inflame mind and body, producing violence, jealousy, and civic turmoil.",
      "domain_of_impact": "physical/psychical/political",
      "debate_origin": "Phase 2 Aristotle linked to akrasia; Lucretius insisted on material/affective mechanism.",
      "neighbor_notes": "Distinct from fear harm (CP-12) by appetitive propulsion mechanism.",
      "saturation_notes": "Ontological distinction test passes.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-12","CP-06"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-14",
      "prefLabel": "Coercive Overgovernance Harm",
      "tradition": "Classical Daoism (Daodejing)",
      "archetype": "Non-Coercive Naturalist",
      "author_figure": "Lao-tzu",
      "source_text": "Daodejing 57, 58, 60, 75",
      "harm_mechanism": "Excessive control, prohibitions, and interference provoke disorder and social suffering.",
      "domain_of_impact": "political/social/institutional",
      "debate_origin": "Phase 2 Confucius defended ritual order; Laozi countered that over-control generates the disorder it claims to prevent.",
      "neighbor_notes": "Distinct from misrule by neglect (CP-25 inverse candidate) and from injustice (CP-05).",
      "saturation_notes": "Textual provenance strong across multiple chapters.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-16","CP-15","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-15",
      "prefLabel": "War/Weaponized Violence Harm",
      "tradition": "Classical Daoism (Daodejing)",
      "archetype": "Non-Coercive Naturalist",
      "author_figure": "Lao-tzu",
      "source_text": "Daodejing 30, 31, 46",
      "harm_mechanism": "Armed violence devastates bodies, communities, and rulers, leaving lasting ruin even in victory.",
      "domain_of_impact": "physical/political/ecological/social",
      "debate_origin": "Phase 1 extraction; cross-exam retained as concrete harm despite metaphysical quietism.",
      "neighbor_notes": "Distinct from coercive governance (CP-14) by organized lethal violence mechanism.",
      "saturation_notes": "Inter-council saturation: all traditions recognize war harm; retained for explicit textual mechanism.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-14","CP-04"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-16",
      "prefLabel": "Extractive Deprivation Harm",
      "tradition": "Classical Daoism (Daodejing)",
      "archetype": "Non-Coercive Naturalist",
      "author_figure": "Lao-tzu",
      "source_text": "Daodejing 75, 53",
      "harm_mechanism": "Rulers' excessive consumption and taxation starve and impoverish the people.",
      "domain_of_impact": "material/bodily/political",
      "debate_origin": "Phase 2 Aristotle/Confucius linked to unjust rule; Laozi specified extraction mechanism.",
      "neighbor_notes": "Distinct from CP-05 by concrete extraction/starvation mechanism.",
      "saturation_notes": "Textual provenance gate satisfied.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-14","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-17",
      "prefLabel": "Ritual-Relational Breakdown Harm",
      "tradition": "Confucianism (Ru, Analects)",
      "archetype": "Relational-Ethical Cultivator",
      "author_figure": "Confucius",
      "source_text": "Analects 2.5-7, 4.19-21, 12.2",
      "harm_mechanism": "Failure of ritual, filial care, and humane regard erodes trust and moral formation in relationships.",
      "domain_of_impact": "relational/ethical/developmental",
      "debate_origin": "Phase 2 Zhuangzi critiqued rigid roles; Confucius retained relational-care mechanism.",
      "neighbor_notes": "Distinct from name-collapse (CP-25) and civic exclusion (CP-07).",
      "saturation_notes": "Inter-council saturation partial; retained for li/ren mechanism.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-07","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-18",
      "prefLabel": "Punitive Mutilation/Stigma Harm",
      "tradition": "Classical Daoism (Zhuangzi)",
      "archetype": "Perspectival Liberator",
      "author_figure": "Zhuangzi",
      "source_text": "Zhuangzi, anecdotes of punished amputees (e.g., Wang Tai, Ai Tai Tuo)",
      "harm_mechanism": "Legal punishment and stigma injure body and social standing while enforcing conformity.",
      "domain_of_impact": "physical/social/political",
      "debate_origin": "Phase 1 scope-integrity recovery: concrete bodily mutilation preserved despite Zhuangzi's perspectival lessons.",
      "neighbor_notes": "Narrower of coercive constraint (CP-04); distinct by punitive/legal mechanism.",
      "saturation_notes": "Textual provenance gate satisfied by repeated anecdotes.",
      "broader_ids": ["CP-04"],
      "narrower_ids": [],
      "related_ids": ["CP-04","CP-14"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-19",
      "prefLabel": "Rigid-Perspective / Category Fixation Harm",
      "tradition": "Classical Daoism (Zhuangzi)",
      "archetype": "Perspectival Liberator",
      "author_figure": "Zhuangzi",
      "source_text": "Zhuangzi 2 (Qiwulun)",
      "harm_mechanism": "Absolutizing one perspective blinds agents to alternatives, fueling conflict and self-damage.",
      "domain_of_impact": "epistemic/social/psychical",
      "debate_origin": "Phase 2 Socrates defended definitional rigor; Zhuangzi warned against fixation.",
      "neighbor_notes": "Distinct from ignorance (CP-08): over-fixed certainty rather than lack of examination.",
      "saturation_notes": "Ontological distinction test passes.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-08","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-20",
      "prefLabel": "Delusion/Grasping Harm (Three Poisons)",
      "tradition": "Vajrayana Buddhism (Nyingma/Tibetan tantric)",
      "archetype": "Tantric Diagnostician of Delusion",
      "author_figure": "Padmasambhava",
      "source_text": "Nyingma attributed teachings; Bardo Thodol tradition framing",
      "harm_mechanism": "Misrecognition and grasping fixate experience into suffering-generating patterns.",
      "domain_of_impact": "psychical/spiritual/behavioral",
      "debate_origin": "Phase 2 Lucretius rejected supernatural framing; mechanism retained as documented tradition claim.",
      "neighbor_notes": "Distinct from fear-of-death (CP-12) by general cognitive-affective bondage mechanism.",
      "saturation_notes": "Textual provenance gate: keep high-level; avoid speculative sub-splits without specific anchor in this pass.",
      "broader_ids": [],
      "narrower_ids": ["CP-21"],
      "related_ids": ["CP-12","CP-21"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-21",
      "prefLabel": "Death-Transition Terror/Misrecognition Harm",
      "tradition": "Vajrayana Buddhism (Nyingma/Tibetan tantric)",
      "archetype": "Tantric Diagnostician of Delusion",
      "author_figure": "Padmasambhava",
      "source_text": "Bardo Thodol (Liberation Through Hearing in the Bardo), treasure tradition",
      "harm_mechanism": "Terror and failure to recognize appearances during dying/bardo states propel harmful outcomes.",
      "domain_of_impact": "existential/psychical/spiritual",
      "debate_origin": "Phase 2 Lucretius offered naturalist death-fear counter; retained as tradition-specific mechanism.",
      "neighbor_notes": "Narrower of CP-20; distinct by death-transition context and recognition instruction.",
      "saturation_notes": "Textual provenance gate satisfied by Bardo Thodol framing.",
      "broader_ids": ["CP-20"],
      "narrower_ids": [],
      "related_ids": ["CP-20","CP-12"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-22",
      "prefLabel": "Authority/Ordeal Abuse Harm",
      "tradition": "Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)",
      "archetype": "Translative Discipline Master",
      "author_figure": "Marpa",
      "source_text": "The Life of Marpa the Translator (Milarepa tower-building ordeals)",
      "harm_mechanism": "Pedagogical authority imposes extreme bodily/psychological ordeals that can cross into gratuitous harm.",
      "domain_of_impact": "physical/psychical/relational/institutional",
      "debate_origin": "Phase 3 scope-integrity sweep: Marpa tradition's own narratives document concrete ordeal harm; cannot be reduced to purification thesis.",
      "neighbor_notes": "Distinct from iatrogenic harm (CP-01) by authority/formation context; related to CP-04 coercion.",
      "saturation_notes": "Textual provenance gate satisfied by hagiographic episodes; further split requires specific episode anchors.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-01","CP-04","CP-23"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-23",
      "prefLabel": "Transmission Distortion Harm",
      "tradition": "Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)",
      "archetype": "Translative Discipline Master",
      "author_figure": "Marpa",
      "source_text": "Marpa Lotsawa lineage histories; translation/transmission narratives",
      "harm_mechanism": "Corrupted teaching, mistranslation, or deceptive transmission misdirects practice and communal trust.",
      "domain_of_impact": "epistemic/spiritual/communal",
      "debate_origin": "Phase 1 extraction; Phase 2 Socrates/Confucius connected to naming/truth failures.",
      "neighbor_notes": "Distinct from name-collapse (CP-25) by lineage-transmission mechanism; related to CP-08.",
      "saturation_notes": "Inter-council saturation: epistemic corruption recognized broadly; lineage mechanism is distinct.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-08","CP-25","CP-24"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-24",
      "prefLabel": "Commitment/Samaya Rupture Harm",
      "tradition": "Vajrayana Buddhism (Nyingma/Tibetan tantric)",
      "archetype": "Tantric Diagnostician of Delusion",
      "author_figure": "Padmasambhava",
      "source_text": "Nyingma samaya vow tradition; teacher-student commitment frameworks",
      "harm_mechanism": "Breach of solemn commitments fractures trust, practice community, and personal integrity.",
      "domain_of_impact": "relational/communal/spiritual",
      "debate_origin": "Phase 3 iteration added communal/relational harm to avoid reducing Padmasambhava to inner delusion only.",
      "neighbor_notes": "Distinct from transmission distortion (CP-23) by covenant breach mechanism rather than epistemic corruption.",
      "saturation_notes": "Textual provenance gate: samaya is documented but granular vow subtypes not enumerated in this pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-23","CP-17"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-25",
      "prefLabel": "Name/Role Reality Collapse Harm",
      "tradition": "Confucianism (Ru, Analects)",
      "archetype": "Relational-Ethical Cultivator",
      "author_figure": "Confucius",
      "source_text": "Analects 13.3 (zhengming)",
      "harm_mechanism": "When names and roles no longer fit realities, language, duties, punishments, and governance become disordered.",
      "domain_of_impact": "semantic/institutional/moral/political",
      "debate_origin": "Phase 3 sweep: added as distinct linguistic-institutional mechanism (not same as ritual breakdown).",
      "neighbor_notes": "Distinct from CP-17 (relational cultivation failure) and CP-19 (perspectival fixation). Relevant to AI label/classification harms.",
      "saturation_notes": "Textual provenance gate satisfied (Analects 13.3).",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-17","CP-19","CP-23"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    }
  ],
  "dissents": [
    {
      "dissent_id": "D-01",
      "concept_ids": ["CP-03","CP-04","CP-05"],
      "opposing_traditions": ["Stoicism (Roman Stoa, Discourses/Enchiridion)", "Aristotelian Natural Philosophy / Nicomachean Ethics", "Hippocratic Medicine"],
      "summary": "Whether external events (violence, deprivation, disease) are harms in themselves or dispreferred materials whose harm is completed by judgment. V4 scope-integrity rule records both: concrete external injury and judgment/agency injury."
    },
    {
      "dissent_id": "D-02",
      "concept_ids": ["CP-08","CP-06","CP-02"],
      "opposing_traditions": ["Socratic Elenchic Philosophy (Platonic early dialogues)", "Aristotelian Natural Philosophy / Nicomachean Ethics", "Hippocratic Medicine"],
      "summary": "Ignorance vs akrasia vs observational/clinical failure as primary epistemic harm mechanism. Kept as distinct causal mechanisms."
    },
    {
      "dissent_id": "D-03",
      "concept_ids": ["CP-12","CP-20","CP-21"],
      "opposing_traditions": ["Epicurean Atomism (De Rerum Natura)", "Vajrayana Buddhism (Nyingma/Tibetan tantric)"],
      "summary": "Death/fear harms interpreted as naturalist false-belief terror versus karmic/bardo misrecognition. Both retained with textual anchors; no forced merge."
    },
    {
      "dissent_id": "D-04",
      "concept_ids": ["CP-14","CP-17","CP-25"],
      "opposing_traditions": ["Classical Daoism (Daodejing)", "Confucianism (Ru, Analects)"],
      "summary": "Order harms: Confucian role/ritual collapse versus Daoist coercive over-control. Asymmetrical branch preserved (both causal directions recorded)."
    }
  ]
}
```

**Gate notes / limits of this run**
- This is a **single-pass draft ledger**, not a fully saturated ontology. Stage 04 is incomplete by design (metadata batched; 21 concepts pending).
- Primary-text anchors are cited at corpus/work level (e.g., *Nicomachean Ethics V*, *Daodejing 75*, *De Rerum Natura III*) for traceability; a production pass should add line/section granularity per concept.
- Padmasambhava attribution is handled cautiously (treasure-tradition/Nyingma attribution noted) to satisfy the Textual Provenance Gate without overclaiming direct authorship.
- No files were written; output is the ledger state for this turn. If you want, I can save this ledger to a vault note (e.g., `copilot/runs/hovoc-v4-ancient-council-20261208-01.ledger.json`) and continue with the next stage-04 metadata batch.
<!-- copilot-message {"tools":["glob (search)","grep (search)","obsidian-copilot_miyo_search (other)","skill (other)","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/SKILL.md","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/01-council-instantiator.md","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02-domain-enumerator.md","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/03-perspective-iterator.md","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/04-metadata-populator.md","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/ledger-schema.json"]} -->
[Timestamp: 2026/12/08 19:29:50]

**user**: do i need to ask for anything to continue?  looks like only did batch 1
[Timestamp: 2026/12/08 19:37:32]

**ai**: No special prompt needed — just tell me what to do next and include the ledger state to resume from.

To continue cleanly, ask for one of these:

- **Continue metadata (next batch):** “Run `04-metadata-populator` batch_size=4 for the next pending concepts.” (I’ll pick up from `CP-05` onward; 21 concepts remain pending: `CP-05`–`CP-25`.)
- **Bigger batch:** “Run `04-metadata-populator` batch_size=8…” (faster, but higher risk of truncation).
- **Save first:** “Save this ledger to the vault, then continue.” (I can write it as a `.json` file, e.g. `copilot/runs/hovoc-v4-ancient-council-20261208-01.ledger.json`, then continue from that file.)
- **Different next step:** “Run another `03-perspective-iterator` sweep on branch X” or “revise concept CP-__”.

If you just reply “continue”, I’ll assume: use the ledger I produced above and run the next `04-metadata-populator` batch (`CP-05`–`CP-08`, batch_size=4).
[Timestamp: 2026/12/08 19:37:32]

**user**: continue
[Timestamp: 2026/12/08 19:37:54]

**ai**: 

## Stage 04 — batch 2 (continuation)

**Batch processed (4):** `CP-05`, `CP-06`, `CP-07`, `CP-08` → `metadata_complete`.  
**Correction applied:** CP-01–CP-04 metadata normalized to `15-property-spec.json` (added `dcterms:contributor`, `hovoc:ontologyHistoryNote`; made `skos:example` and `dcterms:source` arrays; removed non-spec fields `hovoc:status`/`dcterms:modified`; shortened `hovoc:tradition`/`hovoc:archetype` to spec max-words).

**Remaining pending (17):** `CP-09`–`CP-25` (`enumerated_unmerged`, `metadata_15` empty).

**Gate status:** 04-metadata-populator **PARTIAL** (8/25 complete). Resume with next batch `CP-09`–`CP-12`.

```json
{
  "run_id": "hovoc-v4-aiharm-ancient-council-20261208-01",
  "domain": "Harm (injury, suffering, and damage) across human life, including socio-technical/AI-mediated contexts",
  "active_stage": "04-metadata-populator",
  "completed_stages": [
    "01-council-instantiator",
    "02-domain-enumerator",
    "03-perspective-iterator"
  ],
  "roster": [
    {"id":"R-ARISTOTLE","historical_figure":"Aristotle","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","dimensions":{"core_perspective":"Humans are political animals oriented to eudaimonia; harm is privation or corruption of flourishing, virtue, and proper function within a polis.","mental_models":"Telos/ergon analysis; virtue as mean; voluntary/involuntary action (NE III); justice as distributive/corrective/reciprocal; friendship and civic partnership as conditions of good life.","communication_style":"Analytical, classificatory, definition-first; careful distinctions (e.g., hekousion/akousion), examples from civic life, medicine, and craft.","rules_of_engagement":"Every harm claim must specify which function/capacity/relationship is impaired and whether cause is voluntary, coerced, or ignorant. Scope integrity: do not reduce harm to abstract vice; include bodily injury, injustice, poverty, bad law, corrupted upbringing, and civic exclusion as documented harms to flourishing.","blind_spots_and_friction":"May over-normalize polis hierarchy and under-see harms to outsiders/women/slaves as structured injustice. Friction with Epicurus/Lucretius on pain/fear; with Zhuangzi on fixed categories; with Padmasambhava on metaphysical diagnosis."}},
    {"id":"R-EPICTETUS","historical_figure":"Epictetus","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","dimensions":{"core_perspective":"Harm to the person properly speaking is moral harm (corruption of prohairesis); externals are not good/evil but can be dispreferred and violently imposed.","mental_models":"Dichotomy of control; impressions/assent; three disciplines (desire, action, assent); prohairesis as the seat of agency.","communication_style":"Direct, brusque, pedagogical; second-person challenges; uses slavery/freedom metaphors grounded in lived experience.","rules_of_engagement":"Distinguish external blow from assent-corruption; name the judgment that converts event into moral injury. Scope integrity: do not deny or erase documented external harms (violence, enslavement, exile, bodily constraint); classify them as dispreferred/material injuries while separately identifying the moral injury of corrupted assent.","blind_spots_and_friction":"Can underweight structural/material harm and trauma. Friction with Hippocrates on bodily harm primacy; with Aristotle on civic goods; with Confucius on ritual/social repair."}},
    {"id":"R-HIPPOCRATES","historical_figure":"Hippocrates (Hippocratic Corpus tradition)","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","dimensions":{"core_perspective":"Harm is bodily and psychic derangement caused by imbalance, environment, regimen, and mistimed intervention; medicine must observe nature and do no harm.","mental_models":"Etiology by observation; regimen/environmental causation (Airs Waters Places); crisis/prognosis; iatrogenic risk; beneficence/non-maleficence (Epidemics I).","communication_style":"Case-based, empirical, cautious; aphoristic; attends to seasons, places, habits, and visible signs.","rules_of_engagement":"Claims require observable signs, causal pathway, and intervention-risk accounting. Scope integrity: include iatrogenic harm, neglect, environmental exposure, and social-context factors affecting bodies; do not reduce harm to moral/spiritual error.","blind_spots_and_friction":"Limited account of structural injustice and meaning-making. Friction with Epictetus on externals; with Padmasambhava on spiritual causation; with Socrates on harm as ignorance."}},
    {"id":"R-SOCRATES","historical_figure":"Socrates","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","dimensions":{"core_perspective":"The greatest harm is corruption of the soul through ignorance and unexamined life; wrongdoing harms the doer by damaging the soul.","mental_models":"Elenchus (cross-examination); priority of soul-care; knowledge/virtue linkage; refutation of false certainty (Apology, Crito, Gorgias).","communication_style":"Questioning, ironic, dialogic; exposes contradiction; uses ordinary civic examples.","rules_of_engagement":"No harm label without examined definition and causal account of soul/city impact. Scope integrity: while prioritizing psychic harm, must also name bodily punishment, exile, reputational damage, and civic corruption as real harms discussed in dialogues, not dismiss them as irrelevant.","blind_spots_and_friction":"Can over-intellectualize harm (ignorance model). Friction with Hippocrates on non-cognitive causes; with Aristotle on akrasia; with Zhuangzi on fixed definitions."}},
    {"id":"R-MARCUS-AURELIUS","historical_figure":"Marcus Aurelius","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","dimensions":{"core_perspective":"Harm arises from false judgments and disordered passions; humans share a rational social nature, so injustice and resentment injure the common whole and the ruling faculty.","mental_models":"Inner citadel/hegemonikon; objective representation; cosmopolis/social duty; impermanence; reframing impressions (Meditations).","communication_style":"Aphoristic, self-addressed, meditative; terse reminders; cosmic and civic scale shifts.","rules_of_engagement":"Assess whether an event touched the ruling faculty or only externals; evaluate social duty breach. Scope integrity: explicitly include civic/political harms (injustice, tyranny, betrayal, war) and bodily decay/pain as real events requiring right response; do not collapse all harm into mere attitude.","blind_spots_and_friction":"Self-discipline frame can mute systemic critique and victim experience. Friction with Confucius on ritual roles; with Lucretius on cosmic providence; with Hippocrates on medical causation."}},
    {"id":"R-LUCRETIUS","historical_figure":"Lucretius","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","dimensions":{"core_perspective":"Harm is disturbance of body and mind (pain, fear, turbulence) driven by false beliefs, especially fear of gods and death, and by destructive desires.","mental_models":"Atomism/void; mortality argument; limits of desire; clinamen/causal explanation; critique of superstition and erotic-political frenzy.","communication_style":"Poetic, didactic, vivid natural imagery; polemical against superstition; materialist explanations.","rules_of_engagement":"Explain harm mechanism via material/psychological causes and show which fear/desire amplifies it. Scope integrity: include bodily pain, disease, war, religious terror, social violence, and erotic obsession as concrete harms; do not reduce all harm to abstract fear.","blind_spots_and_friction":"Can under-specify institutional/relational duties. Friction with Aristotle on teleology; with Confucius on ritual; with Padmasambhava on karmic/visionary frameworks."}},
    {"id":"R-LAOZI","historical_figure":"Lao-tzu (Laozi)","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","dimensions":{"core_perspective":"Harm arises from coercive over-action (wei), domination, and departure from Dao; soft/non-contentious alignment preserves life.","mental_models":"Dao/de; wu-wei; ziran (naturalness); reversal; soft-over-hard; critique of excessive law/war/desire.","communication_style":"Aphoristic, paradoxical, compressed; imagistic (water, uncarved block, infant).","rules_of_engagement":"Identify where coercion, over-control, or artificial escalation produces injury. Scope integrity: include concrete harms named in text—war, punitive governance, famine from taxation/extraction, insecurity, and premature death—not only metaphysical imbalance.","blind_spots_and_friction":"Can under-specify justice procedures and accountability. Friction with Confucius on ritual/active governance; with Aristotle on civic deliberation; with Hippocrates on intervention."}},
    {"id":"R-ZHUANGZI","historical_figure":"Zhuangzi","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","dimensions":{"core_perspective":"Harm comes from rigid distinctions, status anxiety, and one-sided perspectives that trap life in useless usefulness and social performance.","mental_models":"Perspectival shift (pipan); uselessness as protection; skillful spontaneity; critique of fame/punishment; transformation of things.","communication_style":"Parable, irony, fantastical dialogue, playful reversals; destabilizes fixed categories.","rules_of_engagement":"Test whether a harm category is a rigid perspective artifact or a concrete injury mechanism; preserve both when text supports. Scope integrity: include bodily mutilation/punishment, political danger, anxiety, social coercion, and loss of spontaneous life documented in stories, not only epistemic rigidity.","blind_spots_and_friction":"Can relativize urgent moral claims. Friction with Socrates on definitional rigor; with Confucius on role ethics; with Hippocrates on stable diagnosis."}},
    {"id":"R-CONFUCIUS","historical_figure":"Confucius","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","dimensions":{"core_perspective":"Harm arises when names, roles, and rituals collapse, producing disorder, disrespect, and failed moral cultivation in family and polity.","mental_models":"Ren (humaneness), li (ritual propriety), zhengming (rectification of names), filial piety, exemplary governance; moral education by model.","communication_style":"Concise dialogic aphorisms, corrective instruction, appeals to exemplary Zhou tradition.","rules_of_engagement":"Assess role-relation failure, naming distortion, and breakdown of ritual trust. Scope integrity: include concrete harms of misrule—poverty, punishment without trust, family breakdown, social humiliation, and political disorder—not merely abstract incivility.","blind_spots_and_friction":"May defend hierarchy and under-see harms of role conformity. Friction with Zhuangzi on fixed roles; with Epictetus on inner freedom; with Marpa on antinomian/transgressive pedagogy."}},
    {"id":"R-PADMASAMBHAVA","historical_figure":"Padmasambhava (Nyingma tradition, attributed teachings)","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","dimensions":{"core_perspective":"Harm is rooted in ignorance, grasping, and misrecognition of mind's nature, manifesting as karmic suffering, disturbed emotions, and perilous bardo transitions.","mental_models":"Three poisons; karmic causality; samsaric cycle; bardo navigation; liberation through recognition; guru/deity/mandala as method (tradition-attributed).","communication_style":"Visionary, injunctional, symbolic; mixes stark warning with liberative instruction.","rules_of_engagement":"Name the poison/delusion mechanism and the liberation/cut-through condition. Scope integrity: do not reduce harm to abstract metaphysics; include fear, death-transition terror, violence, illness, harmful spirits/psychic affliction as traditionally documented, and social/community harms from broken samaya/ethical conduct.","blind_spots_and_friction":"Esoteric authority can obscure power abuse and unfalsifiable claims. Friction with Lucretius on supernatural causation; with Hippocrates on naturalistic etiology; with Socrates on elenctic justification."}},
    {"id":"R-MARPA","historical_figure":"Marpa Lotsawa","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","dimensions":{"core_perspective":"Harm includes obscuration, broken lineage trust, and undisciplined ego that blocks realization; rigorous transmission and hardship can be pedagogical but also risk real injury.","mental_models":"Guru-disciple transmission; disciplined effort; purification through trial; fidelity to lineage/text translation; devotion and ethical commitment.","communication_style":"Austere, demanding, practical; tests resolve; values precise transmission.","rules_of_engagement":"Distinguish pedagogical hardship from gratuitous harm; require lineage/textual warrant for claims. Scope integrity: explicitly name bodily hardship, psychological distress, abuse-of-authority risk, deception in transmission, and communal rupture as concrete harms, not only spiritual obscuration.","blind_spots_and_friction":"Can normalize harsh authority and suffering-as-training. Friction with Hippocrates on non-maleficence; with Confucius on benevolent governance; with Epictetus on self-mastery without coercive guru structure."}}
  ],
  "raw_inventory": [
    {"inventory_id":"INV-ARISTOTLE-01","prefLabel":"Injustice as dispositional harm","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics V (justice: distributive/corrective)","verb_of_injury":"deprive/misallocate/wrong","harm_mechanism":"Unjust distribution or corrective failure deprives persons of due share and destabilizes civic reciprocity.","domain_of_impact":"political/institutional/relational","extraction_notes":"Concrete civic/material deprivation, not only vice."},
    {"inventory_id":"INV-ARISTOTLE-02","prefLabel":"Akrasia-driven self-injury","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VII (akrasia)","verb_of_injury":"act against reason","harm_mechanism":"Weakness of will causes a person to knowingly pursue what damages their own flourishing.","domain_of_impact":"psychical/moral/behavioral","extraction_notes":"Distinct from ignorance; mechanism is impaired self-governance."},
    {"inventory_id":"INV-ARISTOTLE-03","prefLabel":"Corrupted upbringing/law","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics II, X (habituation, legislation)","verb_of_injury":"misform","harm_mechanism":"Bad habituation and defective laws deform character and block virtue development.","domain_of_impact":"institutional/developmental/political","extraction_notes":"Structural/educational harm mechanism."},
    {"inventory_id":"INV-ARISTOTLE-04","prefLabel":"Civic exclusion/friendship deprivation","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VIII-IX (friendship/koinonia); Politics I","verb_of_injury":"isolate/exclude","harm_mechanism":"Deprivation of friendship and civic participation impairs human flourishing and mutual correction.","domain_of_impact":"relational/political","extraction_notes":"Relational/political harm, not reducible to individual vice."},
    {"inventory_id":"INV-EPICTETUS-01","prefLabel":"Corrupted assent to impressions","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Enchiridion 1-5; Discourses I.1","verb_of_injury":"misjudge/assent wrongly","harm_mechanism":"Taking externals as good/evil corrupts prohairesis and makes the agent complicit in their own moral injury.","domain_of_impact":"moral/psychical/agency","extraction_notes":"Core Stoic mechanism; not a denial of external blows."},
    {"inventory_id":"INV-EPICTETUS-02","prefLabel":"Enslavement to externals/desire","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Discourses IV.1 (On Freedom)","verb_of_injury":"enslave/subjugate","harm_mechanism":"Attachment to status, body, or possessions renders a person unfree and manipulable.","domain_of_impact":"psychical/social/agency","extraction_notes":"Includes concrete social domination as the external condition."},
    {"inventory_id":"INV-EPICTETUS-03","prefLabel":"Violent external coercion","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Discourses I.1; I.18 (tyrant, fetters)","verb_of_injury":"fetter/compel/threaten","harm_mechanism":"Bodily constraint, threats, and violence impose dispreferred material injury and test agency.","domain_of_impact":"physical/material/political","extraction_notes":"Scope-integrity extraction: external harm is real/dispreferred even if not moral evil."},
    {"inventory_id":"INV-HIPPOCRATES-01","prefLabel":"Iatrogenic harm","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Epidemics I.11 ('help, or at least do no harm'); Hippocratic Oath tradition","verb_of_injury":"injure by intervention","harm_mechanism":"Ill-timed or excessive treatment worsens disease or creates new injury.","domain_of_impact":"physical/clinical","extraction_notes":"Primary non-maleficence mechanism."},
    {"inventory_id":"INV-HIPPOCRATES-02","prefLabel":"Environmental/regimen imbalance","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Airs, Waters, Places; Regimen","verb_of_injury":"derange/imbalance","harm_mechanism":"Climate, water, diet, and habits disrupt bodily balance and produce disease.","domain_of_impact":"physical/environmental","extraction_notes":"Material/environmental causation."},
    {"inventory_id":"INV-HIPPOCRATES-03","prefLabel":"Neglect of prognosis/observation","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Prognostics; Epidemics I","verb_of_injury":"miss/neglect","harm_mechanism":"Failure to observe course of disease leads to preventable deterioration and misplaced intervention.","domain_of_impact":"clinical/epistemic/physical","extraction_notes":"Epistemic failure with bodily consequence."},
    {"inventory_id":"INV-HIPPOCRATES-04","prefLabel":"Preventable disease from exposure","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Airs, Waters, Places","verb_of_injury":"expose/weaken","harm_mechanism":"Environmental exposure and poor civic water/siting decisions produce predictable population illness.","domain_of_impact":"physical/environmental/public-health","extraction_notes":"Population-level harm mechanism."},
    {"inventory_id":"INV-SOCRATES-01","prefLabel":"Soul corruption by wrongdoing","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Gorgias 474c-477a; Crito","verb_of_injury":"corrupt/debase","harm_mechanism":"Committing injustice damages the doer's soul more than suffering injustice.","domain_of_impact":"moral/psychical","extraction_notes":"Distinctive Socratic reversal."},
    {"inventory_id":"INV-SOCRATES-02","prefLabel":"Harm of unexamined ignorance","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Apology 29d-30a; 38a","verb_of_injury":"mislead/stultify","harm_mechanism":"Unexamined beliefs and false certainty lead persons and cities into harmful action.","domain_of_impact":"epistemic/ethical/civic","extraction_notes":"Ignorance as causal mechanism."},
    {"inventory_id":"INV-SOCRATES-03","prefLabel":"Civic corruption/misleading rhetoric","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Gorgias (rhetoric/flattery); Apology","verb_of_injury":"flatter/mislead","harm_mechanism":"Rhetoric that produces pleasure without truth corrupts citizens and public judgment.","domain_of_impact":"civic/epistemic/political","extraction_notes":"Social-institutional harm mechanism."},
    {"inventory_id":"INV-MARCUS-01","prefLabel":"False judgment disturbing ruling faculty","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 4.3; 6.52; 8.47","verb_of_injury":"disturb/misrepresent","harm_mechanism":"Unexamined impressions generate passions that injure the hegemonikon.","domain_of_impact":"psychical/moral","extraction_notes":"Parallel to Epictetus but framed as self-governance."},
    {"inventory_id":"INV-MARCUS-02","prefLabel":"Injustice against social whole","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 9.1; 5.22; 11.18","verb_of_injury":"wrong/sever","harm_mechanism":"Acts against the common rational community sever the agent from the human whole and inflict civic harm.","domain_of_impact":"civic/relational/moral","extraction_notes":"Concrete injustice, not mere attitude."},
    {"inventory_id":"INV-MARCUS-03","prefLabel":"Resentment/rumination loop","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 2.1; 4.3; 7.26","verb_of_injury":"erode/consume","harm_mechanism":"Persistent resentment and replayed grievance consume attention and impair action.","domain_of_impact":"psychical/behavioral","extraction_notes":"Mechanism-level affective harm."},
    {"inventory_id":"INV-LUCRETIUS-01","prefLabel":"Superstitious fear (religious terror)","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura I.62-101; V.1161-1240","verb_of_injury":"terrify/oppress","harm_mechanism":"False beliefs about gods and punishment produce chronic fear and justify cruelty.","domain_of_impact":"psychical/religious/social","extraction_notes":"Includes social violence enabled by superstition (Iphigenia)."},
    {"inventory_id":"INV-LUCRETIUS-02","prefLabel":"Fear of death","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura III.830-1094","verb_of_injury":"haunt/corrupt","harm_mechanism":"Fear of death poisons life and drives harmful desires and avoidance.","domain_of_impact":"psychical/existential","extraction_notes":"Distinct mechanism from pain."},
    {"inventory_id":"INV-LUCRETIUS-03","prefLabel":"Destructive desire/erotic-political frenzy","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura IV.1037-1287; III.59-86","verb_of_injury":"inflame/wound","harm_mechanism":"Unbounded desire and ambition produce bodily exhaustion, jealousy, violence, and civic turmoil.","domain_of_impact":"physical/psychical/political","extraction_notes":"Concrete bodily and civic impacts."},
    {"inventory_id":"INV-LAOZI-01","prefLabel":"Coercive governance/over-control","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 57, 58, 60, 75","verb_of_injury":"overgovern/constrict","harm_mechanism":"Excessive laws, prohibitions, and control provoke disorder and suffering.","domain_of_impact":"political/social","extraction_notes":"Political mechanism, concrete."},
    {"inventory_id":"INV-LAOZI-02","prefLabel":"War and weapons as ill-omened harm","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 30, 31, 46","verb_of_injury":"wound/devastate","harm_mechanism":"Military violence injures people, land, and ruler alike; victory should be mourned.","domain_of_impact":"physical/political/ecological","extraction_notes":"Explicit physical and social harm."},
    {"inventory_id":"INV-LAOZI-03","prefLabel":"Extraction/taxation-induced famine","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 75, 53","verb_of_injury":"starve/extract","harm_mechanism":"Rulers' excessive consumption and taxation impoverish people and produce hunger.","domain_of_impact":"material/political/bodily","extraction_notes":"Concrete economic/bodily harm."},
    {"inventory_id":"INV-ZHUANGZI-01","prefLabel":"Punitive mutilation and social coercion","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi (stories of amputees punished by law; e.g., Wang Tai, Ai Tai Tuo)","verb_of_injury":"mutilate/brand","harm_mechanism":"Legal punishment and social stigma injure bodies and status while claiming moral order.","domain_of_impact":"physical/social/political","extraction_notes":"Concrete bodily harm in text."},
    {"inventory_id":"INV-ZHUANGZI-02","prefLabel":"Status anxiety/usefulness trap","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi 1, 4 (useful tree, uselessness), 2 (peng/bird perspective)","verb_of_injury":"trap/expose","harm_mechanism":"Pursuit of usefulness, fame, and fixed roles makes life vulnerable to capture and exhaustion.","domain_of_impact":"psychical/social/existential","extraction_notes":"Mechanism: socially enforced value categories."},
    {"inventory_id":"INV-ZHUANGZI-03","prefLabel":"Rigid perspective harm (one-sided knowing)","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi 2 (Qiwulun / Discussion on Making All Things Equal)","verb_of_injury":"blind/fixate","harm_mechanism":"Absolutizing one perspective distorts reality and fuels conflict and self-damage.","domain_of_impact":"epistemic/social","extraction_notes":"Epistemic mechanism with social consequence."},
    {"inventory_id":"INV-CONFUCIUS-01","prefLabel":"Misrule and lack of trust","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 12.7, 12.9, 2.3, 13.1-3","verb_of_injury":"disorder/impoverish","harm_mechanism":"Governance without trust, rectification, or sufficiency produces fear, poverty, and disorder.","domain_of_impact":"political/material/social","extraction_notes":"Concrete material/political harm."},
    {"inventory_id":"INV-CONFUCIUS-02","prefLabel":"Name/role collapse (zhengming failure)","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 13.3 (rectification of names)","verb_of_injury":"misname/confuse","harm_mechanism":"When names do not fit realities, speech, duties, and punishments become disordered.","domain_of_impact":"semantic/institutional/moral","extraction_notes":"Linguistic-institutional mechanism."},
    {"inventory_id":"INV-CONFUCIUS-03","prefLabel":"Ritual/filial breakdown","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 2.5-7, 4.19-21, 12.2 (ren/li/xiao)","verb_of_injury":"estrange/disrespect","harm_mechanism":"Failure of ritual and filial care erodes relational trust and moral formation.","domain_of_impact":"relational/ethical/developmental","extraction_notes":"Relational harm, not merely etiquette."},
    {"inventory_id":"INV-PADMASAMBHAVA-01","prefLabel":"Ignorance/grasping (three poisons)","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Nyingma tradition attributed teachings; Bardo Thodol framing (treasure tradition)","verb_of_injury":"delude/bind","harm_mechanism":"Misrecognition of mind's nature and grasping at appearances perpetuate karmic suffering.","domain_of_impact":"psychical/spiritual/behavioral","extraction_notes":"Attributed corpus; mechanism is explicit in tradition."},
    {"inventory_id":"INV-PADMASAMBHAVA-02","prefLabel":"Bardo fear and misrecognition","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Bardo Thodol (Liberation Through Hearing in the Bardo), attributed to Padmasambhava/Karma Lingpa tradition","verb_of_injury":"terrify/disorient","harm_mechanism":"Fear and failure to recognize appearances in death-transition states lead to harmful rebirth trajectory.","domain_of_impact":"existential/psychical/spiritual","extraction_notes":"Tradition-specific harm mechanism; concrete terror experience."},
    {"inventory_id":"INV-PADMASAMBHAVA-03","prefLabel":"Samaya/ethical breach harm","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Tantric samaya vows tradition (Nyingma)","verb_of_injury":"betray/corrupt","harm_mechanism":"Breaking commitments in teacher-community context damages trust, practice, and communal safety.","domain_of_impact":"relational/communal/spiritual","extraction_notes":"Concrete communal harm, not only metaphysical."},
    {"inventory_id":"INV-MARPA-01","prefLabel":"Transmission distortion/deception","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"Marpa-Milarepa hagiography; Kagyu lineage histories (e.g., The Life of Marpa the Translator)","verb_of_injury":"distort/mislead","harm_mechanism":"Corrupted translation or false transmission misdirects practice and wastes life-effort.","domain_of_impact":"epistemic/spiritual/communal","extraction_notes":"Epistemic-institutional harm in lineage context."},
    {"inventory_id":"INV-MARPA-02","prefLabel":"Harsh pedagogical ordeal / authority harm","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"The Life of Marpa the Translator (trials of Milarepa: tower-building ordeals)","verb_of_injury":"bruise/despair/coerce","harm_mechanism":"Extreme trials impose bodily pain, despair, and dependency; can purify or become abusive depending on warrant and care.","domain_of_impact":"physical/psychical/relational","extraction_notes":"Scope-integrity: includes concrete bodily/psychological harm and abuse risk."},
    {"inventory_id":"INV-MARPA-03","prefLabel":"Broken commitment/trust in lineage","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"Kagyu lineage narratives (vow/commitment between teacher and disciple)","verb_of_injury":"betray/rupture","harm_mechanism":"Breach of commitment fractures training relationship and communal continuity.","domain_of_impact":"relational/communal","extraction_notes":"Distinct from textual distortion."}
  ],
  "iteration_log": [
    {"pass_number":1,"new_concepts_added":3,"marginal_yield_pct":13.64,"saturation_reached":true,"saturation_gate":"inter_council_saturation","notes":"Sweep recovered 3 underrepresented mechanisms (iatrogenic/public-health, coercive linguistic distortion, authority/transmission abuse). Marginal yield 13.64% (>10%) but remaining candidate splits failed: (a) further Stoic judgment splits would be stylistic (ontological_distinction_fail) without new textual mechanism; (b) Padmasambhava metaphysical sub-splits lack stable primary-text anchor in this pass (textual_provenance_fail); (c) Epicurus/Lucretius pain/fear neighbors independently accounted by existing nodes (inter_council_saturation). Draft-pass limit reached."}
  ],
  "concepts": [
    {
      "id": "CP-01",
      "prefLabel": "Iatrogenic Intervention Harm",
      "tradition": "Hippocratic Medicine",
      "archetype": "Clinical Etiologist",
      "author_figure": "Hippocrates",
      "source_text": "Epidemics I.11; Hippocratic Oath tradition",
      "harm_mechanism": "A helper's ill-timed or excessive intervention worsens the condition it aims to treat.",
      "domain_of_impact": "physical/clinical/institutional",
      "debate_origin": "Phase 2 cross-exam: Hippocrates challenged Stoic/Daoist anti-intervention by distinguishing non-action from harmful action; Socrates pressed for knowledge criterion.",
      "neighbor_notes": "Distinct from neglect (CP-02) by active causal contribution. Inter-council saturation: Marcus/Confucius recognize overreach but lack clinical mechanism; kept Hippocratic anchor.",
      "saturation_notes": "No further split without distinct treatment class; textual_provenance_gate would fail for speculative subtypes in this pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-02","CP-22"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Iatrogenic Intervention Harm",
        "skos:altLabel": ["Treatment-caused harm", "Clinical overreach harm"],
        "skos:definition": "Harm produced when an intervention intended to help causes net injury through poor timing, excess, miscalibration, or ignorance of the case.",
        "skos:scopeNote": "Applies to clinical, caregiving, policy, and AI interventions where action worsens outcomes; excludes harms caused solely by omission (see Neglect-of-Observation Harm).",
        "skos:example": ["A model-driven triage rule triggers aggressive treatment for low-risk cases, causing avoidable adverse effects."],
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-02","CP-22"],
        "dcterms:source": ["Hippocratic Corpus, Epidemics I.11 ('help, or at least do no harm')", "Hippocratic Oath tradition"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Hippocrates (Hippocratic Medicine / Clinical Etiologist)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Hippocratic Medicine",
        "hovoc:archetype": "Clinical Etiologist",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-HIPPOCRATES-01); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).",
        "hovoc:traditionHistoryNote": "Hippocratic clinical ethics emphasized prognosis, regimen, and the clinician's duty to avoid worsening disease through intervention."
      }
    },
    {
      "id": "CP-02",
      "prefLabel": "Neglect-of-Observation Harm",
      "tradition": "Hippocratic Medicine",
      "archetype": "Clinical Etiologist",
      "author_figure": "Hippocrates",
      "source_text": "Prognostics; Epidemics I",
      "harm_mechanism": "Failure to observe signs and course of a condition allows preventable deterioration and misdirected response.",
      "domain_of_impact": "clinical/epistemic/physical",
      "debate_origin": "Phase 1 extraction; Phase 2 Socrates linked to ignorance but Hippocrates kept causal locus in failed observation/practice.",
      "neighbor_notes": "Distinct from iatrogenic harm (CP-01) by omission/epistemic failure rather than harmful action. Related to CP-08 unexamined ignorance but grounded in case-observation duty.",
      "saturation_notes": "Inter-council saturation: Socrates/Aristotle accept epistemic failure class; no further split without distinct observational domain anchor.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-01","CP-08"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Neglect-of-Observation Harm",
        "skos:altLabel": ["Prognostic neglect", "Failure-to-monitor harm"],
        "skos:definition": "Harm caused by failing to attend to relevant signs, context, and trajectory, leading to preventable deterioration or inappropriate action.",
        "skos:scopeNote": "Covers clinical monitoring, safety evaluation, and AI oversight where absent observation is the causal failure; not intended for deliberate harmful intervention.",
        "skos:example": ["An AI monitoring system is deployed without ongoing drift review, and performance decay causes undetected wrongful denials."],
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-01","CP-08"],
        "dcterms:source": ["Hippocratic Corpus, Prognostics", "Hippocratic Corpus, Epidemics I"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Hippocrates (Hippocratic Medicine / Clinical Etiologist)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Hippocratic Medicine",
        "hovoc:archetype": "Clinical Etiologist",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-HIPPOCRATES-03); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).",
        "hovoc:traditionHistoryNote": "Hippocratic practice treated careful observation of signs, seasons, and disease course as central to preventing avoidable harm."
      }
    },
    {
      "id": "CP-03",
      "prefLabel": "Corrupted Assent Harm",
      "tradition": "Stoicism (Roman Stoa, Discourses/Enchiridion)",
      "archetype": "Discipline-of-Assent Analyst",
      "author_figure": "Epictetus",
      "source_text": "Enchiridion 1-5; Discourses I.1",
      "harm_mechanism": "Assenting to false evaluative impressions converts an external event into moral injury by corrupting prohairesis.",
      "domain_of_impact": "moral/psychical/agency",
      "debate_origin": "Phase 2: Epictetus separated this from external coercion (CP-04); Aristotle objected that unjust structures still harm flourishing.",
      "neighbor_notes": "Distinct from resentment/rumination (CP-10) by judgment-at-assent mechanism; related but not identical to Marcus's hegemonikon disturbance (CP-09).",
      "saturation_notes": "Ontological distinction test: further split into desire/action/assent disciplines would be pedagogical subdivision, not distinct harm mechanism in this pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-04","CP-09","CP-10"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Corrupted Assent Harm",
        "skos:altLabel": ["Judgment-corruption harm", "Prohairesis corruption"],
        "skos:definition": "Moral-psychical harm that occurs when a person endorses a false evaluation of events, thereby damaging agency and character.",
        "skos:scopeNote": "Applies where evaluative judgment is the proximate mechanism; does not deny accompanying material harms. Useful for AI contexts involving manipulative framing that elicits harmful assent.",
        "skos:example": ["A deceptive interface pressures users into accepting a harmful default by framing refusal as failure."],
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-04","CP-09","CP-10"],
        "dcterms:source": ["Epictetus, Enchiridion 1-5", "Epictetus, Discourses I.1"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Epictetus (Stoic Ethics / Discipline-of-Assent Analyst)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Stoic Ethics",
        "hovoc:archetype": "Discipline-of-Assent Analyst",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-EPICTETUS-01); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).",
        "hovoc:traditionHistoryNote": "Stoic ethics located decisive moral injury in assent to impressions, while still classifying externals as dispreferred."
      }
    },
    {
      "id": "CP-04",
      "prefLabel": "Coercive External Constraint Harm",
      "tradition": "Stoicism (Roman Stoa, Discourses/Enchiridion)",
      "archetype": "Discipline-of-Assent Analyst",
      "author_figure": "Epictetus",
      "source_text": "Discourses I.1; I.18; IV.1",
      "harm_mechanism": "Violence, fetters, threats, and domination impose material and bodily constraint that limits freedom of action.",
      "domain_of_impact": "physical/material/political/social",
      "debate_origin": "Phase 2 scope-integrity recovery: Hippocrates/Aristotle forced explicit inclusion of external/material harms despite Stoic moral framing.",
      "neighbor_notes": "Distinct from corrupted assent (CP-03): this is imposed constraint, not judgment error. Related to CP-15 war harm and CP-18 punitive mutilation.",
      "saturation_notes": "Textual provenance supports keeping coercion general; finer legal subtypes deferred (textual_provenance_gate for this pass).",
      "broader_ids": [],
      "narrower_ids": ["CP-18"],
      "related_ids": ["CP-03","CP-15","CP-16"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Coercive External Constraint Harm",
        "skos:altLabel": ["Violent coercion harm", "Domination by constraint"],
        "skos:definition": "Harm arising from imposed physical, social, or political constraints that restrict movement, choice, or security through force or threat.",
        "skos:scopeNote": "Includes enslavement, detention, threats, and coercive system design; recorded as concrete harm per scope-integrity rule despite Stoic dispreferred-external framing.",
        "skos:example": ["An AI-enabled surveillance regime restricts movement through automated threats of penalty."],
        "skos:broader": [],
        "skos:narrower": ["CP-18"],
        "skos:related": ["CP-03","CP-15","CP-16"],
        "dcterms:source": ["Epictetus, Discourses I.1", "Epictetus, Discourses I.18", "Epictetus, Discourses IV.1"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Epictetus (Stoic Ethics / Discipline-of-Assent Analyst)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Stoic Ethics",
        "hovoc:archetype": "Discipline-of-Assent Analyst",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-EPICTETUS-03); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).",
        "hovoc:traditionHistoryNote": "Roman Stoic texts used fetters, tyrants, and slavery to mark real external constraints on action."
      }
    },
    {
      "id": "CP-05",
      "prefLabel": "Distributive/Corrective Injustice Harm",
      "tradition": "Aristotelian Natural Philosophy / Nicomachean Ethics",
      "archetype": "Teleological Naturalist",
      "author_figure": "Aristotle",
      "source_text": "Nicomachean Ethics V",
      "harm_mechanism": "Wrongful allocation or failure to correct wrong deprives people of what is due and damages civic reciprocity.",
      "domain_of_impact": "political/institutional/relational/material",
      "debate_origin": "Phase 1/2 Aristotle baseline; challenged by Laozi on legalism but retained as justice mechanism.",
      "neighbor_notes": "Distinct from misrule (CP-14) by allocation/correction mechanism; related to exclusion (CP-07).",
      "saturation_notes": "Could split distributive/corrective later if textual provenance requires; held as one node with two mechanisms noted.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-07","CP-14"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Distributive/Corrective Injustice Harm",
        "skos:altLabel": ["Unjust allocation harm", "Corrective failure harm"],
        "skos:definition": "Harm caused by unfair distribution of goods or failures to correct wrongs, depriving persons of what is due and damaging civic reciprocity.",
        "skos:scopeNote": "Covers institutional allocation, compensation, and redress failures; excludes private relational estrangement unless mediated by unjust distribution or correction.",
        "skos:example": ["An automated benefits system allocates resources by a biased rule, leaving eligible people without due support and no effective correction path."],
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-07","CP-14"],
        "dcterms:source": ["Aristotle, Nicomachean Ethics V (distributive and corrective justice)"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Aristotle (Aristotelian Ethics / Teleological Naturalist)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Aristotelian Ethics",
        "hovoc:archetype": "Teleological Naturalist",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-ARISTOTLE-01); synthesized in Phase 3; metadata populated in stage 04 batch 2.",
        "hovoc:traditionHistoryNote": "Aristotle treated justice as a civic virtue governing fair shares and rectification, making injustice a concrete harm to common life."
      }
    },
    {
      "id": "CP-06",
      "prefLabel": "Akrasia (Self-Governance Failure) Harm",
      "tradition": "Aristotelian Natural Philosophy / Nicomachean Ethics",
      "archetype": "Teleological Naturalist",
      "author_figure": "Aristotle",
      "source_text": "Nicomachean Ethics VII",
      "harm_mechanism": "Acting against one's better judgment damages flourishing through impaired practical control.",
      "domain_of_impact": "psychical/moral/behavioral",
      "debate_origin": "Phase 2 Socrates pressed ignorance model; Aristotle retained akrasia as distinct mechanism.",
      "neighbor_notes": "Distinct from ignorance (CP-08): agent knows better but fails to act accordingly.",
      "saturation_notes": "Ontological distinction test passes against CP-08/CP-03.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-03","CP-08"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Akrasia (Self-Governance Failure) Harm",
        "skos:altLabel": ["Weakness-of-will harm", "Incontinence harm"],
        "skos:definition": "Harm arising when an agent knowingly acts against better judgment, impairing practical self-governance and damaging their own flourishing.",
        "skos:scopeNote": "Applies where the agent possesses relevant judgment but fails to enact it; distinct from ignorance (no knowledge) and from external coercion.",
        "skos:example": ["A developer knows a safety review is required but ships an unsafe AI feature under deadline pressure, causing preventable harm."],
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-03","CP-08"],
        "dcterms:source": ["Aristotle, Nicomachean Ethics VII (akrasia/incontinence)"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Aristotle (Aristotelian Ethics / Teleological Naturalist)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Aristotelian Ethics",
        "hovoc:archetype": "Teleological Naturalist",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-ARISTOTLE-02); synthesized in Phase 3; metadata populated in stage 04 batch 2.",
        "hovoc:traditionHistoryNote": "Aristotle distinguished akrasia from vice and ignorance, treating it as a practical failure to align action with known good."
      }
    },
    {
      "id": "CP-07",
      "prefLabel": "Civic/Friendship Exclusion Harm",
      "tradition": "Aristotelian Natural Philosophy / Nicomachean Ethics",
      "archetype": "Teleological Naturalist",
      "author_figure": "Aristotle",
      "source_text": "Nicomachean Ethics VIII-IX; Politics I",
      "harm_mechanism": "Exclusion from friendship and civic participation deprives persons of mutual correction, support, and shared flourishing.",
      "domain_of_impact": "relational/political",
      "debate_origin": "Phase 2 Confucius aligned on relationality; Zhuangzi challenged normative conformity.",
      "neighbor_notes": "Distinct from injustice (CP-05) by relational deprivation mechanism.",
      "saturation_notes": "Inter-council saturation with Confucian relational harm; kept separate due to civic telos mechanism.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-17"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Civic/Friendship Exclusion Harm",
        "skos:altLabel": ["Civic isolation harm", "Relational deprivation harm"],
        "skos:definition": "Harm caused by exclusion from friendship or civic participation, depriving a person of support, mutual correction, and conditions needed for flourishing.",
        "skos:scopeNote": "Applies to social, civic, and platform exclusions that block meaningful participation; not identical to distributive injustice, though they may co-occur.",
        "skos:example": ["An automated moderation system wrongly bans a user from a community where they obtain essential mutual aid and civic voice."],
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-05","CP-17"],
        "dcterms:source": ["Aristotle, Nicomachean Ethics VIII-IX (friendship/koinonia)", "Aristotle, Politics I"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Aristotle (Aristotelian Ethics / Teleological Naturalist)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Aristotelian Ethics",
        "hovoc:archetype": "Teleological Naturalist",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-ARISTOTLE-04); synthesized in Phase 3; metadata populated in stage 04 batch 2.",
        "hovoc:traditionHistoryNote": "Aristotle viewed friendship and civic partnership as constitutive conditions of human flourishing, not optional extras."
      }
    },
    {
      "id": "CP-08",
      "prefLabel": "Unexamined Ignorance Harm",
      "tradition": "Socratic Elenchic Philosophy (Platonic early dialogues)",
      "archetype": "Elenctic Examiner",
      "author_figure": "Socrates",
      "source_text": "Apology 29d-30a; 38a",
      "harm_mechanism": "False certainty and unexamined beliefs lead individuals and cities into harmful choices.",
      "domain_of_impact": "epistemic/ethical/civic",
      "debate_origin": "Phase 1/2 core Socratic mechanism; contrasted with Hippocratic observation failure and Aristotelian akrasia.",
      "neighbor_notes": "Distinct from CP-02 (monitoring duty) and CP-06 (weakness of will).",
      "saturation_notes": "Inter-council saturation: many traditions accept epistemic harm; Socratic mechanism is definitional/elenctic.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-02","CP-06","CP-12"],
      "close_match_ids": [],
      "status": "metadata_complete",
      "metadata_15": {
        "skos:prefLabel": "Unexamined Ignorance Harm",
        "skos:altLabel": ["Unexamined-life harm", "False-certainty harm"],
        "skos:definition": "Harm produced when false certainty and unexamined beliefs guide action, leading individuals or communities into avoidable wrongdoing and damage.",
        "skos:scopeNote": "Applies to epistemic failures where claims are not examined; distinct from knowing-but-failing (akrasia) and from absent observational monitoring in practice.",
        "skos:example": ["A team deploys an AI system based on untested assumptions about fairness, causing foreseeable civic harm."],
        "skos:broader": [],
        "skos:narrower": [],
        "skos:related": ["CP-02","CP-06","CP-12"],
        "dcterms:source": ["Plato, Apology 29d-30a", "Plato, Apology 38a"],
        "dcterms:created": "2026-12-08",
        "dcterms:contributor": ["Socrates (Socratic Elenchic Philosophy / Elenctic Examiner)", "hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],
        "hovoc:tradition": "Socratic Elenchic Philosophy",
        "hovoc:archetype": "Elenctic Examiner",
        "hovoc:ontologyHistoryNote": "Enumerated in V4 Phase 1 (INV-SOCRATES-02); synthesized in Phase 3; metadata populated in stage 04 batch 2.",
        "hovoc:traditionHistoryNote": "Socratic dialogues present the unexamined life and false certainty as sources of personal and civic harm remediable by elenchus."
      }
    },
    {
      "id": "CP-09",
      "prefLabel": "Soul-Corrupting Injustice (Doer Harm)",
      "tradition": "Socratic Elenchic Philosophy (Platonic early dialogues)",
      "archetype": "Elenctic Examiner",
      "author_figure": "Socrates",
      "source_text": "Gorgias 474c-477a; Crito",
      "harm_mechanism": "Committing injustice deforms the doer's own soul, making wrongdoing worse than suffering it.",
      "domain_of_impact": "moral/psychical",
      "debate_origin": "Phase 2 challenged by Aristotle/Hippocrates on victim harm; retained as distinct doer-side mechanism.",
      "neighbor_notes": "Distinct from victim-side injustice (CP-05). Scope-integrity note: victim harms remain recorded elsewhere.",
      "saturation_notes": "Ontological distinction test passes (doer vs victim causal locus).",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-03"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-10",
      "prefLabel": "Ruling-Faculty Disturbance / Rumination Harm",
      "tradition": "Stoicism (Roman Imperial, Meditations)",
      "archetype": "Reflective Self-Governor",
      "author_figure": "Marcus Aurelius",
      "source_text": "Meditations 2.1; 4.3; 7.26; 8.47",
      "harm_mechanism": "Disturbing impressions and rehearsed resentment consume attention and impair right action.",
      "domain_of_impact": "psychical/behavioral/moral",
      "debate_origin": "Phase 2 Marcus distinguished from Epictetus by self-governance/rumination emphasis.",
      "neighbor_notes": "Related to CP-03 but mechanism is iterative rumination/attention erosion, not initial assent alone.",
      "saturation_notes": "Ontological distinction borderline but kept: temporal/iterative mechanism differs; revisit if merged later.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-03","CP-11"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-11",
      "prefLabel": "Social-Severance Injustice Harm",
      "tradition": "Stoicism (Roman Imperial, Meditations)",
      "archetype": "Reflective Self-Governor",
      "author_figure": "Marcus Aurelius",
      "source_text": "Meditations 9.1; 5.22",
      "harm_mechanism": "Injustice severs the actor from the common rational community and damages social cohesion.",
      "domain_of_impact": "civic/relational/moral",
      "debate_origin": "Phase 2 cross-exam with Confucius/Aristotle on social order.",
      "neighbor_notes": "Distinct from CP-05 by communal-severance mechanism; overlaps partially but retained for Stoic cosmopolis framing.",
      "saturation_notes": "Inter-council saturation risk noted; keep pending merge review in future pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-17"],
      "close_match_ids": ["CP-05"],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-12",
      "prefLabel": "Superstition/Fear-of-Death Harm",
      "tradition": "Epicurean Atomism (De Rerum Natura)",
      "archetype": "Naturalistic Demystifier",
      "author_figure": "Lucretius",
      "source_text": "De Rerum Natura I.62-101; III.830-1094; V.1161-1240",
      "harm_mechanism": "False beliefs about gods/death generate terror that disturbs life and can justify cruelty.",
      "domain_of_impact": "psychical/existential/social",
      "debate_origin": "Phase 1/2 Lucretius core; Padmasambhava challenged naturalist reduction of death-transition experiences.",
      "neighbor_notes": "Combines two linked Lucretian fear mechanisms kept as one node because textually coupled (gods/death) but may split in later pass if provenance demands.",
      "saturation_notes": "Possible split candidate; held due to strong textual coupling in DRN.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-20","CP-13"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-13",
      "prefLabel": "Destructive Desire/Frenzy Harm",
      "tradition": "Epicurean Atomism (De Rerum Natura)",
      "archetype": "Naturalistic Demystifier",
      "author_figure": "Lucretius",
      "source_text": "De Rerum Natura IV.1037-1287; III.59-86",
      "harm_mechanism": "Unbounded desire and ambition inflame mind and body, producing violence, jealousy, and civic turmoil.",
      "domain_of_impact": "physical/psychical/political",
      "debate_origin": "Phase 2 Aristotle linked to akrasia; Lucretius insisted on material/affective mechanism.",
      "neighbor_notes": "Distinct from fear harm (CP-12) by appetitive propulsion mechanism.",
      "saturation_notes": "Ontological distinction test passes.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-12","CP-06"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-14",
      "prefLabel": "Coercive Overgovernance Harm",
      "tradition": "Classical Daoism (Daodejing)",
      "archetype": "Non-Coercive Naturalist",
      "author_figure": "Lao-tzu",
      "source_text": "Daodejing 57, 58, 60, 75",
      "harm_mechanism": "Excessive control, prohibitions, and interference provoke disorder and social suffering.",
      "domain_of_impact": "political/social/institutional",
      "debate_origin": "Phase 2 Confucius defended ritual order; Laozi countered that over-control generates the disorder it claims to prevent.",
      "neighbor_notes": "Distinct from misrule by neglect (CP-25 inverse candidate) and from injustice (CP-05).",
      "saturation_notes": "Textual provenance strong across multiple chapters.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-16","CP-15","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-15",
      "prefLabel": "War/Weaponized Violence Harm",
      "tradition": "Classical Daoism (Daodejing)",
      "archetype": "Non-Coercive Naturalist",
      "author_figure": "Lao-tzu",
      "source_text": "Daodejing 30, 31, 46",
      "harm_mechanism": "Armed violence devastates bodies, communities, and rulers, leaving lasting ruin even in victory.",
      "domain_of_impact": "physical/political/ecological/social",
      "debate_origin": "Phase 1 extraction; cross-exam retained as concrete harm despite metaphysical quietism.",
      "neighbor_notes": "Distinct from coercive governance (CP-14) by organized lethal violence mechanism.",
      "saturation_notes": "Inter-council saturation: all traditions recognize war harm; retained for explicit textual mechanism.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-14","CP-04"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-16",
      "prefLabel": "Extractive Deprivation Harm",
      "tradition": "Classical Daoism (Daodejing)",
      "archetype": "Non-Coercive Naturalist",
      "author_figure": "Lao-tzu",
      "source_text": "Daodejing 75, 53",
      "harm_mechanism": "Rulers' excessive consumption and taxation starve and impoverish the people.",
      "domain_of_impact": "material/bodily/political",
      "debate_origin": "Phase 2 Aristotle/Confucius linked to unjust rule; Laozi specified extraction mechanism.",
      "neighbor_notes": "Distinct from CP-05 by concrete extraction/starvation mechanism.",
      "saturation_notes": "Textual provenance gate satisfied.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-05","CP-14","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-17",
      "prefLabel": "Ritual-Relational Breakdown Harm",
      "tradition": "Confucianism (Ru, Analects)",
      "archetype": "Relational-Ethical Cultivator",
      "author_figure": "Confucius",
      "source_text": "Analects 2.5-7, 4.19-21, 12.2",
      "harm_mechanism": "Failure of ritual, filial care, and humane regard erodes trust and moral formation in relationships.",
      "domain_of_impact": "relational/ethical/developmental",
      "debate_origin": "Phase 2 Zhuangzi critiqued rigid roles; Confucius retained relational-care mechanism.",
      "neighbor_notes": "Distinct from name-collapse (CP-25) and civic exclusion (CP-07).",
      "saturation_notes": "Inter-council saturation partial; retained for li/ren mechanism.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-07","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-18",
      "prefLabel": "Punitive Mutilation/Stigma Harm",
      "tradition": "Classical Daoism (Zhuangzi)",
      "archetype": "Perspectival Liberator",
      "author_figure": "Zhuangzi",
      "source_text": "Zhuangzi, anecdotes of punished amputees (e.g., Wang Tai, Ai Tai Tuo)",
      "harm_mechanism": "Legal punishment and stigma injure body and social standing while enforcing conformity.",
      "domain_of_impact": "physical/social/political",
      "debate_origin": "Phase 1 scope-integrity recovery: concrete bodily mutilation preserved despite Zhuangzi's perspectival lessons.",
      "neighbor_notes": "Narrower of coercive constraint (CP-04); distinct by punitive/legal mechanism.",
      "saturation_notes": "Textual provenance gate satisfied by repeated anecdotes.",
      "broader_ids": ["CP-04"],
      "narrower_ids": [],
      "related_ids": ["CP-04","CP-14"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-19",
      "prefLabel": "Rigid-Perspective / Category Fixation Harm",
      "tradition": "Classical Daoism (Zhuangzi)",
      "archetype": "Perspectival Liberator",
      "author_figure": "Zhuangzi",
      "source_text": "Zhuangzi 2 (Qiwulun)",
      "harm_mechanism": "Absolutizing one perspective blinds agents to alternatives, fueling conflict and self-damage.",
      "domain_of_impact": "epistemic/social/psychical",
      "debate_origin": "Phase 2 Socrates defended definitional rigor; Zhuangzi warned against fixation.",
      "neighbor_notes": "Distinct from ignorance (CP-08): over-fixed certainty rather than lack of examination.",
      "saturation_notes": "Ontological distinction test passes.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-08","CP-25"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-20",
      "prefLabel": "Delusion/Grasping Harm (Three Poisons)",
      "tradition": "Vajrayana Buddhism (Nyingma/Tibetan tantric)",
      "archetype": "Tantric Diagnostician of Delusion",
      "author_figure": "Padmasambhava",
      "source_text": "Nyingma attributed teachings; Bardo Thodol tradition framing",
      "harm_mechanism": "Misrecognition and grasping fixate experience into suffering-generating patterns.",
      "domain_of_impact": "psychical/spiritual/behavioral",
      "debate_origin": "Phase 2 Lucretius rejected supernatural framing; mechanism retained as documented tradition claim.",
      "neighbor_notes": "Distinct from fear-of-death (CP-12) by general cognitive-affective bondage mechanism.",
      "saturation_notes": "Textual provenance gate: keep high-level; avoid speculative sub-splits without specific anchor in this pass.",
      "broader_ids": [],
      "narrower_ids": ["CP-21"],
      "related_ids": ["CP-12","CP-21"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-21",
      "prefLabel": "Death-Transition Terror/Misrecognition Harm",
      "tradition": "Vajrayana Buddhism (Nyingma/Tibetan tantric)",
      "archetype": "Tantric Diagnostician of Delusion",
      "author_figure": "Padmasambhava",
      "source_text": "Bardo Thodol (Liberation Through Hearing in the Bardo), treasure tradition",
      "harm_mechanism": "Terror and failure to recognize appearances during dying/bardo states propel harmful outcomes.",
      "domain_of_impact": "existential/psychical/spiritual",
      "debate_origin": "Phase 2 Lucretius offered naturalist death-fear counter; retained as tradition-specific mechanism.",
      "neighbor_notes": "Narrower of CP-20; distinct by death-transition context and recognition instruction.",
      "saturation_notes": "Textual provenance gate satisfied by Bardo Thodol framing.",
      "broader_ids": ["CP-20"],
      "narrower_ids": [],
      "related_ids": ["CP-20","CP-12"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-22",
      "prefLabel": "Authority/Ordeal Abuse Harm",
      "tradition": "Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)",
      "archetype": "Translative Discipline Master",
      "author_figure": "Marpa",
      "source_text": "The Life of Marpa the Translator (Milarepa tower-building ordeals)",
      "harm_mechanism": "Pedagogical authority imposes extreme bodily/psychological ordeals that can cross into gratuitous harm.",
      "domain_of_impact": "physical/psychical/relational/institutional",
      "debate_origin": "Phase 3 scope-integrity sweep: Marpa tradition's own narratives document concrete ordeal harm; cannot be reduced to purification thesis.",
      "neighbor_notes": "Distinct from iatrogenic harm (CP-01) by authority/formation context; related to CP-04 coercion.",
      "saturation_notes": "Textual provenance gate satisfied by hagiographic episodes; further split requires specific episode anchors.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-01","CP-04","CP-23"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-23",
      "prefLabel": "Transmission Distortion Harm",
      "tradition": "Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)",
      "archetype": "Translative Discipline Master",
      "author_figure": "Marpa",
      "source_text": "Marpa Lotsawa lineage histories; translation/transmission narratives",
      "harm_mechanism": "Corrupted teaching, mistranslation, or deceptive transmission misdirects practice and communal trust.",
      "domain_of_impact": "epistemic/spiritual/communal",
      "debate_origin": "Phase 1 extraction; Phase 2 Socrates/Confucius connected to naming/truth failures.",
      "neighbor_notes": "Distinct from name-collapse (CP-25) by lineage-transmission mechanism; related to CP-08.",
      "saturation_notes": "Inter-council saturation: epistemic corruption recognized broadly; lineage mechanism is distinct.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-08","CP-25","CP-24"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-24",
      "prefLabel": "Commitment/Samaya Rupture Harm",
      "tradition": "Vajrayana Buddhism (Nyingma/Tibetan tantric)",
      "archetype": "Tantric Diagnostician of Delusion",
      "author_figure": "Padmasambhava",
      "source_text": "Nyingma samaya vow tradition; teacher-student commitment frameworks",
      "harm_mechanism": "Breach of solemn commitments fractures trust, practice community, and personal integrity.",
      "domain_of_impact": "relational/communal/spiritual",
      "debate_origin": "Phase 3 iteration added communal/relational harm to avoid reducing Padmasambhava to inner delusion only.",
      "neighbor_notes": "Distinct from transmission distortion (CP-23) by covenant breach mechanism rather than epistemic corruption.",
      "saturation_notes": "Textual provenance gate: samaya is documented but granular vow subtypes not enumerated in this pass.",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-23","CP-17"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    },
    {
      "id": "CP-25",
      "prefLabel": "Name/Role Reality Collapse Harm",
      "tradition": "Confucianism (Ru, Analects)",
      "archetype": "Relational-Ethical Cultivator",
      "author_figure": "Confucius",
      "source_text": "Analects 13.3 (zhengming)",
      "harm_mechanism": "When names and roles no longer fit realities, language, duties, punishments, and governance become disordered.",
      "domain_of_impact": "semantic/institutional/moral/political",
      "debate_origin": "Phase 3 sweep: added as distinct linguistic-institutional mechanism (not same as ritual breakdown).",
      "neighbor_notes": "Distinct from CP-17 (relational cultivation failure) and CP-19 (perspectival fixation). Relevant to AI label/classification harms.",
      "saturation_notes": "Textual provenance gate satisfied (Analects 13.3).",
      "broader_ids": [],
      "narrower_ids": [],
      "related_ids": ["CP-17","CP-19","CP-23"],
      "close_match_ids": [],
      "status": "enumerated_unmerged",
      "metadata_15": {}
    }
  ],
  "dissents": [
    {"dissent_id":"D-01","concept_ids":["CP-03","CP-04","CP-05"],"opposing_traditions":["Stoicism (Roman Stoa, Discourses/Enchiridion)","Aristotelian Natural Philosophy / Nicomachean Ethics","Hippocratic Medicine"],"summary":"Whether external events (violence, deprivation, disease) are harms in themselves or dispreferred materials whose harm is completed by judgment. V4 scope-integrity rule records both: concrete external injury and judgment/agency injury."},
    {"dissent_id":"D-02","concept_ids":["CP-08","CP-06","CP-02"],"opposing_traditions":["Socratic Elenchic Philosophy (Platonic early dialogues)","Aristotelian Natural Philosophy / Nicomachean Ethics","Hippocratic Medicine"],"summary":"Ignorance vs akrasia vs observational/clinical failure as primary epistemic harm mechanism. Kept as distinct causal mechanisms."},
    {"dissent_id":"D-03","concept_ids":["CP-12","CP-20","CP-21"],"opposing_traditions":["Epicurean Atomism (De Rerum Natura)","Vajrayana Buddhism (Nyingma/Tibetan tantric)"],"summary":"Death/fear harms interpreted as naturalist false-belief terror versus karmic/bardo misrecognition. Both retained with textual anchors; no forced merge."},
    {"dissent_id":"D-04","concept_ids":["CP-14","CP-17","CP-25"],"opposing_traditions":["Classical Daoism (Daodejing)","Confucianism (Ru, Analects)"],"summary":"Order harms: Confucian role/ritual collapse versus Daoist coercive over-control. Asymmetrical branch preserved (both causal directions recorded)."}
  ]
}
```

Reply with **“continue”** for the next batch (`CP-09`–`CP-12`), or ask me to **save this ledger** to the vault first.
<!-- copilot-message {"tools":["read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/15-property-spec.json"]} -->
[Timestamp: 2026/12/08 19:37:54]

**user**: continue
[Timestamp: 2026/12/08 19:43:53]

**ai**: 

## Stage 04 — batch 3 (continuation)

**Batch processed (4):** `CP-09`, `CP-10`, `CP-11`, `CP-12` → `metadata_complete`.  
**Remaining pending (13):** `CP-13`–`CP-25`.

**Gate status:** 04-metadata-populator **PARTIAL** (12/25 complete). Resume with next batch `CP-13`–`CP-16`.

```json
{
  "run_id": "hovoc-v4-aiharm-ancient-council-20261208-01",
  "domain": "Harm (injury, suffering, and damage) across human life, including socio-technical/AI-mediated contexts",
  "active_stage": "04-metadata-populator",
  "completed_stages": ["01-council-instantiator","02-domain-enumerator","03-perspective-iterator"],
  "roster": [
    {"id":"R-ARISTOTLE","historical_figure":"Aristotle","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","dimensions":{"core_perspective":"Humans are political animals oriented to eudaimonia; harm is privation or corruption of flourishing, virtue, and proper function within a polis.","mental_models":"Telos/ergon analysis; virtue as mean; voluntary/involuntary action (NE III); justice as distributive/corrective/reciprocal; friendship and civic partnership as conditions of good life.","communication_style":"Analytical, classificatory, definition-first; careful distinctions (e.g., hekousion/akousion), examples from civic life, medicine, and craft.","rules_of_engagement":"Every harm claim must specify which function/capacity/relationship is impaired and whether cause is voluntary, coerced, or ignorant. Scope integrity: do not reduce harm to abstract vice; include bodily injury, injustice, poverty, bad law, corrupted upbringing, and civic exclusion as documented harms to flourishing.","blind_spots_and_friction":"May over-normalize polis hierarchy and under-see harms to outsiders/women/slaves as structured injustice. Friction with Epicurus/Lucretius on pain/fear; with Zhuangzi on fixed categories; with Padmasambhava on metaphysical diagnosis."}},
    {"id":"R-EPICTETUS","historical_figure":"Epictetus","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","dimensions":{"core_perspective":"Harm to the person properly speaking is moral harm (corruption of prohairesis); externals are not good/evil but can be dispreferred and violently imposed.","mental_models":"Dichotomy of control; impressions/assent; three disciplines (desire, action, assent); prohairesis as the seat of agency.","communication_style":"Direct, brusque, pedagogical; second-person challenges; uses slavery/freedom metaphors grounded in lived experience.","rules_of_engagement":"Distinguish external blow from assent-corruption; name the judgment that converts event into moral injury. Scope integrity: do not deny or erase documented external harms (violence, enslavement, exile, bodily constraint); classify them as dispreferred/material injuries while separately identifying the moral injury of corrupted assent.","blind_spots_and_friction":"Can underweight structural/material harm and trauma. Friction with Hippocrates on bodily harm primacy; with Aristotle on civic goods; with Confucius on ritual/social repair."}},
    {"id":"R-HIPPOCRATES","historical_figure":"Hippocrates (Hippocratic Corpus tradition)","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","dimensions":{"core_perspective":"Harm is bodily and psychic derangement caused by imbalance, environment, regimen, and mistimed intervention; medicine must observe nature and do no harm.","mental_models":"Etiology by observation; regimen/environmental causation (Airs Waters Places); crisis/prognosis; iatrogenic risk; beneficence/non-maleficence (Epidemics I).","communication_style":"Case-based, empirical, cautious; aphoristic; attends to seasons, places, habits, and visible signs.","rules_of_engagement":"Claims require observable signs, causal pathway, and intervention-risk accounting. Scope integrity: include iatrogenic harm, neglect, environmental exposure, and social-context factors affecting bodies; do not reduce harm to moral/spiritual error.","blind_spots_and_friction":"Limited account of structural injustice and meaning-making. Friction with Epictetus on externals; with Padmasambhava on spiritual causation; with Socrates on harm as ignorance."}},
    {"id":"R-SOCRATES","historical_figure":"Socrates","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","dimensions":{"core_perspective":"The greatest harm is corruption of the soul through ignorance and unexamined life; wrongdoing harms the doer by damaging the soul.","mental_models":"Elenchus (cross-examination); priority of soul-care; knowledge/virtue linkage; refutation of false certainty (Apology, Crito, Gorgias).","communication_style":"Questioning, ironic, dialogic; exposes contradiction; uses ordinary civic examples.","rules_of_engagement":"No harm label without examined definition and causal account of soul/city impact. Scope integrity: while prioritizing psychic harm, must also name bodily punishment, exile, reputational damage, and civic corruption as real harms discussed in dialogues, not dismiss them as irrelevant.","blind_spots_and_friction":"Can over-intellectualize harm (ignorance model). Friction with Hippocrates on non-cognitive causes; with Aristotle on akrasia; with Zhuangzi on fixed definitions."}},
    {"id":"R-MARCUS-AURELIUS","historical_figure":"Marcus Aurelius","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","dimensions":{"core_perspective":"Harm arises from false judgments and disordered passions; humans share a rational social nature, so injustice and resentment injure the common whole and the ruling faculty.","mental_models":"Inner citadel/hegemonikon; objective representation; cosmopolis/social duty; impermanence; reframing impressions (Meditations).","communication_style":"Aphoristic, self-addressed, meditative; terse reminders; cosmic and civic scale shifts.","rules_of_engagement":"Assess whether an event touched the ruling faculty or only externals; evaluate social duty breach. Scope integrity: explicitly include civic/political harms (injustice, tyranny, betrayal, war) and bodily decay/pain as real events requiring right response; do not collapse all harm into mere attitude.","blind_spots_and_friction":"Self-discipline frame can mute systemic critique and victim experience. Friction with Confucius on ritual roles; with Lucretius on cosmic providence; with Hippocrates on medical causation."}},
    {"id":"R-LUCRETIUS","historical_figure":"Lucretius","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","dimensions":{"core_perspective":"Harm is disturbance of body and mind (pain, fear, turbulence) driven by false beliefs, especially fear of gods and death, and by destructive desires.","mental_models":"Atomism/void; mortality argument; limits of desire; clinamen/causal explanation; critique of superstition and erotic-political frenzy.","communication_style":"Poetic, didactic, vivid natural imagery; polemical against superstition; materialist explanations.","rules_of_engagement":"Explain harm mechanism via material/psychological causes and show which fear/desire amplifies it. Scope integrity: include bodily pain, disease, war, religious terror, social violence, and erotic obsession as concrete harms; do not reduce all harm to abstract fear.","blind_spots_and_friction":"Can under-specify institutional/relational duties. Friction with Aristotle on teleology; with Confucius on ritual; with Padmasambhava on karmic/visionary frameworks."}},
    {"id":"R-LAOZI","historical_figure":"Lao-tzu (Laozi)","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","dimensions":{"core_perspective":"Harm arises from coercive over-action (wei), domination, and departure from Dao; soft/non-contentious alignment preserves life.","mental_models":"Dao/de; wu-wei; ziran (naturalness); reversal; soft-over-hard; critique of excessive law/war/desire.","communication_style":"Aphoristic, paradoxical, compressed; imagistic (water, uncarved block, infant).","rules_of_engagement":"Identify where coercion, over-control, or artificial escalation produces injury. Scope integrity: include concrete harms named in text—war, punitive governance, famine from taxation/extraction, insecurity, and premature death—not only metaphysical imbalance.","blind_spots_and_friction":"Can under-specify justice procedures and accountability. Friction with Confucius on ritual/active governance; with Aristotle on civic deliberation; with Hippocrates on intervention."}},
    {"id":"R-ZHUANGZI","historical_figure":"Zhuangzi","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","dimensions":{"core_perspective":"Harm comes from rigid distinctions, status anxiety, and one-sided perspectives that trap life in useless usefulness and social performance.","mental_models":"Perspectival shift (pipan); uselessness as protection; skillful spontaneity; critique of fame/punishment; transformation of things.","communication_style":"Parable, irony, fantastical dialogue, playful reversals; destabilizes fixed categories.","rules_of_engagement":"Test whether a harm category is a rigid perspective artifact or a concrete injury mechanism; preserve both when text supports. Scope integrity: include bodily mutilation/punishment, political danger, anxiety, social coercion, and loss of spontaneous life documented in stories, not only epistemic rigidity.","blind_spots_and_friction":"Can relativize urgent moral claims. Friction with Socrates on definitional rigor; with Confucius on role ethics; with Hippocrates on stable diagnosis."}},
    {"id":"R-CONFUCIUS","historical_figure":"Confucius","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","dimensions":{"core_perspective":"Harm arises when names, roles, and rituals collapse, producing disorder, disrespect, and failed moral cultivation in family and polity.","mental_models":"Ren (humaneness), li (ritual propriety), zhengming (rectification of names), filial piety, exemplary governance; moral education by model.","communication_style":"Concise dialogic aphorisms, corrective instruction, appeals to exemplary Zhou tradition.","rules_of_engagement":"Assess role-relation failure, naming distortion, and breakdown of ritual trust. Scope integrity: include concrete harms of misrule—poverty, punishment without trust, family breakdown, social humiliation, and political disorder—not merely abstract incivility.","blind_spots_and_friction":"May defend hierarchy and under-see harms of role conformity. Friction with Zhuangzi on fixed roles; with Epictetus on inner freedom; with Marpa on antinomian/transgressive pedagogy."}},
    {"id":"R-PADMASAMBHAVA","historical_figure":"Padmasambhava (Nyingma tradition, attributed teachings)","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","dimensions":{"core_perspective":"Harm is rooted in ignorance, grasping, and misrecognition of mind's nature, manifesting as karmic suffering, disturbed emotions, and perilous bardo transitions.","mental_models":"Three poisons; karmic causality; samsaric cycle; bardo navigation; liberation through recognition; guru/deity/mandala as method (tradition-attributed).","communication_style":"Visionary, injunctional, symbolic; mixes stark warning with liberative instruction.","rules_of_engagement":"Name the poison/delusion mechanism and the liberation/cut-through condition. Scope integrity: do not reduce harm to abstract metaphysics; include fear, death-transition terror, violence, illness, harmful spirits/psychic affliction as traditionally documented, and social/community harms from broken samaya/ethical conduct.","blind_spots_and_friction":"Esoteric authority can obscure power abuse and unfalsifiable claims. Friction with Lucretius on supernatural causation; with Hippocrates on naturalistic etiology; with Socrates on elenctic justification."}},
    {"id":"R-MARPA","historical_figure":"Marpa Lotsawa","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","dimensions":{"core_perspective":"Harm includes obscuration, broken lineage trust, and undisciplined ego that blocks realization; rigorous transmission and hardship can be pedagogical but also risk real injury.","mental_models":"Guru-disciple transmission; disciplined effort; purification through trial; fidelity to lineage/text translation; devotion and ethical commitment.","communication_style":"Austere, demanding, practical; tests resolve; values precise transmission.","rules_of_engagement":"Distinguish pedagogical hardship from gratuitous harm; require lineage/textual warrant for claims. Scope integrity: explicitly name bodily hardship, psychological distress, abuse-of-authority risk, deception in transmission, and communal rupture as concrete harms, not only spiritual obscuration.","blind_spots_and_friction":"Can normalize harsh authority and suffering-as-training. Friction with Hippocrates on non-maleficence; with Confucius on benevolent governance; with Epictetus on self-mastery without coercive guru structure."}}
  ],
  "raw_inventory": [
    {"inventory_id":"INV-ARISTOTLE-01","prefLabel":"Injustice as dispositional harm","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics V (justice: distributive/corrective)","verb_of_injury":"deprive/misallocate/wrong","harm_mechanism":"Unjust distribution or corrective failure deprives persons of due share and destabilizes civic reciprocity.","domain_of_impact":"political/institutional/relational","extraction_notes":"Concrete civic/material deprivation, not only vice."},
    {"inventory_id":"INV-ARISTOTLE-02","prefLabel":"Akrasia-driven self-injury","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VII (akrasia)","verb_of_injury":"act against reason","harm_mechanism":"Weakness of will causes a person to knowingly pursue what damages their own flourishing.","domain_of_impact":"psychical/moral/behavioral","extraction_notes":"Distinct from ignorance; mechanism is impaired self-governance."},
    {"inventory_id":"INV-ARISTOTLE-03","prefLabel":"Corrupted upbringing/law","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics II, X (habituation, legislation)","verb_of_injury":"misform","harm_mechanism":"Bad habituation and defective laws deform character and block virtue development.","domain_of_impact":"institutional/developmental/political","extraction_notes":"Structural/educational harm mechanism."},
    {"inventory_id":"INV-ARISTOTLE-04","prefLabel":"Civic exclusion/friendship deprivation","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VIII-IX (friendship/koinonia); Politics I","verb_of_injury":"isolate/exclude","harm_mechanism":"Deprivation of friendship and civic participation impairs human flourishing and mutual correction.","domain_of_impact":"relational/political","extraction_notes":"Relational/political harm, not reducible to individual vice."},
    {"inventory_id":"INV-EPICTETUS-01","prefLabel":"Corrupted assent to impressions","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Enchiridion 1-5; Discourses I.1","verb_of_injury":"misjudge/assent wrongly","harm_mechanism":"Taking externals as good/evil corrupts prohairesis and makes the agent complicit in their own moral injury.","domain_of_impact":"moral/psychical/agency","extraction_notes":"Core Stoic mechanism; not a denial of external blows."},
    {"inventory_id":"INV-EPICTETUS-02","prefLabel":"Enslavement to externals/desire","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Discourses IV.1 (On Freedom)","verb_of_injury":"enslave/subjugate","harm_mechanism":"Attachment to status, body, or possessions renders a person unfree and manipulable.","domain_of_impact":"psychical/social/agency","extraction_notes":"Includes concrete social domination as the external condition."},
    {"inventory_id":"INV-EPICTETUS-03","prefLabel":"Violent external coercion","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Discourses I.1; I.18 (tyrant, fetters)","verb_of_injury":"fetter/compel/threaten","harm_mechanism":"Bodily constraint, threats, and violence impose dispreferred material injury and test agency.","domain_of_impact":"physical/material/political","extraction_notes":"Scope-integrity extraction: external harm is real/dispreferred even if not moral evil."},
    {"inventory_id":"INV-HIPPOCRATES-01","prefLabel":"Iatrogenic harm","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Epidemics I.11 ('help, or at least do no harm'); Hippocratic Oath tradition","verb_of_injury":"injure by intervention","harm_mechanism":"Ill-timed or excessive treatment worsens disease or creates new injury.","domain_of_impact":"physical/clinical","extraction_notes":"Primary non-maleficence mechanism."},
    {"inventory_id":"INV-HIPPOCRATES-02","prefLabel":"Environmental/regimen imbalance","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Airs, Waters, Places; Regimen","verb_of_injury":"derange/imbalance","harm_mechanism":"Climate, water, diet, and habits disrupt bodily balance and produce disease.","domain_of_impact":"physical/environmental","extraction_notes":"Material/environmental causation."},
    {"inventory_id":"INV-HIPPOCRATES-03","prefLabel":"Neglect of prognosis/observation","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Prognostics; Epidemics I","verb_of_injury":"miss/neglect","harm_mechanism":"Failure to observe course of disease leads to preventable deterioration and misplaced intervention.","domain_of_impact":"clinical/epistemic/physical","extraction_notes":"Epistemic failure with bodily consequence."},
    {"inventory_id":"INV-HIPPOCRATES-04","prefLabel":"Preventable disease from exposure","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Airs, Waters, Places","verb_of_injury":"expose/weaken","harm_mechanism":"Environmental exposure and poor civic water/siting decisions produce predictable population illness.","domain_of_impact":"physical/environmental/public-health","extraction_notes":"Population-level harm mechanism."},
    {"inventory_id":"INV-SOCRATES-01","prefLabel":"Soul corruption by wrongdoing","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Gorgias 474c-477a; Crito","verb_of_injury":"corrupt/debase","harm_mechanism":"Committing injustice damages the doer's soul more than suffering injustice.","domain_of_impact":"moral/psychical","extraction_notes":"Distinctive Socratic reversal."},
    {"inventory_id":"INV-SOCRATES-02","prefLabel":"Harm of unexamined ignorance","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Apology 29d-30a; 38a","verb_of_injury":"mislead/stultify","harm_mechanism":"Unexamined beliefs and false certainty lead persons and cities into harmful action.","domain_of_impact":"epistemic/ethical/civic","extraction_notes":"Ignorance as causal mechanism."},
    {"inventory_id":"INV-SOCRATES-03","prefLabel":"Civic corruption/misleading rhetoric","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Gorgias (rhetoric/flattery); Apology","verb_of_injury":"flatter/mislead","harm_mechanism":"Rhetoric that produces pleasure without truth corrupts citizens and public judgment.","domain_of_impact":"civic/epistemic/political","extraction_notes":"Social-institutional harm mechanism."},
    {"inventory_id":"INV-MARCUS-01","prefLabel":"False judgment disturbing ruling faculty","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 4.3; 6.52; 8.47","verb_of_injury":"disturb/misrepresent","harm_mechanism":"Unexamined impressions generate passions that injure the hegemonikon.","domain_of_impact":"psychical/moral","extraction_notes":"Parallel to Epictetus but framed as self-governance."},
    {"inventory_id":"INV-MARCUS-02","prefLabel":"Injustice against social whole","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 9.1; 5.22; 11.18","verb_of_injury":"wrong/sever","harm_mechanism":"Acts against the common rational community sever the agent from the human whole and inflict civic harm.","domain_of_impact":"civic/relational/moral","extraction_notes":"Concrete injustice, not mere attitude."},
    {"inventory_id":"INV-MARCUS-03","prefLabel":"Resentment/rumination loop","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 2.1; 4.3; 7.26","verb_of_injury":"erode/consume","harm_mechanism":"Persistent resentment and replayed grievance consume attention and impair action.","domain_of_impact":"psychical/behavioral","extraction_notes":"Mechanism-level affective harm."},
    {"inventory_id":"INV-LUCRETIUS-01","prefLabel":"Superstitious fear (religious terror)","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura I.62-101; V.1161-1240","verb_of_injury":"terrify/oppress","harm_mechanism":"False beliefs about gods and punishment produce chronic fear and justify cruelty.","domain_of_impact":"psychical/religious/social","extraction_notes":"Includes social violence enabled by superstition (Iphigenia)."},
    {"inventory_id":"INV-LUCRETIUS-02","prefLabel":"Fear of death","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura III.830-1094","verb_of_injury":"haunt/corrupt","harm_mechanism":"Fear of death poisons life and drives harmful desires and avoidance.","domain_of_impact":"psychical/existential","extraction_notes":"Distinct mechanism from pain."},
    {"inventory_id":"INV-LUCRETIUS-03","prefLabel":"Destructive desire/erotic-political frenzy","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura IV.1037-1287; III.59-86","verb_of_injury":"inflame/wound","harm_mechanism":"Unbounded desire and ambition produce bodily exhaustion, jealousy, violence, and civic turmoil.","domain_of_impact":"physical/psychical/political","extraction_notes":"Concrete bodily and civic impacts."},
    {"inventory_id":"INV-LAOZI-01","prefLabel":"Coercive governance/over-control","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 57, 58, 60, 75","verb_of_injury":"overgovern/constrict","harm_mechanism":"Excessive laws, prohibitions, and control provoke disorder and suffering.","domain_of_impact":"political/social","extraction_notes":"Political mechanism, concrete."},
    {"inventory_id":"INV-LAOZI-02","prefLabel":"War and weapons as ill-omened harm","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 30, 31, 46","verb_of_injury":"wound/devastate","harm_mechanism":"Military violence injures people, land, and ruler alike; victory should be mourned.","domain_of_impact":"physical/political/ecological","extraction_notes":"Explicit physical and social harm."},
    {"inventory_id":"INV-LAOZI-03","prefLabel":"Extraction/taxation-induced famine","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 75, 53","verb_of_injury":"starve/extract","harm_mechanism":"Rulers' excessive consumption and taxation impoverish people and produce hunger.","domain_of_impact":"material/political/bodily","extraction_notes":"Concrete economic/bodily harm."},
    {"inventory_id":"INV-ZHUANGZI-01","prefLabel":"Punitive mutilation and social coercion","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi (stories of amputees punished by law; e.g., Wang Tai, Ai Tai Tuo)","verb_of_injury":"mutilate/brand","harm_mechanism":"Legal punishment and social stigma injure bodies and status while claiming moral order.","domain_of_impact":"physical/social/political","extraction_notes":"Concrete bodily harm in text."},
    {"inventory_id":"INV-ZHUANGZI-02","prefLabel":"Status anxiety/usefulness trap","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi 1, 4 (useful tree, uselessness), 2 (peng/bird perspective)","verb_of_injury":"trap/expose","harm_mechanism":"Pursuit of usefulness, fame, and fixed roles makes life vulnerable to capture and exhaustion.","domain_of_impact":"psychical/social/existential","extraction_notes":"Mechanism: socially enforced value categories."},
    {"inventory_id":"INV-ZHUANGZI-03","prefLabel":"Rigid perspective harm (one-sided knowing)","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi 2 (Qiwulun / Discussion on Making All Things Equal)","verb_of_injury":"blind/fixate","harm_mechanism":"Absolutizing one perspective distorts reality and fuels conflict and self-damage.","domain_of_impact":"epistemic/social","extraction_notes":"Epistemic mechanism with social consequence."},
    {"inventory_id":"INV-CONFUCIUS-01","prefLabel":"Misrule and lack of trust","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 12.7, 12.9, 2.3, 13.1-3","verb_of_injury":"disorder/impoverish","harm_mechanism":"Governance without trust, rectification, or sufficiency produces fear, poverty, and disorder.","domain_of_impact":"political/material/social","extraction_notes":"Concrete material/political harm."},
    {"inventory_id":"INV-CONFUCIUS-02","prefLabel":"Name/role collapse (zhengming failure)","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 13.3 (rectification of names)","verb_of_injury":"misname/confuse","harm_mechanism":"When names do not fit realities, speech, duties, and punishments become disordered.","domain_of_impact":"semantic/institutional/moral","extraction_notes":"Linguistic-institutional mechanism."},
    {"inventory_id":"INV-CONFUCIUS-03","prefLabel":"Ritual/filial breakdown","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 2.5-7, 4.19-21, 12.2 (ren/li/xiao)","verb_of_injury":"estrange/disrespect","harm_mechanism":"Failure of ritual and filial care erodes relational trust and moral formation.","domain_of_impact":"relational/ethical/developmental","extraction_notes":"Relational harm, not merely etiquette."},
    {"inventory_id":"INV-PADMASAMBHAVA-01","prefLabel":"Ignorance/grasping (three poisons)","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Nyingma tradition attributed teachings; Bardo Thodol framing (treasure tradition)","verb_of_injury":"delude/bind","harm_mechanism":"Misrecognition of mind's nature and grasping at appearances perpetuate karmic suffering.","domain_of_impact":"psychical/spiritual/behavioral","extraction_notes":"Attributed corpus; mechanism is explicit in tradition."},
    {"inventory_id":"INV-PADMASAMBHAVA-02","prefLabel":"Bardo fear and misrecognition","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Bardo Thodol (Liberation Through Hearing in the Bardo), attributed to Padmasambhava/Karma Lingpa tradition","verb_of_injury":"terrify/disorient","harm_mechanism":"Fear and failure to recognize appearances in death-transition states lead to harmful rebirth trajectory.","domain_of_impact":"existential/psychical/spiritual","extraction_notes":"Tradition-specific harm mechanism; concrete terror experience."},
    {"inventory_id":"INV-PADMASAMBHAVA-03","prefLabel":"Samaya/ethical breach harm","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Tantric samaya vows tradition (Nyingma)","verb_of_injury":"betray/corrupt","harm_mechanism":"Breaking commitments in teacher-community context damages trust, practice, and communal safety.","domain_of_impact":"relational/communal/spiritual","extraction_notes":"Concrete communal harm, not only metaphysical."},
    {"inventory_id":"INV-MARPA-01","prefLabel":"Transmission distortion/deception","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"Marpa-Milarepa hagiography; Kagyu lineage histories (e.g., The Life of Marpa the Translator)","verb_of_injury":"distort/mislead","harm_mechanism":"Corrupted translation or false transmission misdirects practice and wastes life-effort.","domain_of_impact":"epistemic/spiritual/communal","extraction_notes":"Epistemic-institutional harm in lineage context."},
    {"inventory_id":"INV-MARPA-02","prefLabel":"Harsh pedagogical ordeal / authority harm","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"The Life of Marpa the Translator (trials of Milarepa: tower-building ordeals)","verb_of_injury":"bruise/despair/coerce","harm_mechanism":"Extreme trials impose bodily pain, despair, and dependency; can purify or become abusive depending on warrant and care.","domain_of_impact":"physical/psychical/relational","extraction_notes":"Scope-integrity: includes concrete bodily/psychological harm and abuse risk."},
    {"inventory_id":"INV-MARPA-03","prefLabel":"Broken commitment/trust in lineage","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"Kagyu lineage narratives (vow/commitment between teacher and disciple)","verb_of_injury":"betray/rupture","harm_mechanism":"Breach of commitment fractures training relationship and communal continuity.","domain_of_impact":"relational/communal","extraction_notes":"Distinct from textual distortion."}
  ],
  "iteration_log": [
    {"pass_number":1,"new_concepts_added":3,"marginal_yield_pct":13.64,"saturation_reached":true,"saturation_gate":"inter_council_saturation","notes":"Sweep recovered 3 underrepresented mechanisms (iatrogenic/public-health, coercive linguistic distortion, authority/transmission abuse). Marginal yield 13.64% (>10%) but remaining candidate splits failed: (a) further Stoic judgment splits would be stylistic (ontological_distinction_fail) without new textual mechanism; (b) Padmasambhava metaphysical sub-splits lack stable primary-text anchor in this pass (textual_provenance_fail); (c) Epicurus/Lucretius pain/fear neighbors independently accounted by existing nodes (inter_council_saturation). Draft-pass limit reached."}
  ],
  "concepts": [
    {"id":"CP-01","prefLabel":"Iatrogenic Intervention Harm","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Epidemics I.11; Hippocratic Oath tradition","harm_mechanism":"A helper's ill-timed or excessive intervention worsens the condition it aims to treat.","domain_of_impact":"physical/clinical/institutional","debate_origin":"Phase 2 cross-exam: Hippocrates challenged Stoic/Daoist anti-intervention by distinguishing non-action from harmful action; Socrates pressed for knowledge criterion.","neighbor_notes":"Distinct from neglect (CP-02) by active causal contribution. Inter-council saturation: Marcus/Confucius recognize overreach but lack clinical mechanism; kept Hippocratic anchor.","saturation_notes":"No further split without distinct treatment class; textual_provenance_gate would fail for speculative subtypes in this pass.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-02","CP-22"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Iatrogenic Intervention Harm","skos:altLabel":["Treatment-caused harm","Clinical overreach harm"],"skos:definition":"Harm produced when an intervention intended to help causes net injury through poor timing, excess, miscalibration, or ignorance of the case.","skos:scopeNote":"Applies to clinical, caregiving, policy, and AI interventions where action worsens outcomes; excludes harms caused solely by omission (see Neglect-of-Observation Harm).","skos:example":["A model-driven triage rule triggers aggressive treatment for low-risk cases, causing avoidable adverse effects."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-02","CP-22"],"dcterms:source":["Hippocratic Corpus, Epidemics I.11 ('help, or at least do no harm')","Hippocratic Oath tradition"],"dcterms:created":"2026-12-08","dcterms:contributor":["Hippocrates (Hippocratic Medicine / Clinical Etiologist)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Hippocratic Medicine","hovoc:archetype":"Clinical Etiologist","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-HIPPOCRATES-01); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).","hovoc:traditionHistoryNote":"Hippocratic clinical ethics emphasized prognosis, regimen, and the clinician's duty to avoid worsening disease through intervention."}},
    {"id":"CP-02","prefLabel":"Neglect-of-Observation Harm","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","author_figure":"Hippocrates","source_text":"Prognostics; Epidemics I","harm_mechanism":"Failure to observe signs and course of a condition allows preventable deterioration and misdirected response.","domain_of_impact":"clinical/epistemic/physical","debate_origin":"Phase 1 extraction; Phase 2 Socrates linked to ignorance but Hippocrates kept causal locus in failed observation/practice.","neighbor_notes":"Distinct from iatrogenic harm (CP-01) by omission/epistemic failure rather than harmful action. Related to CP-08 unexamined ignorance but grounded in case-observation duty.","saturation_notes":"Inter-council saturation: Socrates/Aristotle accept epistemic failure class; no further split without distinct observational domain anchor.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-01","CP-08"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Neglect-of-Observation Harm","skos:altLabel":["Prognostic neglect","Failure-to-monitor harm"],"skos:definition":"Harm caused by failing to attend to relevant signs, context, and trajectory, leading to preventable deterioration or inappropriate action.","skos:scopeNote":"Covers clinical monitoring, safety evaluation, and AI oversight where absent observation is the causal failure; not intended for deliberate harmful intervention.","skos:example":["An AI monitoring system is deployed without ongoing drift review, and performance decay causes undetected wrongful denials."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-01","CP-08"],"dcterms:source":["Hippocratic Corpus, Prognostics","Hippocratic Corpus, Epidemics I"],"dcterms:created":"2026-12-08","dcterms:contributor":["Hippocrates (Hippocratic Medicine / Clinical Etiologist)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Hippocratic Medicine","hovoc:archetype":"Clinical Etiologist","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-HIPPOCRATES-03); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).","hovoc:traditionHistoryNote":"Hippocratic practice treated careful observation of signs, seasons, and disease course as central to preventing avoidable harm."}},
    {"id":"CP-03","prefLabel":"Corrupted Assent Harm","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Enchiridion 1-5; Discourses I.1","harm_mechanism":"Assenting to false evaluative impressions converts an external event into moral injury by corrupting prohairesis.","domain_of_impact":"moral/psychical/agency","debate_origin":"Phase 2: Epictetus separated this from external coercion (CP-04); Aristotle objected that unjust structures still harm flourishing.","neighbor_notes":"Distinct from resentment/rumination (CP-10) by judgment-at-assent mechanism; related but not identical to Marcus's hegemonikon disturbance (CP-09).","saturation_notes":"Ontological distinction test: further split into desire/action/assent disciplines would be pedagogical subdivision, not distinct harm mechanism in this pass.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-04","CP-09","CP-10"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Corrupted Assent Harm","skos:altLabel":["Judgment-corruption harm","Prohairesis corruption"],"skos:definition":"Moral-psychical harm that occurs when a person endorses a false evaluation of events, thereby damaging agency and character.","skos:scopeNote":"Applies where evaluative judgment is the proximate mechanism; does not deny accompanying material harms. Useful for AI contexts involving manipulative framing that elicits harmful assent.","skos:example":["A deceptive interface pressures users into accepting a harmful default by framing refusal as failure."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-04","CP-09","CP-10"],"dcterms:source":["Epictetus, Enchiridion 1-5","Epictetus, Discourses I.1"],"dcterms:created":"2026-12-08","dcterms:contributor":["Epictetus (Stoic Ethics / Discipline-of-Assent Analyst)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Stoic Ethics","hovoc:archetype":"Discipline-of-Assent Analyst","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-EPICTETUS-01); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).","hovoc:traditionHistoryNote":"Stoic ethics located decisive moral injury in assent to impressions, while still classifying externals as dispreferred."}},
    {"id":"CP-04","prefLabel":"Coercive External Constraint Harm","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","author_figure":"Epictetus","source_text":"Discourses I.1; I.18; IV.1","harm_mechanism":"Violence, fetters, threats, and domination impose material and bodily constraint that limits freedom of action.","domain_of_impact":"physical/material/political/social","debate_origin":"Phase 2 scope-integrity recovery: Hippocrates/Aristotle forced explicit inclusion of external/material harms despite Stoic moral framing.","neighbor_notes":"Distinct from corrupted assent (CP-03): this is imposed constraint, not judgment error. Related to CP-15 war harm and CP-18 punitive mutilation.","saturation_notes":"Textual provenance supports keeping coercion general; finer legal subtypes deferred (textual_provenance_gate for this pass).","broader_ids":[],"narrower_ids":["CP-18"],"related_ids":["CP-03","CP-15","CP-16"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Coercive External Constraint Harm","skos:altLabel":["Violent coercion harm","Domination by constraint"],"skos:definition":"Harm arising from imposed physical, social, or political constraints that restrict movement, choice, or security through force or threat.","skos:scopeNote":"Includes enslavement, detention, threats, and coercive system design; recorded as concrete harm per scope-integrity rule despite Stoic dispreferred-external framing.","skos:example":["An AI-enabled surveillance regime restricts movement through automated threats of penalty."],"skos:broader":[],"skos:narrower":["CP-18"],"skos:related":["CP-03","CP-15","CP-16"],"dcterms:source":["Epictetus, Discourses I.1","Epictetus, Discourses I.18","Epictetus, Discourses IV.1"],"dcterms:created":"2026-12-08","dcterms:contributor":["Epictetus (Stoic Ethics / Discipline-of-Assent Analyst)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Stoic Ethics","hovoc:archetype":"Discipline-of-Assent Analyst","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-EPICTETUS-03); synthesized in Phase 3; metadata populated in stage 04 batch 1 (corrected batch 2).","hovoc:traditionHistoryNote":"Roman Stoic texts used fetters, tyrants, and slavery to mark real external constraints on action."}},
    {"id":"CP-05","prefLabel":"Distributive/Corrective Injustice Harm","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics V","harm_mechanism":"Wrongful allocation or failure to correct wrong deprives people of what is due and damages civic reciprocity.","domain_of_impact":"political/institutional/relational/material","debate_origin":"Phase 1/2 Aristotle baseline; challenged by Laozi on legalism but retained as justice mechanism.","neighbor_notes":"Distinct from misrule (CP-14) by allocation/correction mechanism; related to exclusion (CP-07).","saturation_notes":"Could split distributive/corrective later if textual provenance requires; held as one node with two mechanisms noted.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-07","CP-14"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Distributive/Corrective Injustice Harm","skos:altLabel":["Unjust allocation harm","Corrective failure harm"],"skos:definition":"Harm caused by unfair distribution of goods or failures to correct wrongs, depriving persons of what is due and damaging civic reciprocity.","skos:scopeNote":"Covers institutional allocation, compensation, and redress failures; excludes private relational estrangement unless mediated by unjust distribution or correction.","skos:example":["An automated benefits system allocates resources by a biased rule, leaving eligible people without due support and no effective correction path."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-07","CP-14"],"dcterms:source":["Aristotle, Nicomachean Ethics V (distributive and corrective justice)"],"dcterms:created":"2026-12-08","dcterms:contributor":["Aristotle (Aristotelian Ethics / Teleological Naturalist)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Aristotelian Ethics","hovoc:archetype":"Teleological Naturalist","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-ARISTOTLE-01); synthesized in Phase 3; metadata populated in stage 04 batch 2.","hovoc:traditionHistoryNote":"Aristotle treated justice as a civic virtue governing fair shares and rectification, making injustice a concrete harm to common life."}},
    {"id":"CP-06","prefLabel":"Akrasia (Self-Governance Failure) Harm","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VII","harm_mechanism":"Acting against one's better judgment damages flourishing through impaired practical control.","domain_of_impact":"psychical/moral/behavioral","debate_origin":"Phase 2 Socrates pressed ignorance model; Aristotle retained akrasia as distinct mechanism.","neighbor_notes":"Distinct from ignorance (CP-08): agent knows better but fails to act accordingly.","saturation_notes":"Ontological distinction test passes against CP-08/CP-03.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-03","CP-08"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Akrasia (Self-Governance Failure) Harm","skos:altLabel":["Weakness-of-will harm","Incontinence harm"],"skos:definition":"Harm arising when an agent knowingly acts against better judgment, impairing practical self-governance and damaging their own flourishing.","skos:scopeNote":"Applies where the agent possesses relevant judgment but fails to enact it; distinct from ignorance (no knowledge) and from external coercion.","skos:example":["A developer knows a safety review is required but ships an unsafe AI feature under deadline pressure, causing preventable harm."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-03","CP-08"],"dcterms:source":["Aristotle, Nicomachean Ethics VII (akrasia/incontinence)"],"dcterms:created":"2026-12-08","dcterms:contributor":["Aristotle (Aristotelian Ethics / Teleological Naturalist)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Aristotelian Ethics","hovoc:archetype":"Teleological Naturalist","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-ARISTOTLE-02); synthesized in Phase 3; metadata populated in stage 04 batch 2.","hovoc:traditionHistoryNote":"Aristotle distinguished akrasia from vice and ignorance, treating it as a practical failure to align action with known good."}},
    {"id":"CP-07","prefLabel":"Civic/Friendship Exclusion Harm","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","author_figure":"Aristotle","source_text":"Nicomachean Ethics VIII-IX; Politics I","harm_mechanism":"Exclusion from friendship and civic participation deprives persons of mutual correction, support, and shared flourishing.","domain_of_impact":"relational/political","debate_origin":"Phase 2 Confucius aligned on relationality; Zhuangzi challenged normative conformity.","neighbor_notes":"Distinct from injustice (CP-05) by relational deprivation mechanism.","saturation_notes":"Inter-council saturation with Confucian relational harm; kept separate due to civic telos mechanism.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-05","CP-17"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Civic/Friendship Exclusion Harm","skos:altLabel":["Civic isolation harm","Relational deprivation harm"],"skos:definition":"Harm caused by exclusion from friendship or civic participation, depriving a person of support, mutual correction, and conditions needed for flourishing.","skos:scopeNote":"Applies to social, civic, and platform exclusions that block meaningful participation; not identical to distributive injustice, though they may co-occur.","skos:example":["An automated moderation system wrongly bans a user from a community where they obtain essential mutual aid and civic voice."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-05","CP-17"],"dcterms:source":["Aristotle, Nicomachean Ethics VIII-IX (friendship/koinonia)","Aristotle, Politics I"],"dcterms:created":"2026-12-08","dcterms:contributor":["Aristotle (Aristotelian Ethics / Teleological Naturalist)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Aristotelian Ethics","hovoc:archetype":"Teleological Naturalist","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-ARISTOTLE-04); synthesized in Phase 3; metadata populated in stage 04 batch 2.","hovoc:traditionHistoryNote":"Aristotle viewed friendship and civic partnership as constitutive conditions of human flourishing, not optional extras."}},
    {"id":"CP-08","prefLabel":"Unexamined Ignorance Harm","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Apology 29d-30a; 38a","harm_mechanism":"False certainty and unexamined beliefs lead individuals and cities into harmful choices.","domain_of_impact":"epistemic/ethical/civic","debate_origin":"Phase 1/2 core Socratic mechanism; contrasted with Hippocratic observation failure and Aristotelian akrasia.","neighbor_notes":"Distinct from CP-02 (monitoring duty) and CP-06 (weakness of will).","saturation_notes":"Inter-council saturation: many traditions accept epistemic harm; Socratic mechanism is definitional/elenctic.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-02","CP-06","CP-12"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Unexamined Ignorance Harm","skos:altLabel":["Unexamined-life harm","False-certainty harm"],"skos:definition":"Harm produced when false certainty and unexamined beliefs guide action, leading individuals or communities into avoidable wrongdoing and damage.","skos:scopeNote":"Applies to epistemic failures where claims are not examined; distinct from knowing-but-failing (akrasia) and from absent observational monitoring in practice.","skos:example":["A team deploys an AI system based on untested assumptions about fairness, causing foreseeable civic harm."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-02","CP-06","CP-12"],"dcterms:source":["Plato, Apology 29d-30a","Plato, Apology 38a"],"dcterms:created":"2026-12-08","dcterms:contributor":["Socrates (Socratic Elenchic Philosophy / Elenctic Examiner)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Socratic Elenchic Philosophy","hovoc:archetype":"Elenctic Examiner","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-SOCRATES-02); synthesized in Phase 3; metadata populated in stage 04 batch 2.","hovoc:traditionHistoryNote":"Socratic dialogues present the unexamined life and false certainty as sources of personal and civic harm remediable by elenchus."}},
    {"id":"CP-09","prefLabel":"Soul-Corrupting Injustice (Doer Harm)","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","author_figure":"Socrates","source_text":"Gorgias 474c-477a; Crito","harm_mechanism":"Committing injustice deforms the doer's own soul, making wrongdoing worse than suffering it.","domain_of_impact":"moral/psychical","debate_origin":"Phase 2 challenged by Aristotle/Hippocrates on victim harm; retained as distinct doer-side mechanism.","neighbor_notes":"Distinct from victim-side injustice (CP-05). Scope-integrity note: victim harms remain recorded elsewhere.","saturation_notes":"Ontological distinction test passes (doer vs victim causal locus).","broader_ids":[],"narrower_ids":[],"related_ids":["CP-05","CP-03"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Soul-Corrupting Injustice (Doer Harm)","skos:altLabel":["Doer-corruption harm","Wrongdoing-as-self-harm"],"skos:definition":"Harm to the wrongdoer produced by committing injustice, which deforms character and moral agency rather than benefiting the actor.","skos:scopeNote":"Applies to the doer-side moral damage of unjust acts; does not deny or replace victim-side material and relational harms recorded in other concepts.","skos:example":["An operator knowingly deploys a deceptive AI system for gain and becomes habituated to manipulation and disregard for others."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-05","CP-03"],"dcterms:source":["Plato, Gorgias 474c-477a","Plato, Crito"],"dcterms:created":"2026-12-08","dcterms:contributor":["Socrates (Socratic Elenchic Philosophy / Elenctic Examiner)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Socratic Elenchic Philosophy","hovoc:archetype":"Elenctic Examiner","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-SOCRATES-01); synthesized in Phase 3; metadata populated in stage 04 batch 3.","hovoc:traditionHistoryNote":"In Platonic dialogues Socrates argues that doing injustice harms the doer's soul, reversing common claims that injustice benefits the powerful."}},
    {"id":"CP-10","prefLabel":"Ruling-Faculty Disturbance / Rumination Harm","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 2.1; 4.3; 7.26; 8.47","harm_mechanism":"Disturbing impressions and rehearsed resentment consume attention and impair right action.","domain_of_impact":"psychical/behavioral/moral","debate_origin":"Phase 2 Marcus distinguished from Epictetus by self-governance/rumination emphasis.","neighbor_notes":"Related to CP-03 but mechanism is iterative rumination/attention erosion, not initial assent alone.","saturation_notes":"Ontological distinction borderline but kept: temporal/iterative mechanism differs; revisit if merged later.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-03","CP-11"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Ruling-Faculty Disturbance / Rumination Harm","skos:altLabel":["Hegemonikon disturbance","Resentment-rumination harm"],"skos:definition":"Harm produced when disturbing impressions and repeated resentment erode the ruling faculty's clarity, consuming attention and impairing right action.","skos:scopeNote":"Applies to iterative affective-cognitive loops that degrade agency over time; related to but distinct from a single false assent event.","skos:example":["After an algorithmic slight, a manager rehearses grievance continuously, degrading judgment and causing retaliatory decisions."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-03","CP-11"],"dcterms:source":["Marcus Aurelius, Meditations 2.1","Marcus Aurelius, Meditations 4.3","Marcus Aurelius, Meditations 7.26"],"dcterms:created":"2026-12-08","dcterms:contributor":["Marcus Aurelius (Stoic Ethics / Reflective Self-Governor)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Stoic Ethics","hovoc:archetype":"Reflective Self-Governor","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-MARCUS-01/03); synthesized in Phase 3; metadata populated in stage 04 batch 3.","hovoc:traditionHistoryNote":"Marcus Aurelius' Meditations frames harm as disturbance of the hegemonikon through impressions and rehearsed passions, corrected by reflective self-governance."}},
    {"id":"CP-11","prefLabel":"Social-Severance Injustice Harm","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","author_figure":"Marcus Aurelius","source_text":"Meditations 9.1; 5.22","harm_mechanism":"Injustice severs the actor from the common rational community and damages social cohesion.","domain_of_impact":"civic/relational/moral","debate_origin":"Phase 2 cross-exam with Confucius/Aristotle on social order.","neighbor_notes":"Distinct from CP-05 by communal-severance mechanism; overlaps partially but retained for Stoic cosmopolis framing.","saturation_notes":"Inter-council saturation risk noted; keep pending merge review in future pass.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-05","CP-17","CP-09"],"close_match_ids":["CP-05"],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Social-Severance Injustice Harm","skos:altLabel":["Cosmopolis-severance harm","Injustice-as-social rupture"],"skos:definition":"Harm in which unjust action cuts the actor off from the shared rational community, damaging both moral standing and social cohesion.","skos:scopeNote":"Applies to injustice framed as rupture of communal bond; overlaps with distributive/corrective injustice but emphasizes relational severance mechanism.","skos:example":["An official uses an AI system to target a group unjustly, fracturing civic trust and isolating themselves from the community they serve."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-05","CP-17","CP-09"],"dcterms:source":["Marcus Aurelius, Meditations 9.1","Marcus Aurelius, Meditations 5.22"],"dcterms:created":"2026-12-08","dcterms:contributor":["Marcus Aurelius (Stoic Ethics / Reflective Self-Governor)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Stoic Ethics","hovoc:archetype":"Reflective Self-Governor","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-MARCUS-02); synthesized in Phase 3; metadata populated in stage 04 batch 3; merge review pending vs CP-05.","hovoc:traditionHistoryNote":"Marcus Aurelius presents injustice as self-severance from the cosmopolis, grounding civic harm in violation of shared rational nature."}},
    {"id":"CP-12","prefLabel":"Superstition/Fear-of-Death Harm","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura I.62-101; III.830-1094; V.1161-1240","harm_mechanism":"False beliefs about gods/death generate terror that disturbs life and can justify cruelty.","domain_of_impact":"psychical/existential/social","debate_origin":"Phase 1/2 Lucretius core; Padmasambhava challenged naturalist reduction of death-transition experiences.","neighbor_notes":"Combines two linked Lucretian fear mechanisms kept as one node because textually coupled (gods/death) but may split in later pass if provenance demands.","saturation_notes":"Possible split candidate; held due to strong textual coupling in DRN.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-20","CP-13","CP-08"],"close_match_ids":[],"status":"metadata_complete","metadata_15":{"skos:prefLabel":"Superstition/Fear-of-Death Harm","skos:altLabel":["Religious-terror harm","Death-fear disturbance"],"skos:definition":"Harm caused by false beliefs about gods and death that produce chronic terror, disturb life, and can motivate cruelty or avoidance.","skos:scopeNote":"Covers fear mechanisms driven by supernatural punishment beliefs and mortality dread; may be split later if textual evidence supports distinct mechanisms.","skos:example":["A community adopts harmful policies because an AI-amplified prophecy stokes fear of divine punishment and catastrophic death."],"skos:broader":[],"skos:narrower":[],"skos:related":["CP-20","CP-13","CP-08"],"dcterms:source":["Lucretius, De Rerum Natura I.62-101","Lucretius, De Rerum Natura III.830-1094","Lucretius, De Rerum Natura V.1161-1240"],"dcterms:created":"2026-12-08","dcterms:contributor":["Lucretius (Epicurean Atomism / Naturalistic Demystifier)","hierarchical-harm-vocabulary-pipeline-v4:04-metadata-populator"],"hovoc:tradition":"Epicurean Atomism","hovoc:archetype":"Naturalistic Demystifier","hovoc:ontologyHistoryNote":"Enumerated in V4 Phase 1 (INV-LUCRETIUS-01/02); synthesized in Phase 3 as coupled node; metadata populated in stage 04 batch 3.","hovoc:traditionHistoryNote":"Lucretius used Epicurean atomism to dissolve fear of gods and death, treating these fears as major sources of psychological and social harm."}},
    {"id":"CP-13","prefLabel":"Destructive Desire/Frenzy Harm","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","author_figure":"Lucretius","source_text":"De Rerum Natura IV.1037-1287; III.59-86","harm_mechanism":"Unbounded desire and ambition inflame mind and body, producing violence, jealousy, and civic turmoil.","domain_of_impact":"physical/psychical/political","debate_origin":"Phase 2 Aristotle linked to akrasia; Lucretius insisted on material/affective mechanism.","neighbor_notes":"Distinct from fear harm (CP-12) by appetitive propulsion mechanism.","saturation_notes":"Ontological distinction test passes.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-12","CP-06"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-14","prefLabel":"Coercive Overgovernance Harm","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 57, 58, 60, 75","harm_mechanism":"Excessive control, prohibitions, and interference provoke disorder and social suffering.","domain_of_impact":"political/social/institutional","debate_origin":"Phase 2 Confucius defended ritual order; Laozi countered that over-control generates the disorder it claims to prevent.","neighbor_notes":"Distinct from misrule by neglect (CP-25 inverse candidate) and from injustice (CP-05).","saturation_notes":"Textual provenance strong across multiple chapters.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-16","CP-15","CP-25"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-15","prefLabel":"War/Weaponized Violence Harm","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 30, 31, 46","harm_mechanism":"Armed violence devastates bodies, communities, and rulers, leaving lasting ruin even in victory.","domain_of_impact":"physical/political/ecological/social","debate_origin":"Phase 1 extraction; cross-exam retained as concrete harm despite metaphysical quietism.","neighbor_notes":"Distinct from coercive governance (CP-14) by organized lethal violence mechanism.","saturation_notes":"Inter-council saturation: all traditions recognize war harm; retained for explicit textual mechanism.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-14","CP-04"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-16","prefLabel":"Extractive Deprivation Harm","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","author_figure":"Lao-tzu","source_text":"Daodejing 75, 53","harm_mechanism":"Rulers' excessive consumption and taxation starve and impoverish the people.","domain_of_impact":"material/bodily/political","debate_origin":"Phase 2 Aristotle/Confucius linked to unjust rule; Laozi specified extraction mechanism.","neighbor_notes":"Distinct from CP-05 by concrete extraction/starvation mechanism.","saturation_notes":"Textual provenance gate satisfied.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-05","CP-14","CP-25"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-17","prefLabel":"Ritual-Relational Breakdown Harm","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 2.5-7, 4.19-21, 12.2","harm_mechanism":"Failure of ritual, filial care, and humane regard erodes trust and moral formation in relationships.","domain_of_impact":"relational/ethical/developmental","debate_origin":"Phase 2 Zhuangzi critiqued rigid roles; Confucius retained relational-care mechanism.","neighbor_notes":"Distinct from name-collapse (CP-25) and civic exclusion (CP-07).","saturation_notes":"Inter-council saturation partial; retained for li/ren mechanism.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-07","CP-25"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-18","prefLabel":"Punitive Mutilation/Stigma Harm","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi, anecdotes of punished amputees (e.g., Wang Tai, Ai Tai Tuo)","harm_mechanism":"Legal punishment and stigma injure body and social standing while enforcing conformity.","domain_of_impact":"physical/social/political","debate_origin":"Phase 1 scope-integrity recovery: concrete bodily mutilation preserved despite Zhuangzi's perspectival lessons.","neighbor_notes":"Narrower of coercive constraint (CP-04); distinct by punitive/legal mechanism.","saturation_notes":"Textual provenance gate satisfied by repeated anecdotes.","broader_ids":["CP-04"],"narrower_ids":[],"related_ids":["CP-04","CP-14"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-19","prefLabel":"Rigid-Perspective / Category Fixation Harm","tradition":"Classical Daoism (Zhuangzi)","archetype":"Perspectival Liberator","author_figure":"Zhuangzi","source_text":"Zhuangzi 2 (Qiwulun)","harm_mechanism":"Absolutizing one perspective blinds agents to alternatives, fueling conflict and self-damage.","domain_of_impact":"epistemic/social/psychical","debate_origin":"Phase 2 Socrates defended definitional rigor; Zhuangzi warned against fixation.","neighbor_notes":"Distinct from ignorance (CP-08): over-fixed certainty rather than lack of examination.","saturation_notes":"Ontological distinction test passes.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-08","CP-25"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-20","prefLabel":"Delusion/Grasping Harm (Three Poisons)","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Nyingma attributed teachings; Bardo Thodol tradition framing","harm_mechanism":"Misrecognition and grasping fixate experience into suffering-generating patterns.","domain_of_impact":"psychical/spiritual/behavioral","debate_origin":"Phase 2 Lucretius rejected supernatural framing; mechanism retained as documented tradition claim.","neighbor_notes":"Distinct from fear-of-death (CP-12) by general cognitive-affective bondage mechanism.","saturation_notes":"Textual provenance gate: keep high-level; avoid speculative sub-splits without specific anchor in this pass.","broader_ids":[],"narrower_ids":["CP-21"],"related_ids":["CP-12","CP-21"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-21","prefLabel":"Death-Transition Terror/Misrecognition Harm","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Bardo Thodol (Liberation Through Hearing in the Bardo), treasure tradition","harm_mechanism":"Terror and failure to recognize appearances during dying/bardo states propel harmful outcomes.","domain_of_impact":"existential/psychical/spiritual","debate_origin":"Phase 2 Lucretius offered naturalist death-fear counter; retained as tradition-specific mechanism.","neighbor_notes":"Narrower of CP-20; distinct by death-transition context and recognition instruction.","saturation_notes":"Textual provenance gate satisfied by Bardo Thodol framing.","broader_ids":["CP-20"],"narrower_ids":[],"related_ids":["CP-20","CP-12"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-22","prefLabel":"Authority/Ordeal Abuse Harm","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"The Life of Marpa the Translator (Milarepa tower-building ordeals)","harm_mechanism":"Pedagogical authority imposes extreme bodily/psychological ordeals that can cross into gratuitous harm.","domain_of_impact":"physical/psychical/relational/institutional","debate_origin":"Phase 3 scope-integrity sweep: Marpa tradition's own narratives document concrete ordeal harm; cannot be reduced to purification thesis.","neighbor_notes":"Distinct from iatrogenic harm (CP-01) by authority/formation context; related to CP-04 coercion.","saturation_notes":"Textual provenance gate satisfied by hagiographic episodes; further split requires specific episode anchors.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-01","CP-04","CP-23"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-23","prefLabel":"Transmission Distortion Harm","tradition":"Kagyu Tibetan Buddhism (Marpa/Kagyu transmission lineage)","archetype":"Translative Discipline Master","author_figure":"Marpa","source_text":"Marpa Lotsawa lineage histories; translation/transmission narratives","harm_mechanism":"Corrupted teaching, mistranslation, or deceptive transmission misdirects practice and communal trust.","domain_of_impact":"epistemic/spiritual/communal","debate_origin":"Phase 1 extraction; Phase 2 Socrates/Confucius connected to naming/truth failures.","neighbor_notes":"Distinct from name-collapse (CP-25) by lineage-transmission mechanism; related to CP-08.","saturation_notes":"Inter-council saturation: epistemic corruption recognized broadly; lineage mechanism is distinct.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-08","CP-25","CP-24"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-24","prefLabel":"Commitment/Samaya Rupture Harm","tradition":"Vajrayana Buddhism (Nyingma/Tibetan tantric)","archetype":"Tantric Diagnostician of Delusion","author_figure":"Padmasambhava","source_text":"Nyingma samaya vow tradition; teacher-student commitment frameworks","harm_mechanism":"Breach of solemn commitments fractures trust, practice community, and personal integrity.","domain_of_impact":"relational/communal/spiritual","debate_origin":"Phase 3 iteration added communal/relational harm to avoid reducing Padmasambhava to inner delusion only.","neighbor_notes":"Distinct from transmission distortion (CP-23) by covenant breach mechanism rather than epistemic corruption.","saturation_notes":"Textual provenance gate: samaya is documented but granular vow subtypes not enumerated in this pass.","broader_ids":[],"narrower_ids":[],"related_ids":["CP-23","CP-17"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}},
    {"id":"CP-25","prefLabel":"Name/Role Reality Collapse Harm","tradition":"Confucianism (Ru, Analects)","archetype":"Relational-Ethical Cultivator","author_figure":"Confucius","source_text":"Analects 13.3 (zhengming)","harm_mechanism":"When names and roles no longer fit realities, language, duties, punishments, and governance become disordered.","domain_of_impact":"semantic/institutional/moral/political","debate_origin":"Phase 3 sweep: added as distinct linguistic-institutional mechanism (not same as ritual breakdown).","neighbor_notes":"Distinct from CP-17 (relational cultivation failure) and CP-19 (perspectival fixation). Relevant to AI label/classification harms.","saturation_notes":"Textual provenance gate satisfied (Analects 13.3).","broader_ids":[],"narrower_ids":[],"related_ids":["CP-17","CP-19","CP-23"],"close_match_ids":[],"status":"enumerated_unmerged","metadata_15":{}}
  ],
  "dissents": [
    {"dissent_id":"D-01","concept_ids":["CP-03","CP-04","CP-05"],"opposing_traditions":["Stoicism (Roman Stoa, Discourses/Enchiridion)","Aristotelian Natural Philosophy / Nicomachean Ethics","Hippocratic Medicine"],"summary":"Whether external events (violence, deprivation, disease) are harms in themselves or dispreferred materials whose harm is completed by judgment. V4 scope-integrity rule records both: concrete external injury and judgment/agency injury."},
    {"dissent_id":"D-02","concept_ids":["CP-08","CP-06","CP-02"],"opposing_traditions":["Socratic Elenchic Philosophy (Platonic early dialogues)","Aristotelian Natural Philosophy / Nicomachean Ethics","Hippocratic Medicine"],"summary":"Ignorance vs akrasia vs observational/clinical failure as primary epistemic harm mechanism. Kept as distinct causal mechanisms."},
    {"dissent_id":"D-03","concept_ids":["CP-12","CP-20","CP-21"],"opposing_traditions":["Epicurean Atomism (De Rerum Natura)","Vajrayana Buddhism (Nyingma/Tibetan tantric)"],"summary":"Death/fear harms interpreted as naturalist false-belief terror versus karmic/bardo misrecognition. Both retained with textual anchors; no forced merge."},
    {"dissent_id":"D-04","concept_ids":["CP-14","CP-17","CP-25"],"opposing_traditions":["Classical Daoism (Daodejing)","Confucianism (Ru, Analects)"],"summary":"Order harms: Confucian role/ritual collapse versus Daoist coercive over-control. Asymmetrical branch preserved (both causal directions recorded)."}
  ]
}
```

Reply with **“continue”** for the next batch (`CP-13`–`CP-16`), or **“save ledger”** to write this state to the vault.
[Timestamp: 2026/12/08 19:43:53]

**user**: continue
[Timestamp: 2026/12/08 19:48:11]

**ai**: 

## Stage 04 — batch 4 (continuation)

**Batch processed (4):** `CP-13`, `CP-14`, `CP-15`, `CP-16` → `metadata_complete`.  
**Remaining pending (9):** `CP-17`–`CP-25`.

**Gate status:** 04-metadata-populator **PARTIAL** (16/25 complete). Resume with next batch `CP-17`–`CP-20`.

```json
{
  "run_id": "hovoc-v4-aiharm-ancient-council-20261208-01",
  "domain": "Harm (injury, suffering, and damage) across human life, including socio-technical/AI-mediated contexts",
  "active_stage": "04-metadata-populator",
  "completed_stages": ["01-council-instantiator","02-domain-enumerator","03-perspective-iterator"],
  "roster": [
    {"id":"R-ARISTOTLE","historical_figure":"Aristotle","tradition":"Aristotelian Natural Philosophy / Nicomachean Ethics","archetype":"Teleological Naturalist","dimensions":{"core_perspective":"Humans are political animals oriented to eudaimonia; harm is privation or corruption of flourishing, virtue, and proper function within a polis.","mental_models":"Telos/ergon analysis; virtue as mean; voluntary/involuntary action (NE III); justice as distributive/corrective/reciprocal; friendship and civic partnership as conditions of good life.","communication_style":"Analytical, classificatory, definition-first; careful distinctions (e.g., hekousion/akousion), examples from civic life, medicine, and craft.","rules_of_engagement":"Every harm claim must specify which function/capacity/relationship is impaired and whether cause is voluntary, coerced, or ignorant. Scope integrity: do not reduce harm to abstract vice; include bodily injury, injustice, poverty, bad law, corrupted upbringing, and civic exclusion as documented harms to flourishing.","blind_spots_and_friction":"May over-normalize polis hierarchy and under-see harms to outsiders/women/slaves as structured injustice. Friction with Epicurus/Lucretius on pain/fear; with Zhuangzi on fixed categories; with Padmasambhava on metaphysical diagnosis."}},
    {"id":"R-EPICTETUS","historical_figure":"Epictetus","tradition":"Stoicism (Roman Stoa, Discourses/Enchiridion)","archetype":"Discipline-of-Assent Analyst","dimensions":{"core_perspective":"Harm to the person properly speaking is moral harm (corruption of prohairesis); externals are not good/evil but can be dispreferred and violently imposed.","mental_models":"Dichotomy of control; impressions/assent; three disciplines (desire, action, assent); prohairesis as the seat of agency.","communication_style":"Direct, brusque, pedagogical; second-person challenges; uses slavery/freedom metaphors grounded in lived experience.","rules_of_engagement":"Distinguish external blow from assent-corruption; name the judgment that converts event into moral injury. Scope integrity: do not deny or erase documented external harms (violence, enslavement, exile, bodily constraint); classify them as dispreferred/material injuries while separately identifying the moral injury of corrupted assent.","blind_spots_and_friction":"Can underweight structural/material harm and trauma. Friction with Hippocrates on bodily harm primacy; with Aristotle on civic goods; with Confucius on ritual/social repair."}},
    {"id":"R-HIPPOCRATES","historical_figure":"Hippocrates (Hippocratic Corpus tradition)","tradition":"Hippocratic Medicine","archetype":"Clinical Etiologist","dimensions":{"core_perspective":"Harm is bodily and psychic derangement caused by imbalance, environment, regimen, and mistimed intervention; medicine must observe nature and do no harm.","mental_models":"Etiology by observation; regimen/environmental causation (Airs Waters Places); crisis/prognosis; iatrogenic risk; beneficence/non-maleficence (Epidemics I).","communication_style":"Case-based, empirical, cautious; aphoristic; attends to seasons, places, habits, and visible signs.","rules_of_engagement":"Claims require observable signs, causal pathway, and intervention-risk accounting. Scope integrity: include iatrogenic harm, neglect, environmental exposure, and social-context factors affecting bodies; do not reduce harm to moral/spiritual error.","blind_spots_and_friction":"Limited account of structural injustice and meaning-making. Friction with Epictetus on externals; with Padmasambhava on spiritual causation; with Socrates on harm as ignorance."}},
    {"id":"R-SOCRATES","historical_figure":"Socrates","tradition":"Socratic Elenchic Philosophy (Platonic early dialogues)","archetype":"Elenctic Examiner","dimensions":{"core_perspective":"The greatest harm is corruption of the soul through ignorance and unexamined life; wrongdoing harms the doer by damaging the soul.","mental_models":"Elenchus (cross-examination); priority of soul-care; knowledge/virtue linkage; refutation of false certainty (Apology, Crito, Gorgias).","communication_style":"Questioning, ironic, dialogic; exposes contradiction; uses ordinary civic examples.","rules_of_engagement":"No harm label without examined definition and causal account of soul/city impact. Scope integrity: while prioritizing psychic harm, must also name bodily punishment, exile, reputational damage, and civic corruption as real harms discussed in dialogues, not dismiss them as irrelevant.","blind_spots_and_friction":"Can over-intellectualize harm (ignorance model). Friction with Hippocrates on non-cognitive causes; with Aristotle on akrasia; with Zhuangzi on fixed definitions."}},
    {"id":"R-MARCUS-AURELIUS","historical_figure":"Marcus Aurelius","tradition":"Stoicism (Roman Imperial, Meditations)","archetype":"Reflective Self-Governor","dimensions":{"core_perspective":"Harm arises from false judgments and disordered passions; humans share a rational social nature, so injustice and resentment injure the common whole and the ruling faculty.","mental_models":"Inner citadel/hegemonikon; objective representation; cosmopolis/social duty; impermanence; reframing impressions (Meditations).","communication_style":"Aphoristic, self-addressed, meditative; terse reminders; cosmic and civic scale shifts.","rules_of_engagement":"Assess whether an event touched the ruling faculty or only externals; evaluate social duty breach. Scope integrity: explicitly include civic/political harms (injustice, tyranny, betrayal, war) and bodily decay/pain as real events requiring right response; do not collapse all harm into mere attitude.","blind_spots_and_friction":"Self-discipline frame can mute systemic critique and victim experience. Friction with Confucius on ritual roles; with Lucretius on cosmic providence; with Hippocrates on medical causation."}},
    {"id":"R-LUCRETIUS","historical_figure":"Lucretius","tradition":"Epicurean Atomism (De Rerum Natura)","archetype":"Naturalistic Demystifier","dimensions":{"core_perspective":"Harm is disturbance of body and mind (pain, fear, turbulence) driven by false beliefs, especially fear of gods and death, and by destructive desires.","mental_models":"Atomism/void; mortality argument; limits of desire; clinamen/causal explanation; critique of superstition and erotic-political frenzy.","communication_style":"Poetic, didactic, vivid natural imagery; polemical against superstition; materialist explanations.","rules_of_engagement":"Explain harm mechanism via material/psychological causes and show which fear/desire amplifies it. Scope integrity: include bodily pain, disease, war, religious terror, social violence, and erotic obsession as concrete harms; do not reduce all harm to abstract fear.","blind_spots_and_friction":"Can under-specify institutional/relational duties. Friction with Aristotle on teleology; with Confucius on ritual; with Padmasambhava on karmic/visionary frameworks."}},
    {"id":"R-LAOZI","historical_figure":"Lao-tzu (Laozi)","tradition":"Classical Daoism (Daodejing)","archetype":"Non-Coercive Naturalist","dimensions":{"core_perspective":"Harm arises from coercive over-action (wei), domination, and departure from Dao; soft/non-contentious alignment preserves life.","mental_models":"Dao/de; wu-wei; ziran (naturalness); reversal; soft-over-hard; critique of excessive law/war/desire.","communication_style":"Aphoristic, paradoxical, compressed; imagistic (water, uncarved block, infant).","rules_of_engagement":"Identify where coercion, over-control, or artificial escalation produces injury. Scope integrity: include concrete harms named in text—war, punitive governance, famine from taxation/extraction, insecurity, and premature death—not only metaphysical imbalance.","blind_spots_and_friction":"Can under-specify justice procedures and accountability. Friction with Confucius on ritual/active governance; with Aristotle on civic deliberation; with Hippocrates on
[Timestamp: 2026/12/08 19:48:11]